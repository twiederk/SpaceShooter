# player-ship Specification

## Purpose

Defines how the player controls their space ship: movement, shooting, and the loss of a life when hit by an enemy.

## Requirements

### Requirement: Player ship position
The player ship SHALL stay in the lower part of the screen and SHALL NOT move vertically.

#### Scenario: Start position
- **WHEN** a game session starts
- **THEN** the ship appears horizontally centered in the lower part of the screen

### Requirement: Horizontal movement
The player SHALL move the ship left and right with the left and right arrow keys, and the ship SHALL NOT leave the screen.

#### Scenario: Move right
- **WHEN** the right arrow key is held
- **THEN** the ship moves right until released or the right screen edge is reached

#### Scenario: Screen edge
- **WHEN** the ship reaches a screen edge while the key is still held
- **THEN** the ship stays at the edge

### Requirement: Shooting
The player SHALL fire a bullet upward from the ship when pressing the Space key, limited by a short cooldown between shots.

#### Scenario: Fire
- **WHEN** the player presses Space and the cooldown has elapsed
- **THEN** a bullet spawns at the ship and travels upward

#### Scenario: Cooldown
- **WHEN** the player presses Space before the cooldown has elapsed
- **THEN** no bullet is fired

### Requirement: Player hit
When an enemy ship or enemy projectile hits the player ship, the player ship SHALL explode and the player SHALL lose one life.

#### Scenario: Collision with enemy
- **WHEN** an enemy touches the player ship
- **THEN** the player ship explodes and lives decrease by 1

### Requirement: Respawn
If lives remain after the player ship explodes, the ship SHALL reappear at its start position and be briefly invulnerable.

#### Scenario: Respawn
- **WHEN** the player ship exploded and lives are greater than 0
- **THEN** a new ship appears at the start position and cannot be hit for a short time
