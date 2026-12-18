# enemy-formation Specification

## Purpose

Defines the enemy ships: how they enter from the top, arrange in an attack formation, and are destroyed by the player.

## Requirements

### Requirement: Enemy entry
Enemy ships SHALL enter the screen from the top edge.

#### Scenario: Wave begins
- **WHEN** a wave starts
- **THEN** enemies appear above the top edge and fly into the screen

### Requirement: Attack formation
Entered enemies SHALL arrange themselves into a formation of rows and columns in the upper part of the screen, and SHALL then move as a group.

#### Scenario: Formation reached
- **WHEN** all enemies of a wave have entered
- **THEN** they hold a grid formation in the upper part of the screen

### Requirement: Enemy attack
Enemies in formation SHALL attack the player by diving toward the lower part of the screen, and SHALL return to the formation or leave the screen when they miss.

#### Scenario: Dive
- **WHEN** an attack interval elapses
- **THEN** one enemy leaves the formation and dives toward the player's area

### Requirement: Enemy destroyed
When a player bullet hits an enemy, the enemy SHALL explode and the bullet SHALL be removed.

#### Scenario: Bullet hit
- **WHEN** a player bullet touches an enemy
- **THEN** the enemy explodes and disappears, and the bullet disappears

### Requirement: Next wave
After all enemies of a wave are destroyed, a new wave SHALL start.

#### Scenario: Wave cleared
- **WHEN** the last enemy of a wave is destroyed
- **THEN** a new wave enters from the top
