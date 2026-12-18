# Proposal

## Why

The project is an empty Godot 4.8 web-targeted setup. A first playable game gives it a concrete purpose and exercises the GUT test and web export pipeline end to end.

## What Changes

- Add a main menu with "Start Game" and "Quit Game".
- Add a vertically scrolling space shooter: the player ship sits in the lower part of the screen, moves left/right with the arrow keys and shoots with Space.
- Add enemy ships that enter from the top and settle into an attack formation.
- Add scoring when the player destroys an enemy; both ships explode when destroyed.
- Add three lives; the game ends at zero lives and shows "Game Over".

## Capabilities

### New Capabilities
- `main-menu`: Entry screen with Start Game and Quit Game options.
- `player-ship`: Player ship movement, shooting, lives and explosion on being hit.
- `enemy-formation`: Enemies entering from the top, forming an attack formation, and exploding when hit.
- `game-session`: Scrolling background, score, lives tracking, game over and return to the menu.

### Modified Capabilities

## Impact

- New scenes and scripts under `res://` (menu, game, player, enemy, bullet, HUD, game over).
- Input actions added to `project.godot`.
- GUT tests under `res://test/`.
- Web export must work; Quit Game has no effect in a browser and is hidden there.
