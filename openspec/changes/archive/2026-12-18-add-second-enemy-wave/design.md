# Design

## Context

Builds on `add-space-shooter-game`: a `Formation` node with pure slot-layout math, an `enemy.tscn`, and exported dive interval/speed. That change must be implemented and archived first. See proposal.md.

## Goals / Non-Goals

**Goals:**
- Wave types are data, so adding a third type later is cheap.
- Wave-cycle logic is unit-testable without scenes.

**Non-Goals:**
- Bosses, enemy projectiles, more than two types, art assets (shapes stay placeholder).

## Decisions

- **`WaveConfig` resource**: holds enemy scene, grid columns/rows/spacing, dive speed, dive interval and point value. Two `.tres` files: `wave_classic` and `wave_yellow`. Alternative (hard-coded branches in `Formation`) rejected as not extensible.
- **Wave cycle**: a small script picks `configs[wave_index % configs.size()]`; the game scene asks it for the next config when a wave is cleared. Kept free of scene dependencies for GUT tests.
- **Yellow enemy**: separate scene `enemy_yellow.tscn` inheriting from `enemy.tscn`, with a different polygon/sprite and a yellow modulate. Alternative (tint only) rejected since the ship must look different, not just recoloured.
- **Points**: read from the enemy's config instead of a constant, so `GameState` receives the value via the existing score signal path.

## Risks / Trade-offs

- [Depends on unbuilt base change] -> Archive/implement `add-space-shooter-game` first; adjust if its formation API changes.
- [Tuning feels unfair] -> All values live in the `.tres` configs for quick adjustment.
