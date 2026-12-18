# Design

## Context

`main_menu.tscn` holds only a full-rect root `Control` with the script. The script creates everything at runtime. Node names `StartButton` and `QuitButton` already exist; see proposal.md for motivation.

## Goals / Non-Goals

**Goals:**
- All static UI nodes live in the `.tscn` and are editable in the editor.
- Visual result identical to the current menu.

**Non-Goals:**
- Theming, restyling, or new menu options.
- Changing scene-switching or game scene.

## Decisions

- **Node tree:** `MainMenu (Control, full rect)` → `Background (ColorRect, full rect, color 0.03/0.03/0.1)` and `VBoxContainer` anchored at center preset (as now), alignment center, `theme_override_constants/separation = 16`, children `Title (Label, "SPACE SHOOTER", font size 40, centered)`, `StartButton`, `QuitButton`. Keeping the existing anchors preset avoids visual drift; alternative `CenterContainer` was rejected to keep layout identical.
- **Script:** use `@onready` references to `%StartButton` / `%QuitButton` (unique names) rather than long paths, connect `pressed` in `_ready()` (keeps connections in code, consistent with the current style). Alternative: connect in the editor; rejected so behavior stays visible in the script.
- **Web handling:** `QuitButton` is in the scene; the script calls `queue_free()` on it when `OS.has_feature("web")`, preserving "not shown" and keeping it out of focus navigation.
- **Focus:** `start_button.grab_focus()` stays in `_ready()`.

## Risks / Trade-offs

- A VBoxContainer with center preset and no content min-size at editor time may look different from runtime → verify by running the scene and comparing with the previous layout; adjust offsets in the scene if needed.
- Hand-edited `.tscn` syntax errors → open/run the scene in Godot headless to validate.
