# Tasks

## 1. Wave configuration

- [x] 1.1 Create the `WaveConfig` resource and the `wave_classic` config reproducing current wave 1 values; verify the game plays identically via a GUT test on the config values and a manual run
- [x] 1.2 Implement the wave cycle script (alternate, repeat) with GUT tests for first, second and wrap-around waves; verify tests pass

## 2. Yellow enemy

- [x] 2.1 Create `enemy_yellow.tscn` (yellow, different shape) inheriting `enemy.tscn`; verify visually in the scene and that it explodes when hit
- [x] 2.2 Create the `wave_yellow` config with a different grid, faster dive speed and its own point value; add a GUT test for its slot layout differing from wave 1 and verify it passes

## 3. Integration

- [x] 3.1 Wire the game scene to spawn the next config on wave cleared and award per-type points; verify in play that waves alternate yellow/classic and scores match the configs
- [ ] 3.2 Run all GUT tests headless and re-check the web export still runs
