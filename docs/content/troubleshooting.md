---
title: Troubleshooting and FAQ
group: Guides
order: 2
slug: troubleshooting
description: Fixes for missing icons, a window that does not open, configs that do not save, cache refresh and common errors.
---
## No icons, only symbols

Your executor is missing `HttpGet`, `writefile` or `getcustomasset`, or the sheet could not be downloaded. Open the sheet URL in a browser to check that it loads:

`https://raw.githubusercontent.com/sd-community1/PulseUI-library/refs/heads/main/icons/sheet.png`

See [Executor compatibility](#/compatibility) and [Icons](#/icons).

## Icons look outdated after an update

Delete the `PulseUI` folder in the executor workspace to refresh the cache. Releases that change icons also bump the cache file name.

## The window does not open

- Check the output for an error from the `loadstring` line. If `HttpGet` failed, the install line returns `nil` and the next line errors.
- The window is parented to `gethui()`, then `CoreGui`, then `PlayerGui`. If your environment blocks all three, the `ScreenGui` cannot be shown.
- If you set `ToggleKey`, the window may be hidden. Press the key again.
- Running the script twice creates two windows. Call `Win:Destroy()` on the old one first.

## Config does not save

- `SaveConfig` returns `false` and a message. Print it: `print(Win:SaveConfig("x"))`.
- It needs `writefile` and `readfile`. See [Executor compatibility](#/compatibility).
- Only controls with a `flag` are saved. [TextBox](#/elements/textbox) has no flag.
- `ListConfigs` is empty when `listfiles` is missing, even if files exist.

## "attempt to index nil"

- **`PulseUI` is nil.** The install line failed. Check the URL and your connection.
- **Wrong call style.** Window, tab and section methods use a colon: `Win:AddTab(...)`, `Tab:Section(...)`, `Sec:Toggle(...)`. `PulseUI.CreateWindow` uses a dot.
- **Control objects use a dot.** `Set`, `Get` and `SetValues` on returned objects are called as `Toggle.Set(true)`, not `Toggle:Set(true)`.
- **Using the wrong variable.** `Sec:Paragraph(...)` and `Sec:Buttons(...)` return nothing, so do not store their result.

## The slider or dropdown callback does not fire

Callbacks are not called when the control is created. `Set(v, true)` skips the callback on purpose. A Slider `Set` to the same value does nothing.

## Mobile tips

- The window scales to fit the screen. Use `Win:SetScale(0.9)` to make it a little smaller.
- Minimize the window with `Win:SetMinimized(true)` to free up screen space.
- A `ToggleKey` needs a keyboard. Offer another way to reopen the window. Device behavior is not yet verified.

## Security

`loadstring(game:HttpGet(...))` runs whatever is at that URL. Read the code before you use it. When you publish your own script, pin a release tag instead of `main`, for example `refs/tags/v1.0.0/PulseUI.lua`. PulseUI itself makes one network request: the icon sheet, once.
