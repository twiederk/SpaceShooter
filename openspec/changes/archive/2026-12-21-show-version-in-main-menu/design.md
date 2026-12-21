# Design

## Context

The main menu scene (`scenes/main_menu.tscn`) declares its UI nodes in the scene file, and `scripts/main_menu.gd` only wires behavior. `project.godot` currently has `config/version="1.0.0"`. See proposal.md.

## Goals / Non-Goals

**Goals:**
- Version label in the lower left, driven by `config/version`.

**Non-Goals:**
- Build numbers, git hashes, or showing the version on other screens.

## Decisions

- **Node in the scene:** add `VersionLabel` (`Label`) as a direct child of `MainMenu`, anchored to the bottom-left (`anchors_preset = 2`, grow up/right) with a small margin via offsets, small font size and a dimmed color so it stays unobtrusive. Visible in the editor like the other nodes. Placed outside the centered `VBoxContainer` so layout of the buttons is unaffected.
- **Text from project setting:** in `_ready()`, set `text = "Version %s" % ProjectSettings.get_setting("application/config/version", "")`. `ProjectSettings` works in exported builds including web, and keeps `project.godot` as the single source of truth. Alternative: a hardcoded string in the scene was rejected (drifts from the config).
- **Version bump:** edit `config/version` to `1.2.0` directly in `project.godot`.

## Risks / Trade-offs

- Empty/missing version setting → label shows "Version " → mitigated by the default and by the project having the setting set.
- Label could overlap other UI on very small windows → it sits in a corner away from the centered buttons; verify visually.
