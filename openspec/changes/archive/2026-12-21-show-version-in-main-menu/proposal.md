# Proposal

## Why

Players and testers can't tell which build they are running. The version already lives in `project.godot` (`config/version`), so the main menu can show it.

## What Changes

- Show the game version in the lower left corner of the main menu, read at runtime from `config/version` so it never gets out of sync.
- Bump `config/version` in `project.godot` from `1.0.0` to `1.2.0`.
- Display format (assumption): `Version 1.2.0`, small, unobtrusive text.

## Capabilities

### New Capabilities

### Modified Capabilities

- `main-menu`: adds a requirement that the menu displays the current game version.

## Impact

- `project.godot` (`config/version` set to `1.2.0`)
- `scenes/main_menu.tscn` (new version `Label` node)
- `scripts/main_menu.gd` (set label text from project setting)
- `openspec/specs/main-menu/spec.md` updated on archive
