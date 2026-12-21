# Tasks

## 1. ESC handling

- [x] 1.1 In `scripts/game.gd`, add `_return_to_menu()` and use it for the Game Over "Main Menu" button; add `_unhandled_input` that calls it on `ui_cancel`; verify the Game Over button still returns to the menu
- [x] 1.2 Add a GUT test in `test/unit/test_game_flow.gd` that simulates `ui_cancel` on the game scene and asserts the scene change to the main menu is requested; verify it passes with the project's GUT command and fails without the handler
- [x] 1.3 Run the game manually: ESC during play and on the Game Over screen shows the main menu, and "Start Game" then begins a fresh session with 3 lives and score 0
