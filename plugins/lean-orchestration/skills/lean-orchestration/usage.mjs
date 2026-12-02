#!/usr/bin/env node
// Token report for one project, from Claude Code's own transcripts. It reads files only and sends nothing.
//
// usage: node usage.mjs [--days N] [--project DIR] [--cwd PATH]
//   --days N       how many days to show, today included (default 7)
//   --project DIR  the transcript folder (default: ~/.claude/projects/<the current folder, mangled>)
//   --cwd PATH     work out the transcript folder from this project path instead of the current folder
//
// The figures are input-equivalent tokens: each token is weighted by its price relative to a plain input
// token. The weights are cache read 0.1, cache write 1.25 (5-minute cache; a 1-hour cache write costs 2) and
// output 5 (the ratio for most current models). Use them to compare days and to find what's expensive.
// For your plan's real share of usage, check your plan's usage page.
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import readline from 'node:readline';

const args = process.argv.slice(2);
const opt = (name, dflt) => {
  const i = args.indexOf(name);
  return i >= 0 && args[i + 1] ? args[i + 1] : dflt;
};
const days = Math.max(1, Number(opt('--days', 7)) || 7);
const home = process.env.CLAUDE_CONFIG_DIR || path.join(os.homedir(), '.claude');
const projects = path.join(home, 'projects');
// Claude Code names a project's transcript folder after its path, with every character that isn't a letter or
// a digit turned into "-". Very long paths are shortened differently: pass --project for those.
const mangle = (p) => path.resolve(p).replace(/[^a-zA-Z0-9]/g, '-');
function projectDir() {
  const given = opt('--project', '');
  if (given) return given;
  const want = mangle(opt('--cwd', process.cwd()));
  if (fs.existsSync(path.join(projects, want))) return path.join(projects, want);
  // Drive letters and other characters can differ in case.
  const match = fs.existsSync(projects) && fs.readdirSync(projects).find((n) => n.toLowerCase() === want.toLowerCase());
  return path.join(projects, match || want);
}
const dir = projectDir();
if (!fs.existsSync(dir)) {
  console.error(`No transcripts at ${dir}\nRun this from the project's folder, or pass --project <a folder under ${projects}>.`);
  process.exit(1);
}

const W = { in: 1, cw: 1.25, cr: 0.1, out: 5 };
const localDay = (t) => new Date(t).toLocaleDateString('en-CA'); // YYYY-MM-DD in local time
const first = new Date(); first.setHours(0, 0, 0, 0); first.setDate(first.getDate() - (days - 1));
const since = localDay(first);
const today = localDay(Date.now());
const fresh = (p) => fs.statSync(p).mtimeMs >= first.getTime() - 864e5;

// Top-level .jsonl files are main sessions; .jsonl files inside a session's folder are its subagents.
function transcripts() {
  const out = [];
  const walk = (d, depth) => {
    for (const e of fs.readdirSync(d, { withFileTypes: true })) {
      const p = path.join(d, e.name);
      if (e.isDirectory() && depth < 3) walk(p, depth + 1);
      else if (e.isFile() && e.name.endsWith('.jsonl') && fresh(p)) {
        if (depth === 0) { out.push({ p, lead: true, who: 'main session' }); continue; }
        let meta = {};
        try { meta = JSON.parse(fs.readFileSync(p.replace(/\.jsonl$/, '.meta.json'), 'utf8')); } catch {}
        out.push({ p, lead: false, who: meta.name || meta.description || e.name.replace(/\.jsonl$/, '') });
      }
    }
  };
  walk(dir, 0);
  return out;
}

// One entry per API response. Streamed copies of a message repeat its usage, and resumed or forked sessions
// copy earlier history into a new file, so responses are counted once across all files.
const responses = new Map();
for (const t of transcripts()) {
  const rl = readline.createInterface({ input: fs.createReadStream(t.p), crlfDelay: Infinity });
  let n = 0;
  for await (const line of rl) {
    if (!line.includes('"usage"')) continue;
    let o; try { o = JSON.parse(line); } catch { continue; }
    const u = o?.message?.usage;
    if (o.type !== 'assistant' || !u || !o.timestamp) continue;
    const day = localDay(o.timestamp);
    if (day < since || o.message.model === '<synthetic>') continue;
    const it = Array.isArray(u.iterations) ? u.iterations : [];
    const sum = (k) => Math.max(u[k] || 0, it.reduce((a, x) => a + (x[k] || 0), 0));
    const v = {
      in: sum('input_tokens'), cw: sum('cache_creation_input_tokens'), cr: sum('cache_read_input_tokens'),
      out: sum('output_tokens'), day, model: o.message.model || '?',
      lead: t.lead && !o.isSidechain, who: t.lead && o.isSidechain ? 'agent (in main transcript)' : t.who,
    };
    const key = o.message.id || o.requestId || `${t.p}:${n++}`;
    const prev = responses.get(key);
    if (!prev) responses.set(key, v); else for (const f of ['in', 'cw', 'cr', 'out']) prev[f] = Math.max(prev[f], v[f]);
  }
}

const perDay = {}, perAgent = {}, perModel = {};
for (const v of responses.values()) {
  const eq = v.in * W.in + v.cw * W.cw + v.cr * W.cr + v.out * W.out;
  const ctx = v.in + v.cw + v.cr;
  const d = (perDay[v.day] ??= { lead: 0, agents: 0, steps: 0, agentCtx: 0, agentSteps: 0 });
  d[v.lead ? 'lead' : 'agents'] += eq; d.steps++;
  if (!v.lead) { d.agentCtx += ctx; d.agentSteps++; }
  const m = (perModel[v.model] ??= { eq: 0, steps: 0 }); m.eq += eq; m.steps++;
  if (v.day === today) {
    const a = (perAgent[v.who] ??= { eq: 0, steps: 0, ctx: 0, maxCtx: 0, rewrites: 0, models: new Set() });
    a.eq += eq; a.steps++; a.ctx += ctx; a.maxCtx = Math.max(a.maxCtx, ctx); a.models.add(v.model);
    if (ctx > 50e3 && v.cw > ctx / 2) a.rewrites++; // most of a big context written again: usually a wake-up after the cache expired
  }
}

const M = (n) => (n / 1e6).toFixed(1).padStart(8) + 'M';
const K = (n) => (Math.round(n / 1e3) + 'k').padStart(7);
console.log(`Token report for ${dir}\n(input-equivalent tokens; see the header of usage.mjs)\n`);
console.log('day          main      agents     total   steps  agent avg ctx');
for (const day of Object.keys(perDay).sort()) {
  const x = perDay[day];
  console.log(day, M(x.lead), M(x.agents), M(x.lead + x.agents), String(x.steps).padStart(7),
    x.agentSteps ? K(x.agentCtx / x.agentSteps) : '      -');
}
console.log('\nby model, whole period:');
for (const [model, m] of Object.entries(perModel).sort((a, b) => b[1].eq - a[1].eq)) {
  console.log(M(m.eq), String(m.steps).padStart(7), 'steps ', model);
}
const top = Object.entries(perAgent).sort((a, b) => b[1].eq - a[1].eq).slice(0, 10);
if (top.length) {
  console.log('\ntoday, by session or agent:');
  console.log('    tokens  steps  avg ctx  max ctx  rewrites  model / name');
  for (const [who, a] of top) {
    console.log(M(a.eq), String(a.steps).padStart(6), K(a.ctx / a.steps), ' ' + K(a.maxCtx),
      String(a.rewrites).padStart(9), ' ', [...a.models].join(','), '/', String(who).slice(0, 50));
  }
}
console.log('\nWatch for: agent avg ctx above ~100k, a long-lived agent at the top of "today", and rewrites (idle wake-ups).');
