#!/usr/bin/env python3
"""Download the NIH 3D models that some templates use into models/: python tools/fetch_nih.py [name ...]
About 515 MB in all. Only public domain and CC-BY entries; the author and licence go in a .txt file next to each model."""
import hashlib, html, os, re, sys, time, urllib.request

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'models'); SITE = 'https://3d.nih.gov'
# name here: entry, start of the file's name, title, author where the page has none
WANTED = {
    'nih-polio-capsid': ('3DPX-001519', 'polio_remesh_clean2_3', 'Polio virus capsid'), 'nih-hpv-capsid': ('3DPX-016170', 'capsid', 'HPV capsid'),
    'nih-heart': ('3DPX-022787', 'heart', 'Human heart'), 'nih-brain': ('3DPX-020960', '3d-vh-m-allen-brain', 'Brain'), 'nih-kidney': ('3DPX-020968', 'vh_f_kidney_r', 'Kidney'),
    'nih-eye': ('3DPX-020962', '3d-vh-f-eye-l', 'Eye'), 'nih-liver': ('3DPX-001486', 'liver_remesh_clean3', 'Liver'), 'nih-lungs': ('3DPX-021148', 'lungs_bronchi', 'Lungs and bronchi'),
    'nih-bronchus': ('3DPX-020976', '3d-vh-f-main-bronchus', 'Main bronchus'), 'nih-neuron': ('3DPX-000529', 'iflsneuron-extrusion', 'EyeWire neuron'),
    'nih-antibody': ('3DPX-015035', '1igt_reworked-mol-surf-lowres-bychain', 'IgG antibody, 1IGT'), 'nih-gfp': ('3DPX-000175', '1gfl-ribbon-thin-rainbow', 'Green fluorescent protein, 1GFL'),
    'nih-pembrolizumab': ('3DPX-012467', '5dk3-ribbon-thin-secondary', 'Pembrolizumab, 5DK3'), 'nih-caffeine': ('3DPX-001005', '2519-cpk-color', 'Caffeine'),
}

def get(url):
    return urllib.request.urlopen(urllib.request.Request(url, headers={'User-Agent': 'psxkit model fetcher (github.com/ciwat/psxkit)'}), timeout=120)

def fetch(name):
    entry, stem, title = WANTED[name]; path = os.path.join(OUT, name + '.glb')
    if os.path.exists(path): print(name, 'is already here'); return
    page = get('%s/entries/%s' % (SITE, entry)).read().decode('utf-8', 'replace'); data = page.replace('\\"', '"')
    m = re.search(r'"name":"%s[^"/]*\.glb"(?:(?!"name":").)*?"eTag":"([^"]*)","fileSize":(\d+).{0,40}?"outputFileUrl":"(/[^"]+)"' % re.escape(stem), data)
    lic = re.search(r'creativecommons\.org/(licenses/[a-z-]+|publicdomain/zero)/', page)
    if not m or not lic: raise RuntimeError('the page for %s has changed; download it by hand from %s/entries/%s' % (name, SITE, entry))
    if lic[1] not in ('licenses/by', 'publicdomain/zero'): raise RuntimeError('%s is now under %s, so it was not downloaded' % (name, lic[1]))
    text = re.sub(r'(\|\s*)+', '|', html.unescape(re.sub(r'<[^>]+>', '|', page))); by = re.search(r'Created by\|([^|]{2,80})\|', text)
    md5 = hashlib.md5(); size = 0; os.makedirs(OUT, exist_ok=True)
    with get(SITE + '/api' + m[3]) as r, open(path + '.part', 'wb') as f:
        while d := r.read(1 << 20): f.write(d); md5.update(d); size += len(d)
    if size != int(m[2]) or ('-' not in m[1] and md5.hexdigest() != m[1]): os.remove(path + '.part'); raise RuntimeError(name + ' did not arrive whole; try again')
    os.replace(path + '.part', path)
    with open(path[:-4] + '.txt', 'w', encoding='utf-8') as f: f.write('%s by %s, NIH 3D %s, %s, %s/entries/%s\n' % (title, by[1].strip() if by else 'NIH 3D', entry, 'CC-BY 4.0' if 'licenses' in lic[1] else 'public domain', SITE, entry))
    print('%-18s %6.1f MB' % (name, size/1e6), flush=True); time.sleep(1)

if __name__ == '__main__':
    bad = [n for n in sys.argv[1:] if n not in WANTED]
    if bad: sys.exit('Not in the list: %s\nChoose from: %s' % (', '.join(bad), ', '.join(WANTED)))
    failed = 0
    for n in sys.argv[1:] or WANTED:
        try: fetch(n)
        except (OSError, RuntimeError) as e: failed = 1; print(n + ':', e)
    sys.exit(failed)
