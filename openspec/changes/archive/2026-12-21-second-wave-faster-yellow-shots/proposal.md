# Proposal

## Why

Enemy shots look and move the same in every wave (red, 350 px/s), so second-wave shots feel too slow compared to the faster, yellow second-wave ships. They should be faster and match the enemies' yellow colour.

## What Changes

- Enemy shots become a per-wave-type property: speed and colour.
- First wave: unchanged (red, 350 px/s).
- Second wave: yellow and faster. Assumption: 520 px/s (about 50% faster than the first wave); adjustable in the wave resource.
- Player shots are unaffected.

## Capabilities

### New Capabilities

### Modified Capabilities

- `wave-variants`: adds requirements that second-wave enemy shots are yellow and faster than first-wave enemy shots.

## Impact

- `scripts/wave_config.gd` (new shot speed and colour properties)
- `resources/wave_classic.tres`, `resources/wave_yellow.tres` (values)
- `scripts/game.gd` (spawn enemy bullets using the current wave's values), `scripts/bullet.gd` (colour used when drawing hostile shots)
- `test/unit/test_waves.gd` / `test_game_flow.gd` (new test)
- `openspec/specs/wave-variants/spec.md` updated on archive
