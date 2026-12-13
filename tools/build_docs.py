#!/usr/bin/env python3
"""Build and validate the PulseUI documentation data.

Run from the repository root:  python3 tools/build_docs.py

It checks docs/data/api.json against PulseUI.lua, generates the element pages,
docs/data/icons.json, docs/data/search-index.json and docs/data/bundle.js
(the file the static site loads, so it also works from file://).
"""
import json, re, sys, pathlib

ROOT = pathlib.Path(__file__).resolve().parent.parent
DOCS = ROOT / "docs"
LUA = (ROOT / "PulseUI.lua").read_text(encoding="utf-8")
errors, warnings = [], []

# ---------- read the library ----------
version = re.search(r'PulseUI\.Version\s*=\s*"([^"]+)"', LUA).group(1)
base_url = re.search(r'PulseUI\.BaseUrl\s*=\s*"([^"]+)"', LUA).group(1)
raw_url = base_url + "PulseUI.lua"
INSTALL = 'local PulseUI = loadstring(game:HttpGet("%s"))()' % raw_url
OWNER = {"W": "Window", "T": "Tab", "S": "Section"}
code_funcs = set()
for m in re.finditer(r'function\s+PulseUI\.(\w+)', LUA):
    code_funcs.add(("PulseUI", m.group(1)))
for m in re.finditer(r'function\s+([WTS]):(\w+)', LUA):
    code_funcs.add((OWNER[m.group(1)], m.group(2)))
code_opts = set(re.findall(r'opts\.(\w+)', LUA))
code_fields = {("PulseUI", n) for n in re.findall(r'PulseUI\.(Version|BaseUrl|PresetNames)\s*=', LUA)}
code_fields |= {("Window", n) for n in re.findall(r'W\.(Flags|Theme|Gui|ToggleKey)\s*=', LUA)}
code_fields |= {("Window", "Flags")} if "Flags = {}" in LUA else set()
obj_methods = set(re.findall(r'function\s+obj\.(\w+)', LUA)) | set(re.findall(r'(\bSet|\bGet)\s*=\s*function', LUA))

# ---------- validate api.json ----------
api = json.loads((DOCS / "data/api.json").read_text(encoding="utf-8"))
doc_funcs = {(f["owner"], f["name"]) for f in api["functions"]}
for o, n in sorted(doc_funcs - code_funcs):
    errors.append("documented but not in code: %s.%s" % (o, n))
for o, n in sorted(code_funcs - doc_funcs):
    errors.append("in code but not documented: %s.%s" % (o, n))
doc_opts = {o["name"] for o in api["options"]}
for n in sorted(doc_opts - code_opts):
    errors.append("documented option not in code: " + n)
for n in sorted(code_opts - doc_opts):
    errors.append("code option not documented: " + n)
doc_fields = {(f["owner"], f["name"]) for f in api["fields"]}
for o, n in sorted(doc_fields - code_fields):
    errors.append("documented field not in code: %s.%s" % (o, n))
for e in api["elements"]:
    if ("Section", e["method"]) not in code_funcs:
        errors.append("element method not in code: " + e["method"])
    for need in re.findall(r'\b(Set|Get|SetValues)\b', e["returns"]):
        if need not in obj_methods:
            errors.append("%s returns %s, not found in code" % (e["name"], need))
    # every param name of the signature appears in the code signature
    m = re.search(r'function\s+S:%s\(([^)]*)\)' % e["method"], LUA)
    if m:
        code_sig = [p.strip() for p in m.group(1).split(",") if p.strip()]
        doc_sig = re.findall(r'\(([^)]*)\)', e["signature"].split("\n")[0])
        doc_sig = [p.strip() for p in (doc_sig[0].split(",") if doc_sig else []) if p.strip()]
        if code_sig != doc_sig:
            errors.append("signature mismatch for %s: code %s docs %s" % (e["method"], code_sig, doc_sig))

# ---------- icons ----------
icons = []
for m in re.finditer(r'\["([\w-]+)"\]\s*=\s*Vector2\.new\((\d+),\s*(\d+)\)', (ROOT / "icons/index.lua.txt").read_text(encoding="utf-8")):
    icons.append({"name": m.group(1), "x": int(m.group(2)), "y": int(m.group(3))})
icons.sort(key=lambda i: i["name"])
lua_icons = set(re.findall(r'\["([\w-]+)"\]\s*=\s*Vector2\.new', LUA))
if {i["name"] for i in icons} != lua_icons:
    errors.append("icons/index.lua.txt differs from ICON_POS in PulseUI.lua")
for i in icons:
    if not (DOCS / "icons/png" / (i["name"] + ".png")).exists():
        errors.append("missing png for icon " + i["name"])
(DOCS / "data/icons.json").write_text(json.dumps(icons, separators=(",", ":")), encoding="utf-8")

# ---------- element pages ----------
def tbl(params):
    rows = ["| Name | Type | Default | Description |", "| --- | --- | --- | --- |"]
    for p in params:
        name = "`%s`" % p["name"] + (" {badge:optional}" if p.get("optional") else "")
        dflt = ("`%s`" % p["default"]) if p["default"] != "" else ""
        rows.append("| %s | `%s` | %s | %s |" % (name, p["type"].replace("|", "\\|"), dflt, p["description"]))
    return "\n".join(rows)

HEAD = INSTALL + '\n\nlocal Win = PulseUI.CreateWindow({ Title = "Docs example", Icon = "sparkles", Folder = "DocsExample" })\nlocal Tab = Win:AddTab("Main", "home")\nlocal Sec = Tab:Section("General", "Left")\n\n'
(DOCS / "content/elements").mkdir(parents=True, exist_ok=True)
names = {e["slug"]: e["name"] for e in api["elements"]}
for i, e in enumerate(api["elements"]):
    rel = []
    for r in e["related"]:
        if r in names:
            rel.append("[%s](#/elements/%s)" % (names[r], r))
        else:
            rel.append("[%s](#/%s)" % ({"configs": "Configs and flags", "themes": "Themes", "icons": "Icons"}[r], r))
    body = """---
title: %(name)s
group: Elements
order: %(order)d
slug: elements/%(slug)s
description: %(desc)s
---
%(desc)s

:::preview %(slug)s
:::

## Signature

```lua
%(sig)s
```

## Parameters

%(params)s

## Returns

%(returns)s

## Example

```lua
%(example)s
```

## Notes

%(notes)s

## Related

%(related)s
""" % dict(name=e["name"], order=i + 1, slug=e["slug"], desc=e["description"], sig=e["signature"],
           params=tbl(e["params"]), returns=e["returns"], example=HEAD + e["example"],
           notes="\n".join("- " + n for n in e["notes"]), related=", ".join(rel))
    (DOCS / "content/elements" / (e["slug"] + ".md")).write_text(body, encoding="utf-8")

# ---------- pages, search, bundle ----------
def front(text):
    m = re.match(r'---\n(.*?)\n---\n(.*)', text, re.S)
    meta = dict(l.split(": ", 1) for l in m.group(1).split("\n") if ": " in l)
    return meta, m.group(2)

def slugify(t):
    return re.sub(r'[^a-z0-9]+', '-', t.lower()).strip('-')

pages, search = {}, []
for f in sorted((DOCS / "content").rglob("*.md")):
    meta, body = front(f.read_text(encoding="utf-8"))
    body = body.replace("{{install}}", INSTALL).replace("{{version}}", version)
    slug = meta["slug"]
    heads, inside = [], False
    for line in body.split("\n"):
        if line.startswith("```"):
            inside = not inside
        elif not inside:
            m = re.match(r'(#{2,3})\s+(.*)', line)
            if m:
                heads.append({"level": len(m.group(1)), "text": m.group(2).replace("`", ""), "id": slugify(m.group(2).replace("`", ""))})
    rel = f.relative_to(DOCS / "content").as_posix()
    edit = "docs/data/api.json" if rel.startswith("elements/") else "docs/content/" + rel
    pages[slug] = dict(slug=slug, title=meta["title"], group=meta["group"], order=int(meta["order"]),
                       description=meta.get("description", ""), md=body, headings=heads, edit=edit)
    search.append({"t": meta["title"], "u": "#/" + ("" if slug == "home" else slug), "g": meta["group"],
                   "d": meta.get("description", ""), "k": "page"})
    for h in heads:
        search.append({"t": h["text"], "u": "#/%s/%s" % (slug, h["id"]) if slug != "home" else "#/", "g": meta["title"], "d": "", "k": "heading"})
# the api page is rendered from api.json; add function names to search
for fdef in api["functions"]:
    anchor = slugify(fdef["owner"] + "-" + fdef["name"])
    d = fdef["description"] if not fdef["description"].startswith("See the") else ""
    search.append({"t": fdef["signature"], "u": "#/api/" + anchor, "g": "API reference", "d": d, "k": "function"})
for o in api["options"]:
    search.append({"t": "CreateWindow option " + o["name"], "u": "#/window/options", "g": "Window", "d": o["description"], "k": "option"})
for i in icons[:0]:
    pass
search.append({"t": "Icon gallery (%d icons)" % len(icons), "u": "#/icons/icon-gallery", "g": "Icons", "d": "search all icons", "k": "heading"})

# link check
slugs = set(pages)
for p in pages.values():
    for m in re.finditer(r'\]\(#/([\w/-]*?)(?:/([\w-]+))?\)', p["md"]):
        target = m.group(1) + ("/" + m.group(2) if m.group(2) else "")
        if target and target not in slugs and m.group(1) not in slugs:
            errors.append("broken link in %s: #/%s" % (p["slug"], target))
for name in ("home", "quick-start", "compatibility", "window", "tabs", "notifications", "themes", "configs", "icons",
             "recipes", "troubleshooting", "changelog", "contributing", "license", "api"):
    if name not in pages:
        errors.append("missing page: " + name)
for e in api["elements"]:
    if "elements/" + e["slug"] not in pages:
        errors.append("missing element page " + e["slug"])
for r in (DOCS / "index.html", DOCS / "404.html", DOCS / "css/site.css", DOCS / "js/app.js", DOCS / "vendor/lua-highlight.js", DOCS / "vendor/mini-md.js"):
    if not r.exists():
        warnings.append("missing file: " + str(r.relative_to(ROOT)))

(DOCS / "data/search-index.json").write_text(json.dumps(search, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
bundle = {"version": version, "raw": raw_url, "install": INSTALL, "repo": "https://github.com/sd-community1/PulseUI-library",
          "pages": pages, "icons": icons, "api": api, "search": search}
(DOCS / "data/bundle.js").write_text("window.PULSE_DOCS=" + json.dumps(bundle, ensure_ascii=False, separators=(",", ":")) + ";", encoding="utf-8")

print("PulseUI v%s | pages: %d | icons: %d | functions documented: %d | options: %d" % (version, len(pages), len(icons), len(doc_funcs), len(doc_opts)))
for w in warnings: print("warning:", w)
for e in errors: print("ERROR:", e)
print("missing: %d  unknown: %d" % (sum(1 for e in errors if "not documented" in e), sum(1 for e in errors if "not in code" in e)))
sys.exit(1 if errors else 0)
