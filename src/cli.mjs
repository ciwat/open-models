#!/usr/bin/env node
import fs from 'node:fs';
import path from 'node:path';
import { ROOT } from './util.mjs';
import { readManifest, writeManifest } from './manifest.mjs';
import { gallery } from './gallery.mjs';

const SOURCES = ['nasa', 'kaykit', 'khronos', 'polyhaven', 'smithsonian', 'ambientcg', 'threedscans', 'quaternius', 'manual'];
const [cmd, ...args] = process.argv.slice(2);
const flag = (name) => { const i = args.indexOf(`--${name}`); return i < 0 ? undefined : args[i + 1]; };
// Accept "a,b" or "a, b" (cmd splits the latter into two arguments).
const firstFlag = args.findIndex((a) => a.startsWith('--'));
const given = args.slice(0, firstFlag < 0 ? args.length : firstFlag).join(',').split(',').filter(Boolean);
const names = given.length ? given : ['nasa', 'kaykit', 'khronos', 'manual'];
const match = flag('match')?.toLowerCase();
const limit = Number(flag('limit') || Infinity);

async function* items(name, max = limit) {
  if (!SOURCES.includes(name)) throw new Error(`unknown source ${name}; choose from ${SOURCES.join(', ')}`);
  let n = 0;
  for await (const item of (await import(`./adapters/${name}.mjs`)).discover({ limit: max })) {
    if (match && !item.title.toLowerCase().includes(match)) continue;
    if (n++ >= max) return;
    yield item;
  }
}

if (cmd === 'discover') {
  for (const s of names) for await (const i of items(s)) console.log(`${s}\t${i.id}\t${i.license}\t${i.title}`);
} else if (cmd === 'build') {
  const { build } = await import('./build.mjs');
  const rows = new Map(readManifest().map((r) => [r.path, r]));
  const failures = [];
  for (const s of names) {
    const ids = new Set();
    // --limit counts models in the library, so dead downloads don't use it up.
    let have = 0, n = 0, streak = 0;
    try {
      for await (const item of items(s, Infinity)) {
        // Two upstream files can share a name; keep both.
        let id = item.id;
        for (let k = 2; ids.has(id); k++) id = `${item.id}-${k}`;
        ids.add(id);
        item.id = id;
        if (rows.has(`assets/${s}/${id}`) && !args.includes('--force')) have++;
        else {
          try {
            const row = await build(item);
            rows.set(row.path, row);
            have++;
            streak = 0;
            console.error(`ok    ${s}/${id}`);
          } catch (e) {
            failures.push(`${s}\t${id}\t${e.message}`);
            streak++;
            console.error(`fail  ${s}/${id}: ${e.message.slice(0, 80)}`);
          }
          if (++n % 25 === 0) writeManifest([...rows.values()]);
        }
        if (have >= limit) break;
        if (streak >= 100) throw new Error('stopped after 100 failures in a row');
      }
    } catch (e) { failures.push(`${s}\t*\t${e.message}`); }
    writeManifest([...rows.values()]);
    console.error(`${s}: done, ${have} in library, ${n} attempted`);
  }
  fs.writeFileSync(path.join(ROOT, 'failures.tsv'), failures.join('\n') + (failures.length ? '\n' : ''));
  gallery();
  console.error(`${rows.size} in manifest, ${failures.length} failed`);
} else if (cmd === 'verify') {
  const { verify } = await import('./verify.mjs');
  const { count, problems } = await verify();
  console.log(problems.join('\n') || 'ok', `\n${count} assets checked, ${problems.length} problems`);
  process.exitCode = problems.length ? 1 : 0;
} else if (cmd === 'pack') {
  if (!args[0]) throw new Error('usage: cli.mjs pack path/to/selection.json');
  const { pack } = await import('./pack.mjs');
  const { out, models, skipped } = await pack(path.resolve(args[0]));
  for (const s of skipped) console.warn(`skipped ${s}`);
  console.log(`${models.length} models, ${models.reduce((t, m) => t + m.triangles, 0)} triangles -> ${out}`);
} else if (cmd === 'gallery') {
  console.log(`${gallery()} entries`);
} else {
  console.log('usage: cli.mjs discover|build|verify|gallery|pack [source,source] [--limit N] [--match word] [--force]');
}
