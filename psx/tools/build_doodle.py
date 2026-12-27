"""Put the doodle playground in one file that opens in a browser by itself: python tools/build_doodle.py [out.html]

It runs the same psx.doodle.js, anatomy.json and psx.material.jxs as Max, so run this again after changing any of them."""
import json, pathlib, sys

HERE = pathlib.Path(__file__).resolve().parent.parent
MAX = HERE / 'max'
out = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else HERE / 'doodle-playground.html'
read = lambda p: p.read_text(encoding='utf-8')
files = {p.name: read(p) for p in [MAX / 'anatomy.json', *sorted(MAX.glob('doodle_*.json'))]}
files = {n: json.dumps(json.loads(t), separators=(',', ':')) for n, t in files.items()}
page = read(HERE / 'editor' / 'doodle.html')
for mark, text in [('/*DOODLE*/', read(MAX / 'psx.doodle.js')), ('/*FILES*/', json.dumps(files).replace('<', '\\u003c')), ('/*MATERIAL*/', read(MAX / 'psx.material.jxs'))]:
    assert page.count(mark) == 1 and '</script' not in text, mark
    page = page.replace(mark, text)
out.write_text(page, encoding='utf-8')
print(out, len(page) // 1024, 'KB')
