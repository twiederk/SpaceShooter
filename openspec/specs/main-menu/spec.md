# main-menu Specification

## Purpose

Provides the entry screen of the game, letting the player start a game or quit the application.

## Requirements

### Requirement: Main menu on launch
The game SHALL show a main menu with the options "Start Game" and "Quit Game" when it starts.

#### Scenario: Launch
- **WHEN** the game is launched
- **THEN** the main menu is displayed with "Start Game" and "Quit Game"

### Requirement: Start Game option
Selecting "Start Game" SHALL begin a new game session.

#### Scenario: Start
- **WHEN** the player selects "Start Game"
- **THEN** the game screen is shown with 3 lives and a score of 0

### Requirement: Quit Game option
Selecting "Quit Game" SHALL close the application. On the web platform, where an application cannot close itself, the option SHALL NOT be shown.

#### Scenario: Quit on desktop
- **WHEN** the player selects "Quit Game" on a desktop build
- **THEN** the application exits

#### Scenario: Web build
- **WHEN** the menu is shown in a web build
- **THEN** only "Start Game" is displayed
