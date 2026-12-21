# Design

## Context

`WaveConfig` (resource per wave type) already carries per-type values such as `dive_speed` and `points`. Enemy shots are spawned in `game.gd::_spawn_bullet`, with a hardcoded hostile velocity of `(0, 350)`, and `bullet.gd::_draw` hardcodes red for hostile bullets. `game.gd` receives each wave's config from `waves.next_config()`. See proposal.md.

## Goals / Non-Goals

**Goals:**
- Shot speed and colour configurable per wave type, with first-wave behavior unchanged.

**Non-Goals:**
- Changing player shots, fire rate, or when enemies fire.

## Decisions

- **Extend `WaveConfig`** with `shot_speed` (default 350.0) and `shot_color` (default the current red `Color(1.0, 0.4, 0.3)`). Classic resource needs no edits thanks to defaults; `wave_yellow.tres` sets `shot_speed = 520.0` and a yellow `shot_color`. Alternative: hardcode by enemy class; rejected because wave config is already the place for per-type tuning.
- **`game.gd` remembers the current wave config** (set when starting a wave) and passes its speed/colour to hostile bullets in `_spawn_bullet`. An enemy of an earlier wave can't fire after the wave is cleared, so the current config is always the firing enemy's.
- **`bullet.gd`** gets a `color` variable set at spawn; `_draw` uses it for hostile bullets (player bullet colour unchanged).

## Risks / Trade-offs

- Faster shots are harder to dodge → 520 px/s is a tunable value in the resource; adjust after playtesting.
- Bullet tests that build bullets directly must keep working → new vars have defaults.
