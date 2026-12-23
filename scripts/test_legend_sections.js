// scripts/test_legend_sections.js [ATLAS_DIR]
// Tests dynamic-atlas-v8/legend-sections.js (9.6.5) on the real panel markup
// under jsdom: the automatic fold of the political section, a hand toggle that
// wins over it, the counts read from drawn rows, keyboard access, the
// load-time sync for the hash moment, a cripple pass that removes that sync,
// and the build order. Needs jsdom, which is not in the tree: in a scratch
// folder `npm init -y && npm install jsdom`, then
//   NODE_PATH=<scratch>/node_modules node scripts/test_legend_sections.js .
// Prints "N passed, M failed" and exits 1 on any failure. 15 cases, 2026-12-21.
const fs = require('fs'), path = require('path');
const { JSDOM } = require('jsdom');
const ATLAS = process.argv[2] || '.';
const html = fs.readFileSync(path.join(ATLAS, 'dynamic-atlas-v8/index.html'), 'utf8');
// Brief 12-23 (Klatch unit-667): anchors are counted and refused unless they occur exactly once.
const at = (hay, needle) => { const n = hay.split(needle).length - 1; if (n !== 1) { console.error('legend sections tests: anchor ' + JSON.stringify(needle) + ' occurs ' + n + ' time(s), expected 1 — the test cannot locate its subject (NOT OK)'); process.exit(2); } return hay.indexOf(needle); };
const panel = html.slice(at(html, '<div id="layers-panel">'), at(html, '<!-- External'));
const script = fs.readFileSync(path.join(ATLAS, 'dynamic-atlas-v8/legend-sections.js'), 'utf8');
const css = fs.readFileSync(path.join(ATLAS, 'dynamic-atlas-v8/styles.css'), 'utf8');
const version = fs.readFileSync(path.join(ATLAS, 'BUILD_VERSION'), 'utf8').trim();
const built = fs.readFileSync(path.join(ATLAS, 'dynamic-atlas-v' + version + '-standalone.html'), 'utf8');
let pass = 0, fail = 0;
const ok = (c, name) => { if (c) pass++; else { fail++; console.log('FAIL: ' + name); } };
const tick = () => new Promise(r => setTimeout(r, 0));
function boot(pre, js) {
  const dom = new JSDOM('<!DOCTYPE html><html><body>' + panel + '</body></html>', { runScripts: 'outside-only' });
  const w = dom.window, d = w.document;
  if (pre) pre(d);
  w.eval(js || script);
  return { w, d };
}
const folded = (d, id) => d.getElementById(id).classList.contains('collapsed');
(async () => {
  // 1-2: load state, nothing on but political
  let { w, d } = boot();
  ok(!folded(d, 'political-legend') && !folded(d, 'religion-legend'), '1: nothing folded at load with no overlay on');
  ok(d.querySelector('#political-legend .legend-head').getAttribute('aria-expanded') === 'true', '2: header is an expanded button');
  // 3: counts follow the rows the renderer draws (observer)
  const items = d.getElementById('legend-items');
  for (let i = 0; i < 51; i++) { const e = d.createElement('div'); e.className = 'legend-item'; items.appendChild(e); }
  await tick();
  ok(d.querySelector('#political-legend .legend-count').textContent === '51', '3: count reads 51 drawn rows');
  items.innerHTML = ''; await tick();
  ok(d.querySelector('#political-legend .legend-count').textContent === '', '4: count empties when the legend is rebuilt empty');
  // 5-6: the automatic rule
  const rel = d.getElementById('layer-religion');
  rel.checked = true; rel.dispatchEvent(new w.Event('change'));
  ok(folded(d, 'political-legend') && !folded(d, 'religion-legend'), '5: an overlay on folds political, not the overlay');
  rel.checked = false; rel.dispatchEvent(new w.Event('change'));
  ok(!folded(d, 'political-legend'), '6: overlays off unfolds political');
  // 7-8: a hand toggle wins over the rule
  rel.checked = true; rel.dispatchEvent(new w.Event('change'));
  d.querySelector('#political-legend .legend-head').dispatchEvent(new w.MouseEvent('click', { bubbles: true }));
  ok(!folded(d, 'political-legend'), '7: click unfolds political by hand while an overlay is on');
  rel.checked = false; rel.dispatchEvent(new w.Event('change')); rel.checked = true; rel.dispatchEvent(new w.Event('change'));
  ok(!folded(d, 'political-legend'), '8: the rule no longer touches a section toggled by hand');
  // 9: keyboard on an overlay header
  const rh = d.querySelector('#religion-legend .legend-head');
  rh.dispatchEvent(new w.KeyboardEvent('keydown', { key: 'Enter', bubbles: true }));
  ok(folded(d, 'religion-legend') && rh.getAttribute('aria-expanded') === 'false', '9: Enter folds a section and says so');
  // 10: hash moment turned an overlay on before the script ran
  ({ w, d } = boot(dd => { dd.getElementById('layer-trade').checked = true; }));
  ok(folded(d, 'political-legend'), '10: overlays already on at load fold political');
  // 11: cripple — without the load-time sync, case 10 must fail
  const crippled = script.replace(/\n  syncPolitical\(\);   \/\/ the hash moment.*\n/, '\n');
  ok(crippled !== script, '11a: cripple changed the script');
  ({ w, d } = boot(dd => { dd.getElementById('layer-trade').checked = true; }, crippled));
  ok(!folded(d, 'political-legend'), '11: crippled script leaves political open at load (the test can fail)');
  // 12-14: the CSS carries the fold and the sticky header; the build carries script, markup and css
  ok(/\.panel-legends \.collapsed > div \{ display: none; \}/.test(css), '12: css hides a folded section body');
  ok(/\.legend-head \{\s*position: sticky;/.test(css), '13: css makes the header sticky');
  const iMoment = at(built, 'function noteLegend('), iSections = at(built, 'LEGEND SECTIONS');
  ok(iMoment > 0 && iSections > iMoment && built.includes('class="legend-head"') && built.includes('.panel-legends .collapsed > div'), '14: the BUILD_VERSION build carries markup, css and the script after moment.js');
  console.log('legend sections tests: ' + pass + ' passed, ' + fail + ' failed');
  process.exit(fail ? 1 : 0);
})();
