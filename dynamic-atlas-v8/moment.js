// ============================================================
// MOMENT — the linkable moment (B2) and the data-ends marker (B1)
// Loaded last by the build; it only wraps what the files above define.
// ============================================================
// B2 (xian, 2026-12-10: "yes to linkable moments"): the year and the enabled
// layers live in the URL hash, written as the slider moves and read on load,
// so one URL opens one moment. The shape is shared with the globe's Explore
// page (#t=900Ma&layer=...): here #t=1071CE or #t=500BCE, and
// &layers=political,religion. history.replaceState, debounced, so the address
// bar follows the slider without flooding the back button or Safari's limit
// of 100 history writes per 30 s.
// B1 (scout decision 4, staged both ways for the conversation): past the last
// keyframe of an enabled overlay, that overlay's legend says so. &ends=fade
// (the default since 9.6.6, xian's "ship it" in chat 2026-12-21: honest data
// first, a 1453 map under 1600 borders reads as current) fades the overlay out
// across the three political keyframes after 1453 (1492, 1520, 1555), so it is
// gone by 1555 CE and returns when the slider comes back; &ends=hold keeps
// the last map under the note. The hash carries the mode only when it is not
// the default, so old links without &ends= follow the default of the day.

var LAYER_IDS = { political: 'layer-political', religion: 'layer-religion',
                  language: 'layer-language', trade: 'layer-trade', modern: 'layer-modern' };
var ENDS_DEFAULT = 'fade';
var ENDS_MODE = ENDS_DEFAULT;
var FADE_SPAN_YEARS = 102;   // 1453 to 1555

function formatHashYear(year) {
  year = Math.round(year);
  return year < 0 ? Math.abs(year) + 'BCE' : year + 'CE';
}
function parseHashYear(s) {
  var m = /^(\d+)\s*(CE|BCE)$/i.exec((s || '').trim());
  if (!m) return null;
  var v = parseInt(m[1], 10);
  return m[2].toUpperCase() === 'BCE' ? -v : v;
}
function enabledLayerNames() {
  return Object.keys(LAYER_IDS).filter(function (n) {
    var el = document.getElementById(LAYER_IDS[n]);
    return el && el.checked;
  });
}
function readHash() {
  var p = new URLSearchParams(location.hash.replace(/^#/, ''));
  var out = { year: parseHashYear(p.get('t')), layers: null, ends: null };
  if (p.get('layers') !== null) {
    out.layers = p.get('layers').split(',').map(function (s) { return s.trim(); })
                  .filter(function (s) { return !!LAYER_IDS[s]; });
  }
  if (p.get('ends') === 'fade' || p.get('ends') === 'hold') out.ends = p.get('ends');
  return out;
}
function currentHash() {
  var h = '#t=' + formatHashYear(currentYear) + '&layers=' + enabledLayerNames().join(',');
  if (ENDS_MODE !== ENDS_DEFAULT) h += '&ends=' + ENDS_MODE;
  return h;
}
var hashTimer = null;
function scheduleHashWrite() {
  if (hashTimer) clearTimeout(hashTimer);
  hashTimer = setTimeout(function () {
    hashTimer = null;
    var h = currentHash();
    if (location.hash === h) return;
    try { history.replaceState(null, '', h); } catch (e) { /* history quota: the next write catches up */ }
  }, 400);
}

// Apply a parsed hash: layers first (through the checkboxes, so the existing
// handlers run), then the year, the way the slider's own handler does it.
function applyMoment(h, animate) {
  if (h.ends) ENDS_MODE = h.ends;
  if (h.layers) {
    Object.keys(LAYER_IDS).forEach(function (n) {
      var el = document.getElementById(LAYER_IDS[n]);
      var want = h.layers.indexOf(n) >= 0;
      if (el && el.checked !== want) { el.checked = want; el.dispatchEvent(new Event('change')); }
    });
  }
  if (h.year !== null) {
    var y = Math.max(minYear, Math.min(maxYear, h.year));
    currentYear = y;
    slider.value = y;
    updateDateDisplay(y);
    var idx = getKeyframeForYear(y);
    if (idx !== currentKeyframeIndex) {
      if (animate) { transitionToKeyframe(idx, 400); }
      else { currentKeyframeIndex = idx; renderKeyframe(idx, targetOpacity); }
    }
  }
  updateReligionForYear(currentYear);
  updateTradeRoutesForYear(currentYear);
  updateLanguageForYear(currentYear);
}

// ---- B1: the data-ends note and the optional fade ------------------------
var OVERLAYS = {
  religion: { frames: RELIGION_KEYFRAMES, legend: 'religion-legend-items', kind: 'polygon',
              visible: function () { return religionVisible; }, layers: function () { return religionLayers; },
              labels: function () { return religionLabels; }, opacity: function () { return religionOpacity; },
              render: function (i, o) { renderReligionKeyframe(i, o); }, clear: function () { clearReligionLayers(); },
              index: function () { return currentReligionIndex; } },
  language: { frames: LANGUAGE_KEYFRAMES, legend: 'language-legend-items', kind: 'polygon',
              visible: function () { return languageVisible; }, layers: function () { return languageLayers; },
              labels: function () { return languageLabels; }, opacity: function () { return languageOpacity; },
              render: function (i, o) { renderLanguageKeyframe(i, o); }, clear: function () { clearLanguageLayers(); },
              index: function () { return currentLanguageIndex; } },
  trade:    { frames: TRADE_ROUTE_KEYFRAMES, legend: 'trade-legend-items', kind: 'line',
              visible: function () { return tradeRoutesVisible; }, layers: function () { return tradeRouteLayers; },
              labels: function () { return tradeRouteLabels; }, opacity: function () { return tradeRouteOpacity; },
              render: function (i, o) { renderTradeRouteKeyframe(i, o); }, clear: function () { clearTradeRouteLayers(); },
              index: function () { return currentTradeRouteIndex; } }
};

function endsFactor(year, endYear) {
  if (year <= endYear || ENDS_MODE !== 'fade') return 1;
  var f = 1 - (year - endYear) / FADE_SPAN_YEARS;
  return Math.max(0, Math.round(f * 20) / 20);      // 0.05 steps, so a step is one restyle
}

function noteLegend(o, year, endYear) {
  var el = document.getElementById(o.legend);
  if (!el) return;
  var note = el.querySelector('.legend-note');
  if (year <= endYear || !o.visible()) { if (note) note.remove(); return; }
  if (!note) { note = document.createElement('div'); note.className = 'legend-note'; el.insertBefore(note, el.firstChild); }
  note.textContent = 'Data ends ' + formatYear(endYear) + '. ' +
    (ENDS_MODE === 'fade' ? 'Fading out, gone by ' + formatYear(endYear + FADE_SPAN_YEARS) + '.'
                          : 'Holding the ' + formatYear(endYear) + ' map.');
}

function applyFactor(o, f) {
  if (o.kind === 'polygon') {
    var fill = o.opacity() * f;
    o.layers().forEach(function (l) { l.setStyle({ fillOpacity: fill, opacity: f }); });
    o.labels().forEach(function (l) { if (l.setOpacity) l.setOpacity(f); });
  } else {
    o.render(o.index(), o.opacity() * f);       // polylines carry per-feature opacity: re-render scaled
  }
}

function wrapOverlayUpdate(name, fnName) {
  var orig = window[fnName];
  var o = OVERLAYS[name];
  o.lastF = 1; o.lastLayers = null;
  window[fnName] = function (year) {
    var endYear = o.frames[o.frames.length - 1].year;
    var f = endsFactor(year, endYear);
    if (f === 0) {                               // faded out: nothing on the map, the note stays
      if (o.visible() && o.layers().length) o.clear();
      o.lastF = 0; o.lastLayers = o.layers();
      noteLegend(o, year, endYear);
      return;
    }
    orig(year);                                  // re-renders when the keyframe changes or nothing is drawn
    if (o.visible() && (f < 1 || o.lastF < 1) && (f !== o.lastF || o.layers() !== o.lastLayers)) applyFactor(o, f);
    o.lastF = f; o.lastLayers = o.layers();
    noteLegend(o, year, endYear);
  };
}
wrapOverlayUpdate('religion', 'updateReligionForYear');
wrapOverlayUpdate('language', 'updateLanguageForYear');
wrapOverlayUpdate('trade', 'updateTradeRoutesForYear');

// ---- wiring ---------------------------------------------------------------
var _updateDateDisplay = updateDateDisplay;
updateDateDisplay = function (year) { _updateDateDisplay(year); scheduleHashWrite(); };

Object.keys(LAYER_IDS).forEach(function (n) {
  var el = document.getElementById(LAYER_IDS[n]);
  if (!el) return;
  el.addEventListener('change', function () {
    if (OVERLAYS[n]) window[{ religion: 'updateReligionForYear', language: 'updateLanguageForYear', trade: 'updateTradeRoutesForYear' }[n]](currentYear);
    scheduleHashWrite();
  });
});

applyMoment(readHash(), false);
addEventListener('hashchange', function () {
  if (location.hash === currentHash()) return;
  applyMoment(readHash(), true);
});
