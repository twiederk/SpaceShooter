# Design

## Context

`scripts/game.gd` is the root of `game.tscn` and already switches to `res://scenes/main_menu.tscn` from the Game Over button. The game scene is rebuilt on each load, so changing scenes fully discards session state. ESC is already bound to the built-in `ui_cancel` action. See proposal.md.

## Goals / Non-Goals

**Goals:**
- ESC returns to the main menu at any time in the game scene, including Game Over.

**Non-Goals:**
- Pause menu, confirmation dialog, or saving progress.
- Adding a new input action to the project input map.

## Decisions

- **Handle `ui_cancel` in `game.gd` via `_unhandled_input`**, calling `get_tree().change_scene_to_file("res://scenes/main_menu.tscn")`. Alternatives: a new `back` action in `project.godot` (extra config for no gain) or polling in `_process` (less idiomatic).
- **Reuse one scene-change path:** extract a small `_return_to_menu()` used by both the Game Over button and ESC to avoid duplicating the path string.
- Using `_unhandled_input` lets a focused Game Over button consume input first; `ui_cancel` is not consumed by buttons, so ESC still works there.

## Risks / Trade-offs

- Accidental ESC loses the run → accepted for now (no confirmation); revisit if players complain.
- In web builds the browser may use ESC to exit fullscreen, and the key may not reach the game then → acceptable; the first press just exits fullscreen.
