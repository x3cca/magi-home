"""Check that widget startup helpers referenced or declared actually ship.

wbuild2.py only packages a port helper (asm/port/) when patched smali
turns out to call it, and the smali assembler does not mind a call to a
missing class. So verify, in the packaged dex: every referenced port
class is defined (class_defs, not just a type reference), the helpers
live.py injects calls to define those methods, KAccess included where
injected, and port.KSetup/port.KStart appear in the manifest exactly
when classes.dex defines them.
"""
import re
import struct
import subprocess
import sys
import zipfile

# Calls injected by live.py / used between helpers: (class, name, signature).
INJECTED = [
    ('Lport/KAccess;', 'guard', '(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Z'),
    ('Lport/KStart;', 'request', '(Landroid/content/Context;Landroid/content/Intent;)V'),
    ('Lport/KSetup;', 'needsSetup', '(Landroid/content/Context;)Z'),
    ('Lport/K;', 'keep', '(Landroid/app/Service;)V'),
    ('Lport/K;', 'stop', '(Landroid/app/Service;)V'),
]
COMPONENTS = [('port.KSetup', 'Lport/KSetup;'), ('port.KStart', 'Lport/KStart;')]


def uleb(d, p):
    v = shift = 0
    while True:
        b = d[p]
        p += 1
        v |= (b & 0x7f) << shift
        shift += 7
        if not b & 0x80:
            return v, p


def dex_info(d):
    """(types, defined classes, referenced methods, defined methods) of one dex."""
    def ids(off):  # (size, offset) of an ids table at a header offset
        return struct.unpack_from('<II', d, off)
    nstr, s_off = ids(0x38)
    ntype, t_off = ids(0x40)
    nproto, p_off = ids(0x48)
    nmeth, m_off = ids(0x58)
    ncls, c_off = ids(0x60)
    strings = []
    for i in range(nstr):
        (o,) = struct.unpack_from('<I', d, s_off + 4 * i)
        _, o = uleb(d, o)
        e = d.index(0, o)
        strings.append(d[o:e].decode('utf-8', 'replace'))
    types = [strings[struct.unpack_from('<I', d, t_off + 4 * i)[0]] for i in range(ntype)]
    protos = []
    for i in range(nproto):
        _, ret, params = struct.unpack_from('<III', d, p_off + 12 * i)
        ps = []
        if params:
            np_, = struct.unpack_from('<I', d, params)
            ps = [types[struct.unpack_from('<H', d, params + 4 + 2 * j)[0]] for j in range(np_)]
        protos.append('(' + ''.join(ps) + ')' + types[ret])
    methods = []
    for i in range(nmeth):
        ci, pi, ni = struct.unpack_from('<HHI', d, m_off + 8 * i)
        methods.append((types[ci], strings[ni] + protos[pi]))
    defined, def_methods = set(), set()
    for i in range(ncls):
        cls_idx, _, _, _, _, _, data_off, _ = struct.unpack_from('<IIIIIIII', d, c_off + 32 * i)
        cls = types[cls_idx]
        defined.add(cls)
        if not data_off:
            continue
        p = data_off
        sizes = []
        for _ in range(4):
            v, p = uleb(d, p)
            sizes.append(v)
        for count in sizes[:2]:  # encoded fields: idx diff, access
            for _ in range(count):
                _, p = uleb(d, p)
                _, p = uleb(d, p)
        for count in sizes[2:]:  # encoded methods: idx diff, access, code off
            idx = 0
            for _ in range(count):
                diff, p = uleb(d, p)
                idx += diff
                _, p = uleb(d, p)
                _, p = uleb(d, p)
                def_methods.add(methods[idx])
    return set(types), defined, set(methods), def_methods


def manifest_declares(apk, short):
    out = subprocess.check_output(
        ['tools/prebuilt/linux/aapt2', 'dump', 'xmltree', '--file', 'AndroidManifest.xml', apk],
        text=True)
    tag = None
    for line in out.splitlines():
        m = re.match(r'\s*E: (\S+)', line)
        if m:
            tag = m.group(1)
        m = re.search(r'android:name\(0x[0-9a-f]+\)="([^"]*)"', line)
        if m and tag in ('activity', 'activity-alias', 'service'):
            name = m.group(1)
            if name in ('port.' + short, '.' + short, short):
                return True
    return False


def check(apk):
    z = zipfile.ZipFile(apk)
    types, defined, called, def_methods = set(), set(), set(), set()
    for name in z.namelist():
        if re.fullmatch(r'classes\d*\.dex', name):
            t, d2, c, dm = dex_info(z.read(name))
            types |= t
            defined |= d2
            called |= c
            def_methods |= dm
    for t in sorted(types):
        base = t.lstrip('[')
        if base.startswith('Lport/') and base not in defined:
            sys.exit(f'{apk}: references {base} but classes.dex does not define it')
    for cls, name, sig in INJECTED:
        if (cls, name + sig) in called and (cls, name + sig) not in def_methods:
            sys.exit(f'{apk}: calls {cls}->{name}{sig} but {cls} does not define it')
    for comp, cls in COMPONENTS:
        declared = manifest_declares(apk, comp.rsplit('.', 1)[1])
        if declared and cls not in defined:
            sys.exit(f'{apk}: manifest declares {comp} but classes.dex does not define {cls}')
        if not declared and cls in defined:
            sys.exit(f'{apk}: classes.dex defines {cls} but manifest does not declare {comp}')


for apk in sys.argv[1:]:
    check(apk)
