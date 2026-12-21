extends GutTest

const MainMenuScene := preload("res://scenes/main_menu.tscn")


func test_version_label_shows_configured_version() -> void:
	var menu: Control = add_child_autofree(MainMenuScene.instantiate())
	var version: String = ProjectSettings.get_setting("application/config/version")
	assert_eq(menu.get_node("%VersionLabel").text, "Version %s" % version)
