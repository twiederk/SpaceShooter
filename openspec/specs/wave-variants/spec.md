# wave-variants Specification

## Purpose

Defines wave types with distinct enemy looks, formations and difficulty, and the order in which they follow each other during a game session.

## Requirements

### Requirement: Wave cycle
Waves SHALL alternate between two wave types, starting with the first type, and repeat the cycle indefinitely.

#### Scenario: Second wave follows first
- **WHEN** the first wave is cleared
- **THEN** the next wave is of the second type

#### Scenario: Cycle repeats
- **WHEN** a second-type wave is cleared
- **THEN** the next wave is of the first type

### Requirement: Second wave appearance
Enemies of the second wave type SHALL be yellow and SHALL have a visibly different ship shape than first-wave enemies.

#### Scenario: Second wave enters
- **WHEN** a second-type wave starts
- **THEN** the entering enemies are yellow and shaped differently from first-wave enemies

### Requirement: Second wave formation
The second wave type SHALL use a different formation grid than the first wave type.

#### Scenario: Formation differs
- **WHEN** all enemies of a second-type wave have entered
- **THEN** they hold a grid whose layout differs from the first wave's grid

### Requirement: Second wave difficulty
Second-wave enemies SHALL dive faster than first-wave enemies.

#### Scenario: Faster dive
- **WHEN** a second-wave enemy dives
- **THEN** it travels at a higher speed than a first-wave enemy dive

### Requirement: Per-type points
Each wave type SHALL define the point value awarded for destroying its enemies.

#### Scenario: Yellow enemy destroyed
- **WHEN** the player destroys a second-wave enemy
- **THEN** the score increases by the second wave type's point value

### Requirement: Second wave shot speed
Shots fired by second-wave enemies SHALL travel faster than shots fired by first-wave enemies.

#### Scenario: Faster shots
- **WHEN** a second-wave enemy fires
- **THEN** its shot travels at a higher speed than a shot fired by a first-wave enemy

### Requirement: Second wave shot colour
Shots fired by second-wave enemies SHALL be yellow, while first-wave enemy shots keep their existing colour.

#### Scenario: Yellow shots
- **WHEN** a second-wave enemy fires
- **THEN** the shot is displayed in yellow

#### Scenario: First wave unchanged
- **WHEN** a first-wave enemy fires
- **THEN** the shot keeps its existing colour and speed
