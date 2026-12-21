# Proposal

## Why

Once a game has started, the player can only leave by dying and pressing "Main Menu" on the Game Over screen. Players expect ESC to abort a run and go back to the main menu.

## What Changes

- Pressing ESC during a game session immediately switches to the main menu, abandoning the current run (score and lives are not kept).
- ESC also works while the Game Over screen is displayed.
- No confirmation dialog and no pause screen (assumption: keep it simple; can be added later).

## Capabilities

### New Capabilities

### Modified Capabilities

- `game-session`: the "Return to menu" requirement is extended so the player can leave at any time with ESC, not only from the Game Over screen.

## Impact

- `scripts/game.gd` (handle the ESC / `ui_cancel` input)
- `test/unit/test_game_flow.gd` (new test)
- `openspec/specs/game-session/spec.md` updated on archive
- The main menu and `project.godot` input map are unaffected (ESC is the built-in `ui_cancel` action).
