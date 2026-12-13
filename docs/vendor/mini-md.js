/* mini-md: a tiny Markdown renderer for this site (no dependencies). Exposes window.MiniMD.render(md) -> {html}. */
(function () {
  var esc = function (s) { return s.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;"); };
  var slugify = function (t) { return t.toLowerCase().replace(/[^a-z0-9]+/g, "-").replace(/^-+|-+$/g, ""); };

  function inline(s) {
    var codes = [];
    s = s.replace(/`([^`]+)`/g, function (_, c) { codes.push(c); return "\u0000" + (codes.length - 1) + "\u0000"; });
    s = esc(s);
    s = s.replace(/\{badge:(\w+)\}/g, '<span class="badge badge-$1">$1</span>');
    s = s.replace(/\[([^\]]+)\]\(([^)\s]+)\)/g, function (_, t, u) {
      var ext = /^https?:/.test(u);
      return '<a href="' + u + '"' + (ext ? ' target="_blank" rel="noopener noreferrer"' : "") + ">" + t + "</a>";
    });
    s = s.replace(/\*\*([^*]+)\*\*/g, "<strong>$1</strong>");
    s = s.replace(/(^|[\s(])\*([^*\s][^*]*)\*/g, "$1<em>$2</em>");
    return s.replace(/\u0000(\d+)\u0000/g, function (_, i) { return "<code>" + esc(codes[+i]) + "</code>"; });
  }

  function splitRow(line) {
    var cells = [], cur = "", tick = false;
    line = line.trim().replace(/^\|/, "").replace(/\|$/, "");
    for (var i = 0; i < line.length; i++) {
      var ch = line[i];
      if (ch === "`") tick = !tick;
      if (ch === "\\" && line[i + 1] === "|") { cur += "|"; i++; continue; }
      if (ch === "|" && !tick) { cells.push(cur.trim()); cur = ""; continue; }
      cur += ch;
    }
    cells.push(cur.trim());
    return cells;
  }

  function render(md) {
    var lines = md.replace(/\r/g, "").split("\n"), out = [], i = 0, ids = {};
    function block(ls) { return render(ls.join("\n")).html; }
    while (i < lines.length) {
      var l = lines[i];
      if (/^\s*$/.test(l)) { i++; continue; }
      var m;
      if ((m = l.match(/^```(\w*)/))) {
        var code = []; i++;
        while (i < lines.length && !/^```/.test(lines[i])) code.push(lines[i++]);
        i++;
        out.push('<div class="code" data-lang="' + (m[1] || "text") + '"><pre><code class="lang-' + (m[1] || "text") + '">' + esc(code.join("\n")) + "</code></pre></div>");
        continue;
      }
      if ((m = l.match(/^:::(\w+)\s*(.*)$/))) {
        var name = m[1], arg = m[2].trim(), inner = []; i++;
        var depth = 1;
        while (i < lines.length) {
          if (/^:::\w+/.test(lines[i])) depth++;
          else if (/^:::\s*$/.test(lines[i])) { depth--; if (!depth) break; }
          inner.push(lines[i++]);
        }
        i++;
        if (name === "note" || name === "tip" || name === "warning") {
          out.push('<aside class="callout callout-' + name + '" role="note"><div class="callout-title">' + esc(arg || name[0].toUpperCase() + name.slice(1)) + "</div>" + block(inner) + "</aside>");
        } else if (name === "cards") {
          out.push('<div class="cards">' + inner.filter(function (x) { return x.trim(); }).map(function (x) {
            var t = x.match(/^\*\*(.+?)\*\*\s*(.*)$/) || [0, "", x];
            return '<div class="card"><h3>' + inline(t[1]) + "</h3><p>" + inline(t[2]) + "</p></div>";
          }).join("") + "</div>");
        } else if (name === "tabs") {
          var tabs = [], cur = null;
          inner.forEach(function (x) { var t = x.match(/^@@\s*(.+)$/); if (t) { cur = { t: t[1], b: [] }; tabs.push(cur); } else if (cur) cur.b.push(x); });
          out.push('<div class="tabs"><div class="tablist" role="tablist">' + tabs.map(function (t, k) { return '<button role="tab" aria-selected="' + (k === 0) + '">' + esc(t.t) + "</button>"; }).join("") + "</div>" +
            tabs.map(function (t, k) { return '<div class="tabpanel" role="tabpanel"' + (k ? " hidden" : "") + ">" + block(t.b) + "</div>"; }).join("") + "</div>");
        } else {
          out.push('<div data-comp="' + name + '" data-arg="' + esc(arg) + '"></div>');
        }
        continue;
      }
      if ((m = l.match(/^(#{1,4})\s+(.*)$/))) {
        var lvl = m[1].length, text = m[2].replace(/`/g, ""), id = slugify(text);
        ids[id] = (ids[id] || 0) + 1; if (ids[id] > 1) id += "-" + ids[id];
        out.push("<h" + lvl + ' id="' + id + '"' + (lvl >= 2 ? ' data-hid="' + id + '"' : "") + ">" + inline(m[2]) + "</h" + lvl + ">");
        i++; continue;
      }
      if (/^\|/.test(l) && i + 1 < lines.length && /^\|?\s*:?-+/.test(lines[i + 1])) {
        var head = splitRow(l); i += 2; var rows = [];
        while (i < lines.length && /^\|/.test(lines[i])) rows.push(splitRow(lines[i++]));
        out.push('<div class="tbl"><table><thead><tr>' + head.map(function (h) { return "<th>" + inline(h) + "</th>"; }).join("") + "</tr></thead><tbody>" +
          rows.map(function (r) { return "<tr>" + r.map(function (c) { return "<td>" + inline(c) + "</td>"; }).join("") + "</tr>"; }).join("") + "</tbody></table></div>");
        continue;
      }
      if (/^\s*[-*]\s+/.test(l) || /^\s*\d+\.\s+/.test(l)) {
        var ordered = /^\s*\d+\./.test(l), items = [];
        while (i < lines.length && (/^\s*[-*]\s+/.test(lines[i]) || /^\s*\d+\.\s+/.test(lines[i]) || /^\s{2,}\S/.test(lines[i]))) {
          if (/^\s{2,}\S/.test(lines[i]) && !/^\s*[-*]\s+/.test(lines[i]) && !/^\s*\d+\./.test(lines[i])) { items[items.length - 1] += " " + lines[i].trim(); }
          else items.push(lines[i].replace(/^\s*([-*]|\d+\.)\s+/, ""));
          i++;
        }
        var tag = ordered ? "ol" : "ul";
        out.push("<" + tag + ">" + items.map(function (x) { return "<li>" + inline(x) + "</li>"; }).join("") + "</" + tag + ">");
        continue;
      }
      if (/^>\s?/.test(l)) {
        var q = []; while (i < lines.length && /^>\s?/.test(lines[i])) q.push(lines[i++].replace(/^>\s?/, ""));
        out.push("<blockquote>" + block(q) + "</blockquote>"); continue;
      }
      if (/^---+\s*$/.test(l)) { out.push("<hr>"); i++; continue; }
      var para = [];
      while (i < lines.length && !/^\s*$/.test(lines[i]) && !/^(#{1,4}\s|```|:::|\||\s*[-*]\s+|\s*\d+\.\s+|>)/.test(lines[i])) para.push(lines[i++]);
      if (!para.length) { para.push(lines[i++]); }
      out.push("<p>" + inline(para.join(" ")) + "</p>");
    }
    return { html: out.join("\n") };
  }
  window.MiniMD = { render: render, inline: inline, esc: esc, slugify: slugify };
})();
