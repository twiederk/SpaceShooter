# Tasks

## 1. Scene

- [x] 1.1 Add `Background`, `VBoxContainer`, `Title`, `StartButton` (unique name) and `QuitButton` (unique name) to `scenes/main_menu.tscn` with properties matching the current runtime values; verify the nodes show in the Godot editor scene tree and the scene loads without errors (`godot --headless --quit` on the project)

## 2. Script

- [x] 2.1 Rewrite `scripts/main_menu.gd` to only connect button signals, free `QuitButton` on `web`, and focus `StartButton`; verify no `.new()`/`add_child` UI construction remains (grep) and the script has no parse errors
- [x] 2.2 Run the project: verify the menu looks as before, "Start Game" opens the game, "Quit Game" exits, focus is on "Start Game", and the game's back button still returns to the menu
