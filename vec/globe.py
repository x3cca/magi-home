"""The launcher's 3D page-wheel art (polytope wireframe globe, soner rings) redrawn as SVG.
Writes vec/globe/<name>.svg and png/hd_<name>.png (rendered at HD px).
  python3 -I vec/globe.py [name ...]      (run from the repo root)"""
import sys, os, io, json, math, re, struct
sys.path.insert(0, 'vec')
import numpy as np, resvg_py
from PIL import Image
HD = 2048
OR = '#ff6200'
OUT = 'vec/globe'


def svg(body, size, defs=''):
    return (f'<svg xmlns="http://www.w3.org/2000/svg" width="{size}" height="{size}" viewBox="0 0 {size} {size}">'
            f'<defs>{defs}</defs>{body}</svg>')


def render(s, px):
    s = re.sub(r'width="[\d.]+" height="[\d.]+"', f'width="{px}" height="{px}"', s, count=1)
    return Image.open(io.BytesIO(bytes(resvg_py.svg_to_bytes(svg_string=s)))).convert('RGBA')


# ---------------------------------------------------------------- polytope: the globe's wireframe, from the mesh itself
def mesh():
    t = open('smali.r2/jp/co/evangelion/nervhome/selector/a/f.smali').read()
    def arr(lbl, fl):
        b = t.index('    :' + lbl + '\n'); e = t.index('.end array-data', b)
        v = [int(l.split('#')[0].strip().rstrip('st'), 16) for l in t[b:e].splitlines()[2:] if l.split('#')[0].strip()]
        return [struct.unpack('<f', struct.pack('<I', x & 0xffffffff))[0] for x in v] if fl else v
    return arr('array_12e', False), arr('array_20a', True)


def polytope():
    I, U = mesh(); S = 1024
    uv = [(U[2 * i] * S, U[2 * i + 1] * S) for i in range(len(U) // 2)]
    edges = set()
    for k in range(0, len(I), 3):
        a, b, c = I[k:k + 3]
        for p, q in ((a, b), (b, c), (c, a)): edges.add((min(p, q), max(p, q)))
    # every triangle edge, seams included: the old art drew some seams on one side only, so near the camera
    # those lines were half as wide and ended in the triangle's jagged (not antialiased) edge
    keep = [(uv[p], uv[q]) for p, q in sorted(edges)]
    d = ' '.join(f'M{x0:.2f} {y0:.2f}L{x1:.2f} {y1:.2f}' for (x0, y0), (x1, y1) in keep)
    return svg(f'<path d="{d}" fill="none" stroke="{OR}" stroke-width="2" stroke-linecap="round"/>', S), len(keep)


# ---------------------------------------------------------------- soner: the brown 24-sided ring behind the wheel
def ngon(r, n=24, rot=0, c=256):
    return ' '.join(('M' if i == 0 else 'L') + f'{c + r * math.cos(math.radians(rot + 360 * i / n)):.3f} {c - r * math.sin(math.radians(rot + 360 * i / n)):.3f}' for i in range(n)) + 'Z'


def ray(a, r0, r1, c=256):
    t = math.radians(a)
    return f'M{c + r0 * math.cos(t):.3f} {c - r0 * math.sin(t):.3f}L{c + r1 * math.cos(t):.3f} {c - r1 * math.sin(t):.3f}'


def soner():
    S = 512
    b = [f'<rect x=".5" y=".5" width="511" height="511" fill="none" stroke="rgb(48,48,48)" stroke-opacity=".75"/><g opacity=".8">',
         f'<path d="{ngon(211.4)}{ngon(175.8)}" fill="rgb(123,48,4)" fill-rule="evenodd"/>',
         f'<path d="{ngon(210.3)}" fill="none" stroke="rgb(255,98,8)" stroke-width="1.6" stroke-linejoin="round"/>']
    t = ' '.join(ray(a, 199 if a % 90 == 0 else 203.5, 210, ) if a % 90 == 0 else ray(a, 204, 207.5) for a in range(0, 360, 30))
    b.append(f'<path d="{t}" stroke="rgb(255,98,8)" stroke-width="1.2" fill="none"/></g>')
    return svg(''.join(b), S)


# ---------------------------------------------------------------- soner_up / soner_down: the MAGI dial (drawn unmirrored, then flipped)
GR = 'rgb(124,204,3)'; GRB = 'rgb(134,221,4)'; ORL = 'rgb(246,95,8)'


def text(k, s, size, x, y, track=0, anchor='start'):
    import vec2; _fonts()
    d, adv = vec2.textpath(k, s, size, 0, 0, track)
    dx = {'start': 0, 'middle': -adv / 2, 'end': -adv}[anchor]
    return d, x + dx, y


def _fonts():
    import vec2
    vec2.FN.setdefault('Saira', 'vec/fonts/Saira-ExpandedBold.ttf')   # OFL; Saira Bold at its widest, for the dial numbers


def tpath(k, s, size, x, y, track=0, anchor='start', rot=0, about=None, sx=1, **attr):
    import vec2; _fonts()
    d, adv = vec2.textpath(k, s, size, 0, 0, track)
    dx = {'start': 0, 'middle': -adv / 2, 'end': -adv}[anchor] * sx
    a = ' '.join(f'{k.replace("_", "-")}="{v}"' for k, v in attr.items())
    r = f' rotate({rot:.3f} {about[0]:.3f} {about[1]:.3f})' if rot else ''
    return f'<path transform="{r} translate({x + dx:.3f} {y:.3f}) scale({sx} 1)" d="{d}" {a}/>'


def dial(down=False):
    c = 256; b = []
    grad = ('<radialGradient id="g" gradientUnits="userSpaceOnUse" cx="256" cy="256" r="211">'
            + ''.join(f'<stop offset="{r / 211:.4f}" stop-color="rgb{col}"/>' for r, col in
                      ((175.5, (31, 32, 25)), (185, (47, 57, 33)), (195, (59, 79, 27)), (206.5, (65, 103, 8)), (207.5, (66, 106, 6)), (209.3, (134, 221, 4))))
            + '</radialGradient>')
    b.append(f'<circle cx="{c}" cy="{c}" r="192.4" fill="none" stroke="url(#g)" stroke-width="36.6"/>')   # 174.1 .. 210.7
    if down:   # hazard stripes across the bottom of the ring
        st = ''.join(f'<path d="M{q - 380:.2f} 380H{q + 14 - 380:.2f}L{q + 14 - 512:.2f} 512H{q - 512:.2f}Z"/>' for q in (613.5 + 28.5 * i for i in range(-14, 14)))
        grad += (f'<clipPath id="band"><path clip-rule="evenodd" d="M{c - 211} {c}a211 211 0 1 0 422 0a211 211 0 1 0 -422 0Z'
                 f'M{c - 173.4} {c}a173.4 173.4 0 1 0 346.8 0a173.4 173.4 0 1 0 -346.8 0Z"/></clipPath>'
                 '<clipPath id="low"><rect x="0" y="391.5" width="512" height="121"/></clipPath>')
        b.append(f'<g clip-path="url(#low)"><g clip-path="url(#band)" fill="rgb(132,217,4)">{st}</g></g>')
    b.append(f'<circle cx="{c}" cy="{c}" r="209.3" fill="none" stroke="{GRB}" stroke-width="2.6"/>')
    b.append(f'<circle cx="{c}" cy="{c}" r="174.1" fill="none" stroke="rgb(63,105,3)" stroke-width="1.5"/>')
    arc = lambda a0, a1, r: f'M{c + r * math.cos(math.radians(a0)):.3f} {c - r * math.sin(math.radians(a0)):.3f}A{r} {r} 0 0 0 {c + r * math.cos(math.radians(a1)):.3f} {c - r * math.sin(math.radians(a1)):.3f}'
    b.append(f'<path d="{arc(-13.6, 13.6, 223.4)}{arc(166.4, 193.6, 223.4)}" fill="none" stroke="{GRB}" stroke-width="3.3"/>')
    o = f'fill="none" stroke="{ORL}" stroke-width="1.8"'
    b.append(f'<g {o} stroke-opacity=".95"><circle cx="{c}" cy="{c}" r="39.7"/><circle cx="{c}" cy="{c}" r="151.7"/><circle cx="{c}" cy="{c}" r="167.3"/></g>')
    g = []; od = []; lab = []
    for k in range(8):
        phi = 270 + 45 * k
        g.append(ray(phi, 157.3, 162))
        if down and k == 0: continue   # the triangle stands in for 01
        g.append(ray(phi, 77.5 if phi % 180 == 90 else 109.5, 126.5))
        od.append(ray(phi, 142.6, 146.9))
        t = math.radians(phi); x = c + 137.7 * math.cos(t); y = c - 137.7 * math.sin(t)
        lab.append(tpath('Saira', '%02d' % (k + 1), 7.3, x, y + 2.5, 0, 'middle', rot=(-phi - 90) % 360, about=(x, y), sx=1.3, fill=ORL, fill_opacity='.9'))
    b.append(f'<path d="{" ".join(g)}" stroke="{GR}" stroke-opacity=".85" stroke-width="2" fill="none"/>')
    b.append(f'<path d="{" ".join(od)}" stroke="{ORL}" stroke-opacity=".85" stroke-width="2" fill="none"/>')
    b += lab
    b.append(tpath('Bd', 'MAGI', 22.85, 225.8, 260.9, .35, fill='none', stroke=ORL, stroke_width='1.05', stroke_linejoin='round'))
    b.append(tpath('Md', 'SYSTEM', 6.0, 243.03, 269.05, 0, fill=ORL))
    if down:
        hx = lambda cx, cy, R=48.68: 'M' + 'L'.join(f'{cx + R * math.cos(math.radians(60 * i)):.3f} {cy + R * math.sin(math.radians(60 * i)):.3f}' for i in range(6)) + 'Z'
        b.append(f'<path d="{hx(179.71, 300.24)}{hx(332.63, 300.24)}{hx(256.17, 344.14)}" fill="none" stroke="{ORL}" stroke-opacity=".95" stroke-width="1.1"/>')
        for name, x, y, mx, my in (('Melchior 1', 142.41, 310.45, 142.72, 298.1), ('Casper 3', 294.75, 310.58, 295.39, 298.12), ('Balthasar 2', 219.6, 354.6, 220.0, 342.0)):
            b.append(tpath('Bd', 'MAGI', 10.6, mx, my, sx=.94, fill=ORL))
            b.append(tpath('Bd', name, 14.9, x, y, sx=.91, fill=ORL))
        b.append(f'<path d="M250.3 391.8H261.7L256 401.6Z" fill="{GRB}"/>')
        b.append(tpath('Saira', 'MAGI System', 7.27, 226.0, 478.2, sx=1.2, rot=180, about=(258, 474.5), fill=ORL, fill_opacity='.9'))
    return grad, b


def soner_up():
    grad, b = dial()
    return svg(f'<g transform="translate(512 0) scale(-1 1)">{"".join(b)}</g>', 512, grad)


def soner_down():
    grad, b = dial(True)
    return svg(f'<g transform="translate(512 0) scale(-1 1)">{"".join(b)}</g>', 512, grad)


ART = {'polytope': polytope, 'soner': soner, 'soner_up': soner_up, 'soner_down': soner_down}

if __name__ == '__main__':
    os.makedirs(OUT, exist_ok=True)
    for n in sys.argv[1:] or ART:
        r = ART[n](); s = r[0] if isinstance(r, tuple) else r
        open(f'{OUT}/{n}.svg', 'w').write(s)
        im = render(s, HD)
        if n == 'polytope':   # loaded without premultiplying: transparent pixels must carry the line colour, or edges filter toward black
            a = np.array(im); a[..., :3] = (255, 98, 0); im = Image.fromarray(a)
        im.save(f'png/hd_{n}.png', optimize=True)
        print(n, r[1:] if isinstance(r, tuple) else '')
