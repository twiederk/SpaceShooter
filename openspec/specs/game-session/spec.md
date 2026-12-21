# game-session Specification

## Purpose

Defines the overall game session: the scrolling playfield, score, lives, game over and return to the main menu.

## Requirements

### Requirement: Scrolling playfield
The background SHALL scroll continuously from the top to the bottom of the screen during play.

#### Scenario: Scrolling
- **WHEN** a game session is running
- **THEN** the background moves downward without visible gaps

### Requirement: Initial lives
The player SHALL start each game session with three lives (ships), displayed on screen.

#### Scenario: New game
- **WHEN** a new game session starts
- **THEN** 3 lives are displayed

### Requirement: Score
The game SHALL display the score and add points whenever the player destroys an enemy.

#### Scenario: Enemy destroyed
- **WHEN** the player destroys an enemy
- **THEN** the score increases by that enemy's point value and the display updates

### Requirement: Game over
The game SHALL end when the player has lost all lives and SHALL display "Game Over" together with the final score.

#### Scenario: Last life lost
- **WHEN** the player ship explodes and no lives remain
- **THEN** gameplay stops and "Game Over" with the final score is displayed

### Requirement: Return to menu
The player SHALL be able to return to the main menu from the Game Over screen, and at any time during a game session by pressing ESC. Returning abandons the current session.

#### Scenario: Back to menu
- **WHEN** the player confirms on the Game Over screen
- **THEN** the main menu is shown

#### Scenario: Escape during play
- **WHEN** the player presses ESC while a game session is running
- **THEN** the main menu is shown

#### Scenario: Escape on Game Over
- **WHEN** the player presses ESC while the Game Over screen is displayed
- **THEN** the main menu is shown

#### Scenario: New game after escape
- **WHEN** the player returns to the menu with ESC and selects "Start Game"
- **THEN** a new session starts with 3 lives and a score of 0
