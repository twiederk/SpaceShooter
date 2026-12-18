# Proposal

## Why

`main_menu.gd` builds the whole menu (background, layout container, title, buttons) in `_ready()`. None of it is visible in the Godot editor's scene tree or 2D view, so the layout can't be inspected or tweaked visually.

## What Changes

- Declare the background `ColorRect`, `VBoxContainer`, title `Label`, `StartButton` and `QuitButton` as nodes in `scenes/main_menu.tscn`, with their properties (colors, anchors, separation, font size, text, alignment) set in the scene.
- Reduce `scripts/main_menu.gd` to behavior only: connect button signals, hide the quit button on the web platform, and give the start button focus.
- No change to observable behavior: same look, same options, same web handling.

## Capabilities

### New Capabilities

### Modified Capabilities

No requirement changes; this is a pure refactor (`skip_specs: true`).

## Impact

- `scenes/main_menu.tscn` (gains child nodes)
- `scripts/main_menu.gd` (UI construction removed)
- `scenes/game.tscn` / `scripts/game.gd` unaffected; they only load `main_menu.tscn` by path.
