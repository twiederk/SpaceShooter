# Tasks

## 1. Wave configuration

- [x] 1.1 Add `shot_speed` (350.0) and `shot_color` (current red) to `scripts/wave_config.gd`; set `shot_speed = 520.0` and a yellow `shot_color` in `resources/wave_yellow.tres`; verify the resources load headless without errors

## 2. Shot behavior

- [x] 2.1 In `scripts/bullet.gd` add a `color` property used when drawing hostile bullets; in `scripts/game.gd` track the current wave config and use its `shot_speed`/`shot_color` in `_spawn_bullet` for hostile bullets; verify first-wave shots are still red at 350 px/s
- [x] 2.2 Add GUT tests (in `test/unit/test_game_flow.gd`) that an enemy shot in a yellow wave is yellow and faster than one in the classic wave; verify the full GUT suite passes
- [x] 2.3 Run the game: second-wave shots are yellow and visibly faster, first-wave shots look as before
