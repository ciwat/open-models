import fs from 'node:fs';
import path from 'node:path';
import { ROOT } from './util.mjs';
import { readManifest } from './manifest.mjs';

export function gallery() {
  const rows = readManifest().map(({ source, id, title, creator, license, sourceUrl, triangles, review, path: p, note }) =>
    ({ source, id, title, creator, license, sourceUrl, triangles, review, p, note }));
  // "<" is escaped so titles from upstream can't break out of the script block.
  const data = JSON.stringify(rows).replace(/</g, '\\u003c');
  fs.writeFileSync(path.join(ROOT, 'index.html'), `<!doctype html>
<meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Low-poly library</title>
<style>body{font:14px system-ui;margin:16px;background:#f5f5f5;color:#222}#g{display:grid;grid-template-columns:repeat(auto-fill,minmax(180px,1fr));gap:12px}
figure{margin:0;background:#fff;padding:8px;border-radius:6px}img{width:100%}figcaption{overflow-wrap:anywhere}input,select,label{font:inherit;margin:0 8px 12px 0}a{color:#05a}</style>
<h1>Low-poly library</h1><input id="q" placeholder="Search"><select id="s"><option value="">All sources</option></select><label><input type="checkbox" id="r"> needs review</label><span id="n"></span><div id="g"></div>
<script>
const D=${data};
for(const s of new Set(D.map(d=>d.source)))document.getElementById('s').add(new Option(s,s));
const el=(t,p={})=>Object.assign(document.createElement(t),p);
function draw(){const q=document.getElementById('q').value.toLowerCase(),s=document.getElementById('s').value,r=document.getElementById('r').checked;
const L=D.filter(d=>(!s||d.source===s)&&(!r||d.review)&&d.title.toLowerCase().includes(q));
document.getElementById('n').textContent=L.length+' of '+D.length;
document.getElementById('g').replaceChildren(...L.map(d=>{const f=el('figure'),c=el('figcaption');
f.append(el('img',{src:d.p+'/thumb.webp',loading:'lazy',alt:d.title}),c);
c.append(el('b',{textContent:d.title}),el('div',{textContent:d.triangles.after+' tris, '+d.license+(d.review?', review':'')}),
el('a',{href:d.p+'/model.glb',textContent:'model'}),' ',/^https:/.test(d.sourceUrl)?el('a',{href:d.sourceUrl,textContent:'source'}):'');return f}))}
for(const i of ['q','s','r'])document.getElementById(i).addEventListener('input',draw);draw();
</script>`);
  return rows.length;
}
