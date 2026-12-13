---
title: PulseUI
group: Start
order: 1
slug: home
description: Documentation for PulseUI, a single-file Roblox UI library with tabs, sections, controls, notifications, themes, configs and 142 icons.
---
:::hero
:::

:::cards
**Four themes** Obsidian, Graphite, Magenta and Paper, or build your own from five colors. [Themes](#/themes)
**142 icons** Bold, rounded icons drawn for the library, recolored by the theme. [Browse icons](#/icons)
**Config save and load** Mark a control with a flag and it is saved with `SaveConfig`. [Configs](#/configs)
**One file** No dependencies. One `loadstring` line and you have a window. [Quick start](#/quick-start)
:::

## What you get

PulseUI builds a draggable window with a sidebar of tabs. Each tab has a left and a right column of sections, and each section holds controls: toggles, sliders, dropdowns, multi-select lists, buttons, text, keybinds and color pickers. Toasts appear in the top-right corner.

New here? Follow [Quick start](#/quick-start), then pick any control from the sidebar. Every code sample on this site runs as pasted.

:::note Security
`loadstring(game:HttpGet(...))` runs whatever is at that URL. Read the code before you use any library, and pin a release tag when you publish your own scripts. See [Troubleshooting](#/troubleshooting).
:::
