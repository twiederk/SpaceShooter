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

### Requirement: Version display
The main menu SHALL display the game's version number in its lower left corner. The displayed version SHALL be the version configured for the project.

#### Scenario: Version shown
- **WHEN** the main menu is displayed
- **THEN** the version (for example "Version 1.2.0") is shown in the lower left corner

#### Scenario: Version follows project configuration
- **WHEN** the project's configured version is changed
- **THEN** the main menu shows the new version without any other change

#### Scenario: Web build
- **WHEN** the menu is shown in a web build
- **THEN** the version is displayed as well
