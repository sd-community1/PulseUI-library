/* Small Lua highlighter for this site. window.LuaHL.highlight(code) -> html */
(function () {
  var KW = "and break do else elseif end false for function goto if in local nil not or repeat return then true until while continue".split(" ");
  var BI = "game workspace script print warn error pcall xpcall pairs ipairs tostring tonumber type select table string math task Enum Color3 Vector2 Vector3 UDim UDim2 Instance TweenInfo getgenv gethui loadstring writefile readfile isfile isfolder makefolder listfiles delfile getcustomasset setmetatable require".split(" ");
  var K = {}, B = {};
  KW.forEach(function (w) { K[w] = 1; }); BI.forEach(function (w) { B[w] = 1; });
  var esc = function (s) { return s.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;"); };
  function highlight(src) {
    var out = "", i = 0, n = src.length, m;
    function span(c, t) { out += '<span class="hl-' + c + '">' + esc(t) + "</span>"; }
    while (i < n) {
      var ch = src[i], rest = src.slice(i);
      if ((m = rest.match(/^--\[(=*)\[[\s\S]*?\]\1\]/))) { span("c", m[0]); i += m[0].length; continue; }
      if (rest.indexOf("--") === 0) { m = rest.match(/^--[^\n]*/); span("c", m[0]); i += m[0].length; continue; }
      if ((m = rest.match(/^\[(=*)\[[\s\S]*?\]\1\]/))) { span("s", m[0]); i += m[0].length; continue; }
      if (ch === '"' || ch === "'") {
        var j = i + 1; while (j < n && src[j] !== ch && src[j] !== "\n") { if (src[j] === "\\") j++; j++; }
        span("s", src.slice(i, j + 1)); i = j + 1; continue;
      }
      if ((m = rest.match(/^0[xX][0-9a-fA-F]+|^\d+\.?\d*(?:[eE][+-]?\d+)?/)) && !/[A-Za-z_]/.test(src[i - 1] || "")) { span("n", m[0]); i += m[0].length; continue; }
      if ((m = rest.match(/^[A-Za-z_][A-Za-z0-9_]*/))) {
        var w = m[0], after = src.slice(i + w.length).match(/^\s*[(\{"']/), prev = src[i - 1];
        if (K[w]) span("k", w);
        else if (B[w]) span("b", w);
        else if (after && (prev === ":" || prev === ".")) span("f", w);
        else if (after && prev !== ".") span("f", w);
        else out += esc(w);
        i += w.length; continue;
      }
      out += esc(ch); i++;
    }
    return out;
  }
  window.LuaHL = { highlight: highlight };
})();
