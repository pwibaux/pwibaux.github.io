// GeoDep home-page map: static choropleth with tooltips, no library.
// Data and pre-projected paths come from assets/geodep_map_data.js
// (built by data/build_geodep_map.R).
(function () {
  const COLOURS   = ["#DCEBEE", "#AED1D7", "#83B7C0", "#5B9CA8", "#3C8090", "#266476", "#16465A"];
  const COL_ZERO  = "#C9C5BD";
  const COL_NA    = "#EEECE8";
  const COL_OCEAN = "#F7F8F8";
  const COL_GLOBE = "#D9D7D2";
  const SVG_NS    = "http://www.w3.org/2000/svg";

  const fmt = (v) => String(+v.toFixed(1));
  const num = (v) => v.toLocaleString("en-US");

  function colourOf(share, breaks, ramp) {
    if (share === null || share === undefined) return COL_NA;
    if (share === 0) return COL_ZERO;
    for (let i = 1; i < breaks.length; i++) if (share <= breaks[i]) return ramp[i - 1];
    return ramp[ramp.length - 1];
  }

  function build(el, data) {
    const n    = data.breaks.length - 1;
    const ramp = n === COLOURS.length ? COLOURS
               : Array.from({ length: n }, (_, i) => COLOURS[Math.round(i * (COLOURS.length - 1) / Math.max(1, n - 1))]);

    el.innerHTML = "";
    const title = document.createElement("div");
    title.className = "map-title";
    title.textContent = `${data.indicator}, ${data.year}`;
    el.appendChild(title);

    const svg = document.createElementNS(SVG_NS, "svg");
    const vb = data.viewbox;
    svg.setAttribute("viewBox", vb.join(" "));
    svg.setAttribute("role", "img");
    svg.setAttribute("aria-label", `World map: ${data.indicator.toLowerCase()} by importing country, ${data.year}`);
    const globe = document.createElementNS(SVG_NS, "path");
    globe.setAttribute("d", data.globe);
    globe.setAttribute("fill", COL_OCEAN);
    globe.setAttribute("stroke", COL_GLOBE);
    globe.setAttribute("vector-effect", "non-scaling-stroke");
    svg.appendChild(globe);

    const tip = document.createElement("div");
    tip.className = "geodep-tip";
    tip.hidden = true;

    const byGroup = {};
    data.countries.forEach((c) => {
      const p = document.createElementNS(SVG_NS, "path");
      p.setAttribute("d", c.d);
      p.setAttribute("class", "country");
      p.setAttribute("fill", colourOf(c.share, data.breaks, ramp));
      p.setAttribute("tabindex", "0");
      p.setAttribute("aria-label", c.share == null ? `${c.name}: no data`
        : `${c.name}: ${fmt(c.share)}% of imported products dependent`);
      p.__c = c;
      (byGroup[c.group] = byGroup[c.group] || []).push(p);
      svg.appendChild(p);
    });

    const tipHtml = (c) => c.share == null
      ? `<b>${c.name}</b><br>No data`
      : `<b>${c.name}</b><br>Dependent products: <b>${num(c.n_dep)}</b>` +
        `<br>Imported products: ${num(c.n_prod)}` +
        `<br>Share dependent: <b>${fmt(c.share)}%</b> (${data.year})`;

    let current = null;
    function show(p, x, y) {
      const c = p.__c;
      if (current !== c.group) {
        hide();
        current = c.group;
        // Hovering an EU member outlines the whole EU; raise the shapes so the outline is on top
        byGroup[c.group].forEach((q) => { q.classList.add("hl"); svg.appendChild(q); });
      }
      tip.innerHTML = tipHtml(c);
      tip.hidden = false;
      const box = el.getBoundingClientRect();
      const w = tip.offsetWidth, h = tip.offsetHeight;
      let left = x - box.left + 14, top = y - box.top + 14;
      if (left + w > box.width) left = x - box.left - w - 14;
      if (left < 0) left = 0;
      if (top + h > box.height) top = y - box.top - h - 14;
      tip.style.left = left + "px";
      tip.style.top  = top + "px";
    }
    function hide() {
      if (current) byGroup[current].forEach((q) => q.classList.remove("hl"));
      current = null;
      tip.hidden = true;
    }
    svg.addEventListener("pointermove", (e) => {
      if (e.target.__c) show(e.target, e.clientX, e.clientY); else hide();
    });
    svg.addEventListener("pointerleave", hide);
    svg.addEventListener("focusin", (e) => {
      if (!e.target.__c) return;
      const r = e.target.getBoundingClientRect();
      show(e.target, r.left + r.width / 2, r.top + r.height / 2);
    });
    svg.addEventListener("focusout", hide);

    el.appendChild(svg);
    el.appendChild(tip);

    // Legend: classes, then "not dependent" and "no data"
    const legend = document.createElement("div");
    legend.className = "legend";
    legend.setAttribute("aria-label", "Legend, share of products dependent (%)");
    const classes = ramp.map((col, i) =>
      `<span class="key"><i style="background:${col}"></i>${fmt(data.breaks[i])}–${fmt(data.breaks[i + 1])}</span>`).join("");
    legend.innerHTML = classes +
      `<span class="key"><i style="background:${COL_ZERO}"></i>0 (no dependency)</span>` +
      `<span class="key"><i style="background:${COL_NA}"></i>No data</span>`;
    el.appendChild(legend);

    const src = document.createElement("div");
    src.className = "source";
    src.innerHTML = `EU members show the EU as a whole. Source: ${data.source}`;
    el.appendChild(src);
  }

  function init() {
    const el = document.getElementById("geodep-map");
    if (!el) return;
    // Data comes from assets/geodep_map_data.js (window.GEODEP_MAP_DATA), loaded before this file
    Promise.resolve(window.GEODEP_MAP_DATA)
      .then((data) => { if (!data) throw new Error("no data"); build(el, data); })
      .catch(() => { el.innerHTML = `<p class="source">The map could not be loaded. <a href="https://ofce.shinyapps.io/geodep/">Open the GeoDep Explorer</a>.</p>`; });
  }
  if (document.readyState === "loading") document.addEventListener("DOMContentLoaded", init);
  else init();
})();
