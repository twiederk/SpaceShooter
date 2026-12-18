# Proposal

## Why

In `add-space-shooter-game` every wave is identical, so the game gets repetitive. A second, visually distinct and tougher wave adds variety and a difficulty step.

## What Changes

- Waves alternate between two types: wave 1 (original enemies) and wave 2 (yellow enemy ships with a different silhouette), then the cycle repeats.
- Wave 2 enemies use a different formation grid and dive faster and/or more often than wave 1 enemies.
- Each wave type defines its own enemy look and point value.
- Depends on `add-space-shooter-game` being implemented and archived first; it builds on that change's `enemy-formation` behavior.

## Capabilities

### New Capabilities
- `wave-variants`: Wave types with distinct enemy appearance, formation layout, attack tuning and point value, and the cycle in which they follow each other.

### Modified Capabilities

## Impact

- Enemy scene gets a second variant (yellow, new shape); wave spawning gets per-wave-type configuration.
- Formation layout and dive tuning become per-wave-type data (already exposed as exported variables in the base design).
- GUT tests for the wave cycle and per-type configuration.
- Out of scope: bosses, enemy projectiles, further enemy types beyond two.
