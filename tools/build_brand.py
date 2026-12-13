#!/usr/bin/env python3
"""PulseUI brand assets: logo mark, wordmark, banner (tilted theme collage) and hero image. Needs Pillow + Inter font."""
import os, math
from PIL import Image, ImageDraw, ImageFont, ImageFilter, ImageChops

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ICON = os.path.join(ROOT, 'icons', 'png'); OUT = os.path.join(ROOT, 'assets'); os.makedirs(OUT, exist_ok=True)
FD = '/usr/share/fonts/opentype/inter/'
def font(w, s): return ImageFont.truetype(FD + 'Inter-%s.otf' % w, s)
def hexc(h): return tuple(int(h[i:i+2], 16) for i in (0, 2, 4))
def lerp(a, b, t): return tuple(round(a[i] + (b[i]-a[i])*t) for i in range(3))
MAG = hexc('c026d3')

# ---------------- logo mark ----------------
# "P" whose bowl is a ping: stem + ring, a solid dot in the counter and a fading ripple ring outside.
GW, GH = 700, 880          # glyph bounding box (design units)
def _glyph_masks(S):
    """returns (solid_mask, ripple_mask) as L images of size S x S, glyph centered. Unit = S/1024 * k"""
    k = S/1024.0
    ox, oy = (1024-GW)/2 - 140, (1024-GH)/2 - 80      # place stem-left at ox+140? (tuned below)
    def X(v): return (v+ox)*k
    def Y(v): return (v+oy)*k
    solid = Image.new('L', (S, S), 0); d = ImageDraw.Draw(solid)
    cx, cy, ro, ri = 470, 360, 290, 135
    d.rounded_rectangle([X(150), Y(cy-ro), X(300), Y(cy-ro+GH)], radius=75*k, fill=255)          # stem
    d.rectangle([X(225), Y(cy-ro), X(cx), Y(cy)], fill=255)                                        # flat top edge
    d.ellipse([X(cx-ro), Y(cy-ro), X(cx+ro), Y(cy+ro)], fill=255)                                  # bowl outer
    d.ellipse([X(cx-ri), Y(cy-ri), X(cx+ri), Y(cy+ri)], fill=0)                                    # counter
    r = 66; d.ellipse([X(cx-r), Y(cy-r), X(cx+r), Y(cy+r)], fill=255)                              # ping dot
    rip = Image.new('L', (S, S), 0); dr = ImageDraw.Draw(rip)
    R, w = 372, 34
    pts = [(X(cx+R*math.cos(math.radians(a))), Y(cy+R*math.sin(math.radians(a)))) for a in [-62+124*i/60 for i in range(61)]]
    dr.line(pts, fill=255, width=int(w*k), joint='curve')
    for x, y in (pts[0], pts[-1]): dr.ellipse([x-w*k/2, y-w*k/2, x+w*k/2, y+w*k/2], fill=255)
    return solid, rip
def _gradient(S, c0, c1):
    g = Image.new('RGB', (S, S)); px = g.load()
    for y in range(S):
        for x in range(S):
            t = min(1, max(0, (x*0.45 + y*0.9)/(S*1.0)))
            px[x, y] = lerp(c0, c1, t)
    return g
def mark(size=512, fill=(255, 255, 255), gradient=None, ripple=0.38, container=None):
    """glyph on transparent (or inside a dark rounded container). gradient=(c0,c1) overrides fill."""
    ss = 2; S = size*ss
    solid, rip = _glyph_masks(S)
    alpha = ImageChops.lighter(solid, rip.point(lambda v: int(v*ripple)))
    col = _gradient(S, *gradient) if gradient else Image.new('RGB', (S, S), fill)
    glyph = col.convert('RGBA'); glyph.putalpha(alpha)
    bb = alpha.getbbox(); glyph = glyph.crop(bb)                       # tight crop, then pad to a centered square
    side = int(max(glyph.size)*1.0); sq = Image.new('RGBA', (side, side), (0, 0, 0, 0))
    sq.alpha_composite(glyph, ((side-glyph.width)//2, (side-glyph.height)//2)); glyph = sq.resize((S, S), Image.LANCZOS)
    if container:
        bg = Image.new('RGBA', (S, S), (0, 0, 0, 0)); d = ImageDraw.Draw(bg)
        d.rounded_rectangle([0, 0, S-1, S-1], radius=int(S*0.225), fill=container + (255,))
        d.rounded_rectangle([S*0.012, S*0.012, S-1-S*0.012, S-1-S*0.012], radius=int(S*0.215), outline=(255, 255, 255, 34), width=max(2, int(S*0.008)))
        g2 = glyph.resize((int(S*0.66), int(S*0.66)), Image.LANCZOS)
        bg.alpha_composite(g2, ((S-g2.width)//2, (S-g2.height)//2)); glyph = bg
    return glyph.resize((size, size), Image.LANCZOS)
GRAD = (MAG, hexc('6366f1'))
def mark_svg(path):
    x0, y0 = 470+372*math.cos(math.radians(-62)), 360+372*math.sin(math.radians(-62))
    x1, y1 = 470+372*math.cos(math.radians(62)), 360+372*math.sin(math.radians(62))
    open(path, 'w').write(f'''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1024 1024" width="512" height="512">
  <defs>
    <linearGradient id="g" gradientUnits="userSpaceOnUse" x1="0" y1="0" x2="640" y2="1100"><stop offset="0" stop-color="#c026d3"/><stop offset="1" stop-color="#6366f1"/></linearGradient>
    <mask id="m"><rect width="1024" height="1024" fill="#fff"/><circle cx="470" cy="360" r="135" fill="#000"/></mask>
  </defs>
  <g transform="translate(22 -8)">
    <g fill="url(#g)" mask="url(#m)"><rect x="150" y="70" width="150" height="880" rx="75"/><rect x="225" y="70" width="245" height="290"/><circle cx="470" cy="360" r="290"/></g>
    <circle cx="470" cy="360" r="66" fill="url(#g)"/>
    <path d="M{x0:.1f} {y0:.1f} A372 372 0 0 1 {x1:.1f} {y1:.1f}" fill="none" stroke="url(#g)" stroke-width="34" stroke-linecap="round" opacity="0.38"/>
  </g>
</svg>
''')

# ---------------- mini window mockup ----------------
def icon(name, size, color):
    im = Image.open(os.path.join(ICON, name + '.png')).convert('RGBA').resize((size, size), Image.LANCZOS)
    out = Image.new('RGBA', im.size, color + (255,)); out.putalpha(im.split()[3]); return out
def theme(win, card, text, dim, accent):
    win, card, text, dim, accent = map(hexc, (win, card, text, dim, accent))
    dark = (0.299*win[0] + 0.587*win[1] + 0.114*win[2])/255 < 0.5
    t = dict(Window=win, Card=card, Text=text, Dim=dim, Accent=accent, dark=dark)
    if dark: t.update(Content=lerp(win, (0, 0, 0), .4), Control=lerp(card, (255,)*3, .07), Stroke=lerp(card, (255,)*3, .13), Off=lerp(card, (255,)*3, .08))
    else: t.update(Content=lerp(win, (255,)*3, .6), Control=lerp(card, (0, 0, 0), .06), Stroke=lerp(card, (0, 0, 0), .14), Off=lerp(card, (0, 0, 0), .12))
    return t
THEMES = {
    'obsidian': theme('0c0c0c', '121212', 'f2f2f2', '8a8a8a', 'ffffff'),
    'graphite': theme('1f1f1f', '262626', 'f0f0f0', '9b9b9b', 'ffffff'),
    'magenta':  theme('1c1c1c', '232323', 'f0f0f0', '9b9b9b', 'c026d3'),
    'paper':    theme('efefef', 'ffffff', '111111', '707070', '111111'),
    'teal':     theme('141b1c', '1a2425', 'e8f4f3', '86a3a1', '14b8a6'),
    'amber':    theme('1d1a14', '25211a', 'f5efe3', 'a39a86', 'f59e0b'),
    'violet':   theme('17141f', '1e1a29', 'efeaf8', '9a92b0', '8b5cf6'),
    'rose':     theme('1f1416', '291a1d', 'f8eaec', 'b08f94', 'f43f5e'),
}
def window(t, W=1000, H=640, title='My Script'):
    ss = 2; w, h = W*ss, H*ss
    img = Image.new('RGBA', (w, h), (0, 0, 0, 0)); d = ImageDraw.Draw(img)
    s = lambda v: int(v*ss)
    d.rounded_rectangle([0, 0, w-1, h-1], radius=s(26), fill=t['Window'], outline=t['Stroke'], width=s(1.5))
    onfg = (255, 255, 255) if sum(t['Accent']) < 600 else (17, 17, 17)
    # header
    img.alpha_composite(icon('sparkles', s(32), t['Accent']), (s(24), s(16)))
    d.text((s(68), s(32)), title, font=font('SemiBold', s(22)), fill=t['Text'], anchor='lm')
    for i, n in enumerate(('minus', 'maximize-2', 'x')):
        img.alpha_composite(icon(n, s(22), t['Dim']), (s(W-130+i*38), s(21)))
    # sidebar
    tabs = [('layout-dashboard', 'Overview'), ('user', 'Player'), ('scan-eye', 'Visuals'), ('globe', 'World'), ('bell-ring', 'Alerts'), ('settings', 'Settings')]
    for i, (n, lab) in enumerate(tabs):
        y = 76 + i*52
        if i == 2: d.rounded_rectangle([s(14), s(y), s(206), s(y+44)], radius=s(12), fill=t['Control'], outline=t['Stroke'], width=s(1))
        col = t['Text'] if i == 2 else t['Dim']
        img.alpha_composite(icon(n, s(22), col), (s(30), s(y+11)))
        d.text((s(66), s(y+22)), lab, font=font('Medium', s(17)), fill=col, anchor='lm')
    # content
    cx0, cy0, cx1, cy1 = 220, 76, W-14, H-14
    d.rounded_rectangle([s(cx0), s(cy0), s(cx1), s(cy1)], radius=s(18), fill=t['Content'])
    cw = (cx1-cx0-48)/2
    def card(x, y, ww, hh, name):
        d.rounded_rectangle([s(x), s(y), s(x+ww), s(y+hh)], radius=s(16), fill=t['Card'], outline=t['Stroke'], width=s(1))
        d.text((s(x+20), s(y+28)), name, font=font('SemiBold', s(18)), fill=t['Text'], anchor='lm')
        d.line([s(x), s(y+54), s(x+ww), s(y+54)], fill=t['Stroke'], width=s(1))
    def switch(x, y, on):
        d.rounded_rectangle([s(x), s(y), s(x+46), s(y+26)], radius=s(13), fill=t['Accent'] if on else t['Off'], outline=None if on else t['Stroke'], width=s(1))
        kx = x+33 if on else x+13
        d.ellipse([s(kx-9), s(y+4), s(kx+9), s(y+22)], fill=onfg if on else t['Dim'])
    def row_label(x, y, txt): d.text((s(x+20), s(y)), txt, font=font('Medium', s(16)), fill=t['Text'], anchor='lm')
    x0 = cx0+16; x1 = x0+cw+16
    card(x0, cy0+16, cw, 300, 'General')
    y = cy0+16+54
    row_label(x0, y+28, 'Enabled'); switch(x0+cw-70, y+15, True); y += 56
    row_label(x0, y+20, 'Speed'); d.text((s(x0+cw-20), s(y+20)), '16', font=font('SemiBold', s(15)), fill=t['Dim'], anchor='rm')
    d.rounded_rectangle([s(x0+20), s(y+40), s(x0+cw-20), s(y+48)], radius=s(4), fill=t['Off'])
    d.rounded_rectangle([s(x0+20), s(y+40), s(x0+20+(cw-40)*0.42), s(y+48)], radius=s(4), fill=t['Accent'])
    kx = x0+20+(cw-40)*0.42; d.ellipse([s(kx-10), s(y+34), s(kx+10), s(y+54)], fill=t['Accent'], outline=t['Window'], width=s(3)); y += 72
    row_label(x0, y+26, 'Mode')
    d.rounded_rectangle([s(x0+cw-170), s(y+8), s(x0+cw-20), s(y+44)], radius=s(10), fill=t['Control'], outline=t['Stroke'], width=s(1))
    d.text((s(x0+cw-156), s(y+26)), 'Normal', font=font('Medium', s(15)), fill=t['Text'], anchor='lm')
    img.alpha_composite(icon('chevron-down', s(16), t['Dim']), (s(x0+cw-42), s(y+18)))
    card(x1, cy0+16, cw, 300, 'Actions')
    y = cy0+16+54
    row_label(x1, y+28, 'Version'); d.text((s(x1+cw-20), s(y+28)), '1.0.0', font=font('SemiBold', s(15)), fill=t['Dim'], anchor='rm'); y += 56
    row_label(x1, y+28, 'Notifications'); switch(x1+cw-70, y+15, False); y += 56
    for i, (n, lab) in enumerate((('bell', 'Notify'), ('save', 'Save'))):
        bx = x1+20+i*((cw-52)/2+12); bw = (cw-52)/2
        d.rounded_rectangle([s(bx), s(y+12), s(bx+bw), s(y+56)], radius=s(12), fill=t['Control'], outline=t['Stroke'], width=s(1))
        img.alpha_composite(icon(n, s(20), t['Text']), (s(bx+16), s(y+24)))
        d.text((s(bx+46), s(y+34)), lab, font=font('Medium', s(15)), fill=t['Text'], anchor='lm')
    # lower wide card
    card(x0, cy0+16+316, cw*2+16, H-14-16-(cy0+16+316)-16+0, 'Targets')
    ty = cy0+16+316+54
    for i, lab in enumerate(('Players', 'Items', 'Doors', 'Chests')):
        bx = x0+20+i*((cw*2+16-40)/4); d.rounded_rectangle([s(bx), s(ty+14), s(bx+110), s(ty+46)], radius=s(16), fill=t['Accent'] if i < 2 else t['Control'], outline=None if i < 2 else t['Stroke'], width=s(1))
        d.text((s(bx+55), s(ty+30)), lab, font=font('Medium', s(14)), fill=onfg if i < 2 else t['Dim'], anchor='mm')
    return img.resize((W, H), Image.LANCZOS)

# ---------------- collage ----------------
def collage(size, angle, order, hero_key, cols=6, rows=6, dim=0.58, k=0.6):
    W, H = size
    ww, wh = int(1000*k), int(640*k); gx = gy = int(150*k)
    CW, CH = cols*(ww+gx) + 600, rows*(wh+gy) + 600
    layer = Image.new('RGBA', (CW, CH), (0, 0, 0, 0)); hero = Image.new('RGBA', (CW, CH), (0, 0, 0, 0))
    hr, hc = rows//2, cols//2
    x0 = CW/2 - (hc*(ww+gx) + ww/2); y0 = CH/2 - (hr*(wh+gy) + wh/2)
    cache = {}
    def win(key):
        if key not in cache: cache[key] = window(THEMES[key]).resize((ww, wh), Image.LANCZOS)
        return cache[key]
    sh = Image.new('RGBA', (CW, CH), (0, 0, 0, 0)); sd = ImageDraw.Draw(sh)
    wins = []
    for r in range(rows):
        for c in range(cols):
            is_hero = (r, c) == (hr, hc)
            key = hero_key if is_hero else order[(r*cols + c + r*2) % len(order)]
            px, py = int(x0 + c*(ww+gx)), int(y0 + r*(wh+gy))
            wins.append((key, px, py, is_hero))
            sd.rounded_rectangle([px+8, py+24, px+ww+8, py+wh+24], radius=int(24*k*1.6), fill=(0, 0, 0, 175))
    sh = sh.filter(ImageFilter.GaussianBlur(int(30*k*1.6))); layer.alpha_composite(sh)
    for key, px, py, is_hero in wins:
        (hero if is_hero else layer).alpha_composite(win(key), (px, py))
    layer.alpha_composite(Image.new('RGBA', (CW, CH), (6, 6, 8, int(255*dim))))
    full = Image.alpha_composite(layer, hero)
    full = full.rotate(angle, resample=Image.BICUBIC, center=(CW/2, CH/2))
    l, t = (CW-W)//2, (CH-H)//2
    return full.crop((l, t, l+W, t+H))

def vignette(img, strength=0.75, color=(5, 5, 8)):
    W, H = img.size
    g = Image.radial_gradient('L').resize((W, H)); g = g.point(lambda v: int(min(255, v*1.5*strength)))
    ov = Image.new('RGBA', (W, H), color + (255,)); ov.putalpha(g); return Image.alpha_composite(img, ov)

def glow(img, cx, cy, r, color, alpha=120):
    W, H = img.size; g = Image.radial_gradient('L').resize((2*r, 2*r)).point(lambda v: max(0, 255-int(v*1.4143))).point(lambda v: int(v*alpha/255))
    ov = Image.new('RGBA', (2*r, 2*r), color + (255,)); ov.putalpha(g); img.alpha_composite(ov, (cx-r, cy-r)); return img

def main():
    mark(1024, gradient=GRAD).save(os.path.join(OUT, 'logo.png')); mark_svg(os.path.join(OUT, 'logo.svg'))
    mark(1024).save(os.path.join(OUT, 'logo-white.png'))
    mark(1024, gradient=GRAD, container=(18, 18, 24)).save(os.path.join(OUT, 'app-icon.png'))
    f = font('SemiBold', 220); tw = int(ImageDraw.Draw(Image.new('L', (1, 1))).textlength('PulseUI', font=f))
    wm = Image.new('RGBA', (300+tw+40, 300), (0, 0, 0, 0)); wm.alpha_composite(mark(260, gradient=GRAD, container=(18, 18, 24)), (10, 20))
    ImageDraw.Draw(wm).text((300, 150), 'PulseUI', font=f, fill=(255, 255, 255, 255), anchor='lm'); wm.save(os.path.join(OUT, 'logo-wordmark.png'))

    order = ['graphite', 'magenta', 'teal', 'obsidian', 'violet', 'amber', 'rose']
    # --- banner (WindUI style: title top-left, tilted collage) ---
    W, H = 1920, 1080
    bg = collage((W, H), -24, order, 'paper', dim=0.38, k=0.62)
    base = Image.new('RGBA', (W, H), (14, 14, 18, 255)); base.alpha_composite(bg)
    base = vignette(base, 0.4)
    d = ImageDraw.Draw(base)
    d.text((64, 100), 'PulseUI', font=font('SemiBold', 150), fill=(255, 255, 255, 255), anchor='lm')
    d.text((68, 205), 'Roblox UI Library', font=font('Light', 70), fill=(235, 235, 240, 255), anchor='lm')
    d.text((70, 262), '142 icons  \u00b7  8 themes  \u00b7  one file', font=font('Regular', 34), fill=(170, 170, 180, 255), anchor='lm')
    base.alpha_composite(mark(120, gradient=GRAD, container=(18, 18, 24)), (W-64-120, H-64-120))
    base.convert('RGB').save(os.path.join(OUT, 'banner.png'), optimize=True)

    # --- hero (Gen2 style: centered logo + wordmark over a soft backdrop) ---
    W, H = 2500, 1200
    bg = collage((W, H), -24, order, 'magenta', dim=0.55, k=0.78)
    bg = bg.filter(ImageFilter.GaussianBlur(7))
    base = Image.new('RGBA', (W, H), (10, 10, 14, 255)); base.alpha_composite(bg)
    base = glow(base, W//2, H//2, 900, MAG, 150)
    base = vignette(base, 0.7)
    mk = mark(250, gradient=GRAD); f = font('SemiBold', 190)
    tw = int(ImageDraw.Draw(Image.new('L', (1, 1))).textlength('PulseUI', font=f)); total = 250 + 30 + tw
    sx = (W-total)//2
    base.alpha_composite(mk, (sx, H//2-125))
    ImageDraw.Draw(base).text((sx+250+30, H//2-8), 'PulseUI', font=f, fill=(255, 255, 255, 255), anchor='lm')
    base.convert('RGB').save(os.path.join(OUT, 'hero.png'), optimize=True)
    print('ok')
if __name__ == '__main__': main()
