"""The launcher's 3D wheel node labels (joint_a1 ... joint_h1, 64x128) redrawn as SVG at 4x.
Each label: a hazard-stripe bar, "A/1" (letter, slash, small digit) in Helvetica Neue, an orange callout, and the
node's polygon. Bar and callout are the same in every label; text is fitted to the original, the polygon traced from it.
The callout's own text is ~3px tall and can't be read, so it stays the original pixels (smoothly enlarged).
Writes vec/joints/<name>.svg and extra/assets/hd/<name>.png.
  python3 -I vec/joints.py [name ...]      (run from the repo root)"""
import sys, os, io, glob, re
sys.path.insert(0, 'vec')
import numpy as np, cv2, resvg_py
from PIL import Image
import vec2
S = 4; W, H = 64, 128; P0 = 8
OR, GR, DK, TX = 'rgb(246,95,8)', 'rgb(132,217,4)', 'rgb(52,20,5)', 'rgb(255,155,24)'


def bar():
    x0, x1, y0, y1 = 13.6, 50.4, 5.0, 12.6
    st = ''.join(f'<path d="M{q:.2f} {y0 - 1}h3.4L{q + 3.4 - (y1 - y0 + 2):.2f} {y1 + 1}h-3.4Z"/>' for q in np.arange(5.3, 60, 7))
    r = 2.0
    left = f'M23 {y0}H{x0 + r}Q{x0} {y0} {x0} {y0 + r}V{y1 - .6}'
    right = f'M40.5 {y0}H{x1 - r}Q{x1} {y0} {x1} {y0 + r}V{y1 - .6}'
    return (f'<clipPath id="bar"><rect x="{x0}" y="{y0 + .4}" width="{x1 - x0}" height="{y1 - y0 - .4}"/></clipPath>'
            f'<g clip-path="url(#bar)"><rect x="{x0}" y="{y0}" width="{x1 - x0}" height="{y1 - y0}" fill="{GR}"/>'
            f'<g fill="{DK}">{st}</g></g>'
            f'<path d="{left}{right}" fill="none" stroke="{OR}" stroke-width="2"/>')


def callout():
    return f'<path d="M13.4 36H49.6V44.5H35.1L31.3 49.8L27.5 44.5H13.4Z" fill="{OR}"/>'


def poly(a):
    """the polygon in the lower part, from its outline: (svg path, fill rgba)"""
    al = a[51:, :, 3].astype(np.float32) / 255
    if al.max() < .3: return '', None
    m = al > .5
    core = cv2.erode((al > al.max() * .8).astype(np.uint8), np.ones((3, 3), np.uint8)) > 0
    col = np.median(a[51:][core][:, :3], axis=0); amax = float(np.median(al[core]))
    big = cv2.resize(al, (W * 8, al.shape[0] * 8), interpolation=cv2.INTER_CUBIC)
    cs, _ = cv2.findContours((big > al.max() * .5).astype(np.uint8), cv2.RETR_EXTERNAL, cv2.CHAIN_APPROX_NONE)
    d = ''
    for c in cs:
        if cv2.contourArea(c) < 64 * 4: continue
        p = cv2.approxPolyDP(c, 5.0, True)[:, 0] / 8 + [0, 51]
        d += 'M' + 'L'.join(f'{x + .06:.2f} {y + .06:.2f}' for x, y in p) + 'Z'
    return d, (col, amax)


def fit_text(name, a):
    L, N = name[6].upper(), name[7]
    # letter + slash share a size; the digit is smaller. Fit each to the original's coverage (padded: room for the template)
    T = np.pad(a[14:34, :, 3].astype(np.float32) / 255, ((P0, P0), (0, 0)))
    _, k1, q1, d1 = vec2.fit(T, L + '/', ('Md',), 18, 24, .5)
    # the digit: blank out what the letter + slash cover, fit the rest
    c1 = vec2.down(vec2.svgcov(vec2.P(d1), W, T.shape[0], 4), 4)
    R = np.where(c1 > .05, 0, T); R[:, :int(np.where(c1.max(0) > .3)[0].max()) - 1] = 0
    _, k2, q2, d2 = vec2.fit(R, N, ('Md',), 10, 15, .5)
    return d1 + d2, (k1, q1, k2, q2)


def label(name):
    a = np.asarray(Image.open(f'apk/res/drawable/{name}.png').convert('RGBA'))
    td, info = fit_text(name, a)
    pd, pc = poly(a)
    b = [bar(), callout(), f'<path transform="translate(0 {14 - P0})" d="{td}" fill="{TX}"/>']
    if pd:
        (r, g, bl), al = pc
        b.append(f'<path d="{pd}" fill="rgb({r:.0f},{g:.0f},{bl:.0f})" fill-opacity="{al:.3f}"/>')
    s = f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}">{"".join(b)}</svg>'
    return s, a, info


def render(s, scale):
    s = s.replace(f'width="{W}" height="{H}"', f'width="{W * scale}" height="{H * scale}"', 1)
    return Image.open(io.BytesIO(bytes(resvg_py.svg_to_bytes(svg_string=s)))).convert('RGBA')


def finish(s, a):
    im = render(s, S)
    # the callout's unreadable text: the original pixels, enlarged smoothly, inside the (opaque) box
    x0, y0, x1, y1 = 15, 37, 33, 43
    t = Image.fromarray(a[y0:y1, x0:x1]).resize(((x1 - x0) * S, (y1 - y0) * S), Image.BICUBIC)
    im.paste(t, (x0 * S, y0 * S))
    return im


def prem(p):
    p = p.astype(np.float32) / 255; p[..., :3] *= p[..., 3:]; return p


if __name__ == '__main__':
    names = sys.argv[1:] or sorted(os.path.basename(f)[:-4] for f in glob.glob('apk/res/drawable/joint_*.png'))
    os.makedirs('vec/joints', exist_ok=True); os.makedirs('extra/assets/hd', exist_ok=True)
    for n in names:
        s, a, info = label(n)
        open(f'vec/joints/{n}.svg', 'w').write(s)
        im = finish(s, a); im.save(f'extra/assets/hd/{n}.png', optimize=True)
        small = np.asarray(im.resize((W, H), Image.BOX))
        print(n, info[0], [round(v, 2) for v in info[1]], info[2], [round(v, 2) for v in info[3]],
              'diff %.2f' % (np.abs(prem(small) - prem(a)).mean() * 255))
