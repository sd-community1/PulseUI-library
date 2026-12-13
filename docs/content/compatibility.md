---
title: Executor compatibility
group: Start
order: 3
slug: compatibility
description: Which executor functions PulseUI uses and what happens when one is missing.
---
PulseUI reads these functions from the executor. All except `HttpGet` are optional for showing a window. The table comes from reading `PulseUI.lua`.

| Function | Used for | If missing |
| --- | --- | --- |
| `game:HttpGet` | Downloading `icons/sheet.png` once. Also needed by the install line. | No icon sheet, so text glyphs are shown. |
| `writefile` | Caching the icon sheet; saving configs. | No icons from the sheet. `SaveConfig` and `LoadConfig` return `false`. |
| `readfile` | Loading configs. | `SaveConfig` and `LoadConfig` return `false`. |
| `getcustomasset` | Turning the cached sheet into an image. | No icons from the sheet. |
| `isfile` | Checking whether the cached sheet exists. | The sheet is downloaded on every run. |
| `makefolder`, `isfolder` | Creating the `PulseUI` cache folder and your config folder. | Folders are not created by the library. Saving may fail until the folder exists. |
| `listfiles` | `ListConfigs`. | `ListConfigs` returns an empty list. |
| `delfile` | `DeleteConfig`. | `DeleteConfig` returns `false`. |
| `getgenv` | Reading `PULSEUI_BASE` and `PULSEUI_ICON_ASSET`. | The library uses `_G` instead. |
| `gethui` | Parenting the `ScreenGui`. | Falls back to `CoreGui`, then `PlayerGui`. |

:::note Icons are optional
If `HttpGet`, `writefile` or `getcustomasset` is missing, the UI still works. Behavior with a custom `PULSEUI_ICON_ASSET` set is the same as with a cached sheet.
:::

## Tested on

Results are filled in by the project owner. Nothing here is verified yet.

| Executor | Platform | PulseUI version | Window | Icons | Configs | Notes |
| --- | --- | --- | --- | --- | --- | --- |
|  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |
