# Tasks

## 1. Version

- [x] 1.1 Set `config/version` to `1.2.0` in `project.godot`; verify with grep that the setting reads `1.2.0`
- [x] 1.2 Add `VersionLabel` to `scenes/main_menu.tscn` anchored bottom-left, and set its text from `application/config/version` in `scripts/main_menu.gd`; verify the node shows in the editor scene tree and the scene loads headless without errors
- [x] 1.3 Add a GUT test (new `test/unit/test_main_menu.gd`) that instantiates the main menu and asserts `VersionLabel` text contains the project's configured version; verify the full GUT suite passes
- [x] 1.4 Run the game: "Version 1.2.0" appears in the lower left of the main menu without overlapping the buttons
