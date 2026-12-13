---
title: Contributing
group: Project
order: 2
slug: contributing
description: How to add icons, bump the icon revision, report bugs and send pull requests.
---
Bug reports, icon requests and pull requests are welcome in the [repository](https://github.com/sd-community1/PulseUI-library).

## Report a bug

Open an [issue](https://github.com/sd-community1/PulseUI-library/issues). Include the PulseUI version, your executor, a short script that reproduces it and the error text.

## Add or change an icon

1. Edit `tools/build_icons.py`. Each icon is a few lines of geometry on a 24x24 grid.
2. Run `python3 tools/build_icons.py`. It needs Pillow.
3. Paste the new contents of `icons/index.lua.txt` into the `ICON_POS` table in `PulseUI.lua`.
4. Bump `ICON_REV` in `PulseUI.lua` so cached sheets refresh.
5. Regenerate these docs (below).

## Update these docs

```
python3 tools/build_docs.py
```

The script checks that every documented function exists in `PulseUI.lua` and that no public function is missing, rebuilds the icon list, element pages and search index, and writes the bundle that the site loads. Edit page text in `docs/content/` and API details in `docs/data/api.json`.

## Pull requests

Keep changes small and focused. Describe what changed and why. Run `build_docs.py` and make sure it reports no errors.
