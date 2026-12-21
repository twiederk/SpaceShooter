## MODIFIED Requirements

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
