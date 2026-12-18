# Tasks

## 1. Project setup

- [ ] 1.1 Set viewport 480x800 with `canvas_items` stretch, keep aspect, and add `move_left`, `move_right`, `shoot` input actions; verify by opening the project headless without errors
- [ ] 1.2 Add `res://test/unit/` with a GUT config (`.gutconfig.json`) and verify `godot --headless -s addons/gut/gut_cmdln.gd` runs and finds tests

## 2. Game state

- [ ] 2.1 Implement `GameState` (score, 3 lives, signals, game over) with GUT tests for score add, life loss and game over; verify tests pass

## 3. Main menu

- [ ] 3.1 Create `main_menu.tscn` as the main scene with Start Game and Quit Game; hide Quit on web via `OS.has_feature("web")`; verify by running the project and starting a game
- [ ] 3.2 Make Quit exit the application on desktop; verify manually

## 4. Player

- [ ] 4.1 Create player scene with arrow-key horizontal movement clamped to the screen, fixed in the lower part; add GUT test for clamping and verify it passes
- [ ] 4.2 Add Space shooting with cooldown and bullet scene; add GUT test for cooldown logic and verify it passes
- [ ] 4.3 Add explosion effect, life loss on hit, respawn with brief invulnerability; verify by colliding with an enemy in play

## 5. Enemies

- [ ] 5.1 Implement formation slot layout and entry from the top with GUT test for slot positions; verify it passes
- [ ] 5.2 Implement formation sway, dive attacks and return/respawn; verify in play
- [ ] 5.3 Handle bullet hits: enemy explosion, score award, next wave when cleared; verify score increases and a new wave enters

## 6. Game session

- [ ] 6.1 Build `game.tscn` with scrolling background, HUD (score, lives) wired to `GameState`; verify background scrolls without gaps and HUD updates
- [ ] 6.2 Add Game Over overlay with final score and return to main menu; verify losing three lives shows it and returns to the menu

## 7. Integration

- [ ] 7.1 Run all GUT tests headless and verify they pass
- [ ] 7.2 Export for Web (`--export-debug Web`, templates installed) and verify the game runs in a browser served over HTTP
