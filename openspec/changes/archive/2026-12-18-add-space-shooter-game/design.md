# Design

## Context

Greenfield Godot 4.8 project (GL Compatibility renderer, web export, GUT 9.6.1 in `addons/gut`). No existing scenes or scripts. See proposal.md for motivation.

## Goals / Non-Goals

**Goals:**
- Small, testable logic units (GUT) separated from scene wiring.
- Works in the web export without threads or special browser headers.

**Non-Goals:**
- Audio, power-ups, high scores, gamepad/touch controls, multiple enemy types or bosses.
- Art assets: visuals are simple generated shapes/placeholders and can be replaced later.

## Decisions

- **Scenes**: `main_menu.tscn` (main scene), `game.tscn`, `player.tscn`, `enemy.tscn`, `bullet.tscn`, `explosion.tscn`, `hud` inside game, `game_over` overlay inside game. Scene changes via `get_tree().change_scene_to_file`. Alternative (single scene with state switching) rejected as harder to test.
- **Viewport**: fixed 480x800 portrait with stretch mode `canvas_items`, keep aspect, suiting a top-down scroller in a browser.
- **Input**: actions `move_left`, `move_right`, `shoot` mapped to Left, Right, Space in `project.godot`.
- **Player**: `CharacterBody2D`/`Area2D` moving on X only, clamped to the viewport; shot cooldown via a timer; respawn with invulnerability timer (blinking).
- **Collisions**: `Area2D` with collision layers: player, player_bullet, enemy. Hits are signalled, not polled.
- **Formation**: a `Formation` node owns a grid of slot positions and sways horizontally; each enemy flies from above to its slot along a tween/path, then follows the slot. A timer picks a random in-formation enemy to dive toward the player's x, then it returns to its slot (or respawns at the top if it leaves the screen). Pure slot-layout math is kept in a script without scene dependencies for unit testing.
- **State**: a `GameState` node inside the game scene (not an autoload) holds `score` and `lives` with signals `score_changed`, `lives_changed`, `game_over`; the HUD and game scene listen. Easy to unit test with GUT.
- **Background**: two stacked textures/ColorRects with stars drawn procedurally, scrolled downward and wrapped; alternative `ParallaxBackground` is also fine but more setup.
- **Quit**: `get_tree().quit()` on desktop; button hidden when `OS.has_feature("web")`.
- **Tests**: GUT tests in `res://test/unit/` for GameState, formation slot layout, player clamp and cooldown logic.
- **Explosions**: `GPUParticles2D` is avoided (compatibility/web); use `CPUParticles2D` or an `AnimatedSprite2D`-like tween.

## Risks / Trade-offs

- [Placeholder visuals look rough] → Isolate visuals in scenes so assets can be swapped without logic changes.
- [Web export templates for 4.8 are not yet installed on this machine] → Document the install step; verify the export once available.
- [Dive attacks may feel unfair or tedious] → Expose dive interval and speed as exported variables for tuning.
