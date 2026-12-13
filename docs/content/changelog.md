---
title: Changelog
group: Project
order: 1
slug: changelog
description: Release notes for PulseUI.
---
This file follows the [Keep a Changelog](https://keepachangelog.com) style.

## [{{version}}]

First documented release. The release date is not recorded in the repository.

### Added

- `PulseUI.CreateWindow` with `Title`, `Icon`, `Theme`, `Folder`, `ToggleKey`, `OnClose` and `CloseBody`.
- Tabs, bottom tabs and two-column sections.
- Controls: Toggle, Slider, Dropdown, MultiSelect, Buttons, Info, Paragraph, TextBox, Keybind and ColorPicker.
- Stacked top-right notifications with `info` and `warning` kinds.
- Four presets (Obsidian, Graphite, Magenta, Paper) with `SetPreset` and `SetColor`.
- Config save, load, list and delete for flagged controls.
- 142 icons with `HasIcon`, `IconNames` and `RegisterIcon`, cached with `writefile`.
- `PULSEUI_BASE` and `PULSEUI_ICON_ASSET` globals.
