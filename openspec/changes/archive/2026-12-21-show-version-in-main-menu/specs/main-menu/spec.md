## ADDED Requirements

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
