(function () {
  "use strict";
  var D = window.PULSE_DOCS, $ = function (s, r) { return (r || document).querySelector(s); }, $$ = function (s, r) { return Array.prototype.slice.call((r || document).querySelectorAll(s)); };
  var esc = MiniMD.esc, GROUPS = ["Start", "Core", "Elements", "Guides", "Project"];
  var main = $("#main"), side = $("#side"), toc = $("#toc");
  var order = [];
  GROUPS.forEach(function (g) {
    Object.keys(D.pages).map(function (k) { return D.pages[k]; }).filter(function (p) { return p.group === g; })
      .sort(function (a, b) { return a.order - b.order; }).forEach(function (p) { order.push(p); });
  });
  $("#ver").textContent = "v" + D.version;

  /* ---------- helpers ---------- */
  function copyText(text, btn) {
    function done() { if (!btn) return; var o = btn.textContent; btn.textContent = "Copied"; setTimeout(function () { btn.textContent = o; }, 1400); }
    if (navigator.clipboard && window.isSecureContext) { navigator.clipboard.writeText(text).then(done, fallback); } else fallback();
    function fallback() { var t = document.createElement("textarea"); t.value = text; t.style.position = "fixed"; t.style.opacity = "0"; document.body.appendChild(t); t.select(); try { document.execCommand("copy"); } catch (e) {} t.remove(); done(); }
  }
  function hex2rgb(h) { h = h.replace("#", ""); return [parseInt(h.slice(0, 2), 16), parseInt(h.slice(2, 4), 16), parseInt(h.slice(4, 6), 16)]; }
  function rgb2hex(c) { return "#" + c.map(function (v) { return Math.max(0, Math.min(255, Math.round(v))).toString(16).padStart(2, "0"); }).join(""); }
  function lerp(a, b, t) { return a.map(function (v, i) { return v + (b[i] - v) * t; }); }
  function derive(t) {
    var W = hex2rgb(t.Window), C = hex2rgb(t.Card), dark = (0.299 * W[0] + 0.587 * W[1] + 0.114 * W[2]) / 255 < 0.5, K = [0, 0, 0], H = [255, 255, 255], r = {};
    if (dark) { r.Content = lerp(W, K, .4); r.Control = lerp(C, H, .07); r.Stroke = lerp(C, H, .13); r.Off = lerp(C, H, .05); r.On = lerp(C, H, .2); }
    else { r.Content = lerp(W, H, .6); r.Control = lerp(C, K, .06); r.Stroke = lerp(C, K, .14); r.Off = lerp(C, K, .1); r.On = lerp(C, K, .28); }
    Object.keys(r).forEach(function (k) { r[k] = rgb2hex(r[k]); }); r.dark = dark; return r;
  }
  var PRESETS = { Obsidian: { Window: "#0c0c0c", Card: "#121212", Text: "#f2f2f2", Dim: "#8a8a8a", Accent: "#ffffff" }, Graphite: { Window: "#1f1f1f", Card: "#262626", Text: "#f0f0f0", Dim: "#9b9b9b", Accent: "#ffffff" }, Magenta: { Window: "#1c1c1c", Card: "#232323", Text: "#f0f0f0", Dim: "#9b9b9b", Accent: "#c026d3" }, Paper: { Window: "#efefef", Card: "#ffffff", Text: "#111111", Dim: "#707070", Accent: "#111111" } };
  function pvStyle(t) { var d = derive(t); return { style: "--w:" + t.Window + ";--c:" + t.Card + ";--t:" + t.Text + ";--d:" + t.Dim + ";--a:" + t.Accent + ";--content:" + d.Content + ";--control:" + d.Control + ";--stroke:" + d.Stroke + ";--off:" + d.Off + ";--on:" + d.On, light: !d.dark }; }
  function ic(n) { return '<img class="ricon" src="icons/png/' + n + '.png" alt="" width="16" height="16">'; }
  function row(kind) {
    var R = function (l, r) { return '<div class="row1"><span class="lbl">' + l + "</span>" + (r || "") + "</div>"; };
    switch (kind) {
      case "toggle": return R("Auto save", '<span class="track on"><i></i></span>') + R("Notifications", '<span class="track"><i></i></span>');
      case "slider": return '<div class="row1" style="display:block;padding:10px 14px"><div style="display:flex;justify-content:space-between"><span class="lbl">Speed</span><b class="dim">16 sps</b></div><div class="sl"><b></b></div></div>';
      case "dropdown": return R("Mode", '<span class="box"><span>Normal</span><span class="dim">&#8964;</span></span>');
      case "multiselect": return R("Targets", '<span class="dim">1/3 &#8964;</span>') + R("Players", '<span class="track on"><i></i></span>') + R("NPCs", '<span class="track"><i></i></span>');
      case "buttons": return '<div class="row1" style="padding:0"><div class="btnr"><span class="pb">' + ic("bell") + 'Notify</span><span class="pb">' + ic("triangle-alert") + 'Warn</span></div></div><div class="row1" style="padding:0"><div class="btnr"><span class="pb danger">' + ic("trash") + 'Delete</span></div></div>';
      case "info": return R("Version", '<span class="dim">' + esc(D.version) + "</span>");
      case "paragraph": return '<div class="row1 dim" style="display:block;padding:12px 14px">Short help text. It wraps onto several lines when the row is narrow.</div>';
      case "textbox": return R("Name", '<span class="box dim" style="min-width:130px">type here</span>');
      case "keybind": return R("Action key", '<span class="box" style="min-width:90px;justify-content:center"><b class="dim">F</b></span>');
      case "colorpicker": return R("Accent", '<span class="swatch" style="background:#c026d3"></span>');
    }
    return "";
  }
  function preview(kind, theme) {
    var s = pvStyle(theme || PRESETS.Obsidian);
    return '<div class="pvwrap"><div class="pv' + (s.light ? " lightx" : "") + '" style="' + s.style + ';padding:12px"><div class="card">' + row(kind) + '</div></div><div class="pvlabel">Preview. Approximate; the real UI renders inside Roblox.</div></div>';
  }
  function windowReplica(t) {
    var s = pvStyle(t), tabs = ["home", "sliders", "palette"].map(function (n, i) { return '<span class="tb' + (i ? "" : " act") + '">' + ic(n) + "</span>"; }).join("");
    return '<div class="pv' + (s.light ? " lightx" : "") + '" style="' + s.style + '"><div class="win"><div class="sidebar">' + tabs + '</div><div class="body"><div class="hd">' + ic("sparkles") + 'Example Hub</div><div class="cols"><div><div class="sec">CONTROLS</div><div class="card">' + row("toggle") + row("slider") + row("dropdown") + '</div></div><div><div class="sec">ACTIONS</div><div class="card">' + row("info") + row("textbox") + row("buttons") + "</div></div></div></div></div></div>";
  }

  /* ---------- components ---------- */
  var COMP = {
    hero: function (el) {
      el.innerHTML = '<section class="hero"><h1>Build your Roblox UI with <span>PulseUI</span></h1><p class="sub">A modern, single-file UI library: tabs, controls, notifications, themes, configs and 142 icons.</p>' +
        '<div class="install"><code>' + esc(D.install) + '</code><button class="copy" type="button">Copy</button></div>' +
        '<div class="row"><a class="btn primary" href="#/quick-start">Quick start</a><a class="btn" href="' + D.repo + '" target="_blank" rel="noopener noreferrer">GitHub</a><a class="btn" href="#/icons">Browse icons</a></div>' +
        '<img class="art" src="assets/hero.jpg" width="1600" height="768" alt="PulseUI window with a sidebar, toggles, sliders and buttons"></section>';
      $(".copy", el).onclick = function () { copyText(D.install, this); };
    },
    preview: function (el, arg) { el.innerHTML = preview(arg); },
    options: function (el) {
      var h = "| Option | Type | Default | Description |\n| --- | --- | --- | --- |\n" + D.api.options.map(function (o) { return "| `" + o.name + "` | `" + o.type + "` | `" + o.default + "` | " + o.description + " |"; }).join("\n");
      el.innerHTML = MiniMD.render(h).html;
    },
    fields: function (el, arg) {
      var h = "| Field | Type | Description |\n| --- | --- | --- |\n" + D.api.fields.filter(function (f) { return f.owner === arg; }).map(function (f) { return "| `" + f.name + "` | `" + f.type + "` | " + f.description + " |"; }).join("\n");
      el.innerHTML = MiniMD.render(h).html;
    },
    api: function (el) {
      var md = "", groups = ["PulseUI", "Window", "Tab", "Section"], title = { PulseUI: "PulseUI (library)", Window: "Window (`Win`)", Tab: "Tab", Section: "Section (`Sec`) controls" };
      groups.forEach(function (g) {
        md += "## " + title[g] + "\n\n";
        D.api.functions.filter(function (f) { return f.owner === g; }).forEach(function (f) {
          var id = MiniMD.slugify(f.owner + "-" + f.name);
          md += '<h3 id="' + id + '"></h3>\n';
          el.dataset.x = "1";
          if (f.ref) { md += "### `" + f.signature + "`\n\nSee [" + f.name + "](#/elements/" + f.ref.replace("buttons", "buttons") + ").\n\n"; }
          else {
            md += "### `" + f.signature + "`\n\n" + f.description + "\n\n";
            if (f.params.length) md += "| Name | Type | Default | Description |\n| --- | --- | --- | --- |\n" + f.params.map(function (p) { return "| `" + p.name + "`" + (p.optional ? " {badge:optional}" : "") + " | `" + p.type + "` | " + (p.default !== "" ? "`" + p.default + "`" : "") + " | " + p.description + " |"; }).join("\n") + "\n\n";
            md += "**Returns:** " + f.returns + "\n\n";
          }
        });
        if (g === "PulseUI") md += "### Fields\n\n:::fields PulseUI\n:::\n\n";
        if (g === "Window") md += "### Window fields\n\n:::fields Window\n:::\n\n";
      });
      md = md.replace(/<h3 id="[^"]*"><\/h3>\n/g, "");
      el.innerHTML = MiniMD.render(md).html;
      D.api.functions.forEach(function (f) {
        var id = MiniMD.slugify(f.owner + "-" + f.name), h = $$("h3", el).filter(function (x) { return x.textContent.indexOf(f.signature) === 0; })[0];
        if (h) h.id = id;
      });
      mountComps(el);
    },
    gallery: function (el) {
      var icons = D.icons, mode = "white", size = 32, accent = "#c026d3", sel = null;
      el.innerHTML = '<div class="gal-tools"><input type="search" id="gq" placeholder="Filter 142 icons" aria-label="Filter icons"><span id="gc" class="dim" aria-live="polite"></span></div>' +
        '<div class="gal-tools"><span class="chips" role="group" aria-label="Recolor preview"><button class="chip" aria-pressed="true" data-m="white">White</button><button class="chip" aria-pressed="false" data-m="accent">Accent</button><button class="chip" aria-pressed="false" data-m="dark">Dark</button></span><label>Size <input type="range" id="gs" min="20" max="64" value="32" aria-label="Icon size"></label></div>' +
        '<div class="grid" id="grid">' + icons.map(function (i) { return '<button type="button" data-n="' + i.name + '" aria-pressed="false"><img src="icons/png/' + i.name + '.png" loading="lazy" width="64" height="64" alt=""><span>' + i.name + "</span></button>"; }).join("") + "</div>" +
        '<div class="detail" id="gd" hidden></div>';
      var grid = $("#grid", el), flood = $("#tintFlood");
      function count() { var n = $$("button", grid).filter(function (b) { return !b.hidden; }).length; $("#gc", el).textContent = n + " of " + icons.length + " icons"; }
      count();
      $("#gq", el).addEventListener("input", function () { var q = this.value.trim().toLowerCase(); $$("button", grid).forEach(function (b) { b.hidden = q && b.dataset.n.indexOf(q) < 0; }); count(); });
      $("#gs", el).addEventListener("input", function () { grid.style.setProperty("--isz", this.value + "px"); grid.style.setProperty("--cell", Math.max(92, +this.value + 44) + "px"); });
      function recolor() {
        grid.classList.toggle("bg-dark", mode === "dark");
        var f = mode === "white" ? "" : "url(#tint)"; flood.setAttribute("flood-color", mode === "accent" ? accent : "#14141c");
        $$("img", grid).forEach(function (im) { im.style.filter = f; });
      }
      $$(".chip", el).forEach(function (c) { c.onclick = function () { mode = c.dataset.m; $$(".chip", el).forEach(function (x) { x.setAttribute("aria-pressed", x === c); }); recolor(); }; });
      grid.addEventListener("click", function (e) {
        var b = e.target.closest("button"); if (!b) return; var n = b.dataset.n;
        $$("button", grid).forEach(function (x) { x.setAttribute("aria-pressed", x === b); });
        copyText(n); var d = $("#gd", el); d.hidden = false;
        var snip = 'Sec:Buttons({\n    { "Text", function() end, "' + n + '" },\n})', tab = 'Win:AddTab("Name", "' + n + '")';
        d.innerHTML = '<strong>' + n + '</strong> <span class="dim">(name copied)</span><div class="code" data-lang="lua"><pre><code class="lang-lua">' + esc(snip + "\n\n" + tab) + "</code></pre></div>";
        decorateCode(d);
      });
    },
    playground: function (el) {
      var T = JSON.parse(JSON.stringify(PRESETS.Magenta)), name = "Magenta", keys = ["Window", "Card", "Text", "Dim", "Accent"];
      el.innerHTML = '<div class="pg"><div class="ctl"><div class="chips" role="group" aria-label="Preset">' + Object.keys(PRESETS).map(function (p) { return '<button class="chip" data-p="' + p + '" aria-pressed="' + (p === name) + '">' + p + "</button>"; }).join("") + "</div>" +
        keys.map(function (k) { return '<label>' + k + '<input type="color" data-k="' + k + '" value="' + T[k] + '"></label>'; }).join("") + '</div><div><div id="pgv"></div><div class="pvlabel">Approximate preview. The real UI renders inside Roblox.</div></div></div><div id="pgc"></div>';
      function draw() {
        $("#pgv", el).innerHTML = windowReplica(T);
        var lua = '-- ' + name + ' preset, or your own colors\nlocal Win = PulseUI.CreateWindow({ Title = "My Script", Theme = "' + name.replace("Custom", "Obsidian") + '" })\n\n' +
          keys.map(function (k) { return 'Win:SetColor("' + k + '", Color3.fromHex("' + T[k] + '"))'; }).join("\n");
        var box = $("#pgc", el); box.innerHTML = '<div class="code" data-lang="lua"><pre><code class="lang-lua">' + esc(lua) + "</code></pre></div>"; decorateCode(box);
      }
      $$("[data-p]", el).forEach(function (b) { b.onclick = function () { name = b.dataset.p; T = JSON.parse(JSON.stringify(PRESETS[name])); $$("[data-k]", el).forEach(function (i) { i.value = T[i.dataset.k]; }); $$("[data-p]", el).forEach(function (x) { x.setAttribute("aria-pressed", x === b); }); draw(); }; });
      $$("[data-k]", el).forEach(function (i) { i.oninput = function () { T[i.dataset.k] = i.value; name = "Custom"; $$("[data-p]", el).forEach(function (x) { x.setAttribute("aria-pressed", "false"); }); draw(); }; });
      draw();
    }
  };
  function mountComps(root) { $$("[data-comp]", root).forEach(function (el) { if (el.dataset.done) return; el.dataset.done = "1"; var f = COMP[el.dataset.comp]; if (f) f(el, el.dataset.arg); }); }

  function decorateCode(root) {
    $$(".code", root).forEach(function (c) {
      if (c.dataset.dec) return; c.dataset.dec = "1";
      var code = $("code", c), raw = code.textContent;
      if (c.dataset.lang === "lua") code.innerHTML = LuaHL.highlight(raw);
      var bar = document.createElement("div"); bar.className = "cbar"; bar.innerHTML = "<span>" + esc(c.dataset.lang) + '</span><button type="button" class="copy" aria-label="Copy code">Copy</button>';
      c.insertBefore(bar, c.firstChild); $(".copy", bar).onclick = function () { copyText(raw, this); };
    });
  }
  function decorateTables(root) {
    $$("td code, th code", root).forEach(function (c) { if (/^#?[0-9a-f]{6}$/i.test(c.textContent)) { var s = document.createElement("span"); s.className = "sw"; s.style.background = "#" + c.textContent.replace("#", ""); c.parentNode.insertBefore(s, c); } });
  }

  /* ---------- navigation ---------- */
  function buildNav() {
    side.innerHTML = GROUPS.map(function (g) {
      return '<details open><summary>' + g + "</summary>" + order.filter(function (p) { return p.group === g; }).map(function (p) { return '<a href="#/' + (p.slug === "home" ? "" : p.slug) + '" data-s="' + p.slug + '">' + esc(p.title) + "</a>"; }).join("") + "</details>";
    }).join("");
  }
  function resolve() {
    var path = decodeURIComponent(location.hash.replace(/^#\/?/, "")).replace(/\/+$/, "");
    if (!path) return { page: D.pages.home, anchor: "" };
    if (D.pages[path]) return { page: D.pages[path], anchor: "" };
    var i = path.lastIndexOf("/");
    if (i > 0 && D.pages[path.slice(0, i)]) return { page: D.pages[path.slice(0, i)], anchor: path.slice(i + 1) };
    return null;
  }
  var spy;
  function show() {
    var r = resolve(); document.body.classList.remove("drawer"); $("#menu").setAttribute("aria-expanded", "false");
    if (!r) {
      main.innerHTML = '<div class="doc"><h1>Page not found</h1><p>There is no page at <code>' + esc(location.hash) + '</code>.</p><p><a class="btn primary" href="#/">Back to Home</a></p></div>'; toc.innerHTML = ""; document.title = "Not found - PulseUI documentation"; return;
    }
    var p = r.page, idx = order.indexOf(p), prev = order[idx - 1], next = order[idx + 1];
    var html = MiniMD.render(p.md).html;
    var isHome = p.slug === "home";
    main.innerHTML = '<article class="doc">' + (isHome ? "" : "<h1>" + esc(p.title) + "</h1>") + html +
      '<nav class="pagenav" aria-label="Previous and next">' + (prev ? '<a href="#/' + (prev.slug === "home" ? "" : prev.slug) + '"><small>Previous</small>' + esc(prev.title) + "</a>" : "<span></span>") + (next ? '<a class="nx" href="#/' + next.slug + '"><small>Next</small>' + esc(next.title) + "</a>" : "") + "</nav>" +
      '<p class="edit"><a href="' + D.repo + "/edit/main/" + p.edit + '" target="_blank" rel="noopener noreferrer">Edit this page on GitHub</a></p>' +
      '<footer class="foot"><span>PulseUI v' + D.version + " documentation</span><span><a href=\"" + D.repo + '" target="_blank" rel="noopener noreferrer">GitHub</a> &middot; <a href="#/license">License</a></span></footer></article>';
    document.title = (isHome ? "PulseUI documentation" : p.title + " - PulseUI documentation");
    var md = $('meta[name="description"]'); if (md) md.content = p.description;
    $$("a", side).forEach(function (a) { if (a.dataset.s === p.slug) a.setAttribute("aria-current", "page"); else a.removeAttribute("aria-current"); });
    mountComps(main); decorateCode(main); decorateTables(main);
    $$("h2[id],h3[id]", main).forEach(function (h) { var a = document.createElement("a"); a.className = "anchor"; a.href = "#/" + p.slug + "/" + h.id; a.setAttribute("aria-label", "Link to this section"); a.textContent = "#"; a.onclick = function (e) { e.preventDefault(); history.replaceState(null, "", a.getAttribute("href")); copyText(location.href); }; h.appendChild(a); });
    $$(".tabs", main).forEach(function (t) { var bs = $$("[role=tab]", t), ps = $$("[role=tabpanel]", t); bs.forEach(function (b, i) { b.onclick = function () { bs.forEach(function (x, j) { x.setAttribute("aria-selected", i === j); ps[j].hidden = i !== j; }); }; }); });
    $$(".tbl", main).forEach(function (t) { if (t.scrollWidth > t.clientWidth) t.tabIndex = 0; });
    buildToc(p);
    if (r.anchor && document.getElementById(r.anchor)) document.getElementById(r.anchor).scrollIntoView(); else window.scrollTo(0, 0);
    main.focus({ preventScroll: true });
  }
  function headText(h) { var c = h.cloneNode(true); var a = c.querySelector(".anchor"); if (a) a.remove(); return c.textContent; }
  function buildToc(p) {
    var hs = $$("h2[data-hid],h3[data-hid]", main);
    toc.innerHTML = hs.length > 1 ? "<h2>On this page</h2>" + hs.map(function (h) { return '<a class="' + (h.tagName === "H3" ? "l3" : "") + '" href="#/' + p.slug + "/" + h.id + '" data-h="' + h.id + '">' + esc(headText(h)) + "</a>"; }).join("") : "";
    if (spy) spy.disconnect();
    if ("IntersectionObserver" in window) {
      spy = new IntersectionObserver(function (es) { es.forEach(function (e) { if (e.isIntersecting) { $$("a", toc).forEach(function (a) { a.classList.toggle("on", a.dataset.h === e.target.id); }); } }); }, { rootMargin: "-70px 0px -70% 0px" });
      hs.forEach(function (h) { spy.observe(h); });
    }
  }

  /* ---------- search ---------- */
  var dlg = $("#search"), q = $("#q"), list = $("#results"), hits = [], cur = 0;
  function score(e, toks) {
    var t = e.t.toLowerCase(), hay = (e.t + " " + e.g + " " + e.d).toLowerCase(), s = 0;
    for (var i = 0; i < toks.length; i++) { if (hay.indexOf(toks[i]) < 0) return 0; s += t.indexOf(toks[i]) === 0 ? 6 : t.indexOf(toks[i]) > 0 ? 4 : 1; }
    return s + (e.k === "page" ? 3 : e.k === "function" ? 2 : 0);
  }
  function doSearch() {
    var toks = q.value.toLowerCase().split(/\s+/).filter(Boolean);
    hits = toks.length ? D.search.map(function (e) { return { e: e, s: score(e, toks) }; }).filter(function (x) { return x.s; }).sort(function (a, b) { return b.s - a.s; }).slice(0, 14).map(function (x) { return x.e; }) : D.search.filter(function (e) { return e.k === "page"; }).slice(0, 10);
    cur = 0; list.innerHTML = hits.length ? hits.map(function (e, i) { return '<li><a href="' + e.u + '" role="option" aria-selected="' + (i === 0) + '">' + esc(e.t) + "<small>" + esc(e.g + (e.d ? " - " + e.d : "")) + "</small></a></li>"; }).join("") : '<li><a role="option" aria-selected="false">No results</a></li>';
  }
  function mark() { $$("a", list).forEach(function (a, i) { a.setAttribute("aria-selected", i === cur); if (i === cur) a.scrollIntoView({ block: "nearest" }); }); }
  function openSearch() { if (!dlg.open) dlg.showModal(); q.value = ""; doSearch(); q.focus(); }
  q.addEventListener("input", doSearch);
  q.addEventListener("keydown", function (e) {
    if (e.key === "ArrowDown") { e.preventDefault(); cur = Math.min(cur + 1, hits.length - 1); mark(); }
    else if (e.key === "ArrowUp") { e.preventDefault(); cur = Math.max(cur - 1, 0); mark(); }
    else if (e.key === "Enter" && hits[cur]) { e.preventDefault(); dlg.close(); location.hash = hits[cur].u; }
  });
  list.addEventListener("click", function () { dlg.close(); });
  dlg.addEventListener("click", function (e) { if (e.target === dlg) dlg.close(); });
  $("#sbtn").onclick = openSearch;
  document.addEventListener("keydown", function (e) {
    var tag = (e.target.tagName || "").toLowerCase(), typing = tag === "input" || tag === "textarea" || e.target.isContentEditable;
    if ((e.ctrlKey || e.metaKey) && e.key.toLowerCase() === "k") { e.preventDefault(); openSearch(); }
    else if (e.key === "/" && !typing) { e.preventDefault(); openSearch(); }
  });

  /* ---------- chrome ---------- */
  $("#theme").onclick = function () { var t = document.documentElement.dataset.theme === "dark" ? "light" : "dark"; document.documentElement.dataset.theme = t; try { localStorage.setItem("pulse-docs-theme", t); } catch (e) {} };
  $("#menu").onclick = function () { var o = document.body.classList.toggle("drawer"); this.setAttribute("aria-expanded", o); };
  $("#scrim").onclick = function () { document.body.classList.remove("drawer"); };
  buildNav(); window.addEventListener("hashchange", show); show();
})();
