import struct
B='png/'
rd=lambda f: (lambda d: open(B+f,'rb').read())
def launcher(d):
    a=b'\x08\0\0\x05'+struct.pack('<I',0x26701); assert d.count(a)==2
    return d.replace(a,b'\x08\0\0\x10\xff\xff\xff\xff')
def dim(d,a,b,n):
    f=lambda v: b'\x08\0\0\x05'+struct.pack('<I',v)
    assert d.count(f(a))==n; return d.replace(f(a),b if isinstance(b,bytes) else f(b))
def launcher3(d):
    d=launcher(d); d=dim(d,0x3901,0x4601,1); d=dim(d,0x3301,0x3f01,5)
    return dim(d,0xADC011,b'\x08\0\0\x10\xff\xff\xff\xff',1)
PATCH={'res/layout/launcher.xml':launcher3,'res/layout/workspace_screen.xml':lambda d: dim(d,0x3501,0x4201,1),
'res/raw/polytope.pvr':rd('hd_polytope.png'),'res/raw/soner.pvr':rd('hd_soner.png'),'res/raw/soner_up.pvr':rd('hd_soner_up.png'),'res/raw/soner_down.pvr':rd('hd_soner_down.png')}   # vec/globe.py

PATCH['res/raw/fragment.shader']=lambda d: d.replace(b'precision mediump float',b'precision highp float').replace(b'uniform sampler2D',b'uniform float uDim;\r\nuniform float uFade;\r\nuniform sampler2D').replace(b'gl_FragColor = color;',b'gl_FragColor = vec4(color.rgb * uDim, color.a) * uFade;').replace(b'0.2',b'0.02')
