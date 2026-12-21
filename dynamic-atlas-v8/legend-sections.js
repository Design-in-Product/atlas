// ============================================================
// LEGEND SECTIONS — collapsible, sticky headers (9.6.5)
// xian, 2026-12-20 (via Janus): with several overlays on, the legend "will
// jump back-and-forth between showing, for instance, religions and trade
// routes". Measured 12-20 (docs/design/legend-9.6.5-2026-12-20.md): the four
// legends already stack, and the political legend runs 18 to 93 rows across
// the keyframes, so the overlay legends below it slide up and down the panel
// as the year moves. Shape chosen by Tessera on xian's "Tessera picks"
// (12-21): each legend is a section whose header is sticky and folds it on
// click; the political section folds by itself whenever an overlay is on and
// unfolds when none is, unless the reader has toggled it by hand. Entry counts
// in each header come from the rows the renderers draw, read by a
// MutationObserver, so the renderers (renderer.js, morphing.js, moment.js)
// are untouched. Loads last; reads the layer checkboxes, not the globals.
// ============================================================
(function () {
  var SECTIONS = [
    { id: 'political-legend', items: 'legend-items',          layer: 'layer-political' },
    { id: 'religion-legend',  items: 'religion-legend-items', layer: 'layer-religion' },
    { id: 'language-legend',  items: 'language-legend-items', layer: 'layer-language' },
    { id: 'trade-legend',     items: 'trade-legend-items',    layer: 'layer-trade' }
  ];
  var byHand = {};   // section id -> true once the reader toggled it; the automatic rule then leaves it alone

  function section(s) { return document.getElementById(s.id); }
  function head(s) { var el = section(s); return el ? el.querySelector('.legend-head') : null; }
  function isFolded(s) { var el = section(s); return !!(el && el.classList.contains('collapsed')); }
  function fold(s, on) {
    var el = section(s); if (!el) return;
    if (on) el.classList.add('collapsed'); else el.classList.remove('collapsed');
    var h = head(s); if (h) h.setAttribute('aria-expanded', on ? 'false' : 'true');
  }
  function count(s) {
    var items = document.getElementById(s.items);
    var n = items ? items.querySelectorAll('.legend-item').length : 0;
    var el = section(s); var span = el ? el.querySelector('.legend-count') : null;
    if (span) span.textContent = n ? String(n) : '';
  }
  function anyOverlayOn() {
    return SECTIONS.slice(1).some(function (s) { var cb = document.getElementById(s.layer); return !!(cb && cb.checked); });
  }
  // The automatic rule, for the political section only.
  function syncPolitical() { if (!byHand['political-legend']) fold(SECTIONS[0], anyOverlayOn()); }

  SECTIONS.forEach(function (s) {
    var el = section(s); if (!el) return;
    var h = head(s); var items = document.getElementById(s.items);
    if (h) {
      h.setAttribute('role', 'button'); h.setAttribute('tabindex', '0'); h.setAttribute('aria-expanded', 'true');
      var toggle = function () { byHand[s.id] = true; fold(s, !isFolded(s)); };
      h.addEventListener('click', toggle);
      h.addEventListener('keydown', function (e) { if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); toggle(); } });
    }
    if (items && window.MutationObserver) new MutationObserver(function () { count(s); }).observe(items, { childList: true });
    count(s);
    if (s.id !== 'political-legend') { var cb = document.getElementById(s.layer); if (cb) cb.addEventListener('change', syncPolitical); }
  });
  syncPolitical();   // the hash moment may have turned overlays on before this ran
  window.legendSections = { sync: syncPolitical, recount: function () { SECTIONS.forEach(count); }, folded: function (id) { return isFolded({ id: id }); } };
})();
