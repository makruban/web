"""Перезбирає легкі шрифти сайту (web/fonts/*/*.woff2).

Потрібно: Python 3 і `pip install fonttools brotli`.
Джерела (OFL): Onest[wght].ttf з github.com/google/fonts (ofl/onest),
JetBrainsMono[wght].ttf з офіційного релізу github.com/JetBrains/JetBrainsMono (v2.304;
у версіях з Google Fonts немає ₴).
Запуск: python3 tool/subset_fonts.py <Onest[wght].ttf> <JetBrainsMono[wght].ttf> web/fonts
Скрипт додає до набору всі символи, знайдені в lib/, web/styles і build/jaspr/index.html.
"""
import sys, re, glob
from fontTools.ttLib import TTFont
from fontTools.varLib import instancer
from fontTools import subset
BASE = list(range(0x20,0x7F)) + [0xA0,0xA9,0xAB,0xB0,0xB7,0xBB,0xD7,0x2BC,0x2009,0x2011,0x2013,0x2014,0x2018,0x2019,0x201A,0x201C,0x201D,0x201E,0x2022,0x2026,0x202F,0x20AC,0x20B4,0x2116,0x2190,0x2191,0x2192,0x2193,0x2212,0x2248,0x2713,0x2116,0x301] + list(range(0x400,0x460)) + [0x490,0x491]
# символи, що реально є на сторінці
text=''
for f in glob.glob('build/jaspr/index.html')+glob.glob('lib/**/*.dart',recursive=True)+glob.glob('web/styles/*.css'):
    text+=open(f,encoding='utf-8').read()
used={ord(c) for c in text if ord(c)>=0x20}
extra=sorted(c for c in used if c not in BASE and c<0x10000 and not (0x2500<=c<0x2600))
print('Додаткові символи зі сторінки:', ''.join(chr(c) for c in extra))
def make(src, out, lo, hi):
    f=TTFont(src, lazy=False)
    f=instancer.instantiateVariableFont(f, {'wght':(lo,hi)})
    import io; b=io.BytesIO(); f.save(b); b.seek(0); f=TTFont(b, lazy=False)
    opts=subset.Options(); opts.flavor='woff2'; opts.layout_features=['*']; opts.name_IDs=['*']; opts.notdef_outline=True
    s=subset.Subsetter(opts); s.populate(unicodes=BASE+extra); s.subset(f)
    f.flavor='woff2'; f.save(out)
make(sys.argv[1], sys.argv[3]+'/onest/onest.woff2', 400, 700)
make(sys.argv[2], sys.argv[3]+'/jetbrains-mono/jetbrains-mono.woff2', 400, 700)
