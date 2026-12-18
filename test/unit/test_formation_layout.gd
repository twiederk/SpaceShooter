extends GutTest

const Layout := preload("res://scripts/formation_layout.gd")


func test_slot_count() -> void:
	assert_eq(Layout.slots(3, 6, Vector2(50, 40)).size(), 18)


func test_slots_are_centered_on_origin() -> void:
	var slots := Layout.slots(2, 4, Vector2(50, 40))
	assert_eq(slots[0], Vector2(-75, 0))
	assert_eq(slots[3], Vector2(75, 0))
	assert_eq(slots[4], Vector2(-75, 40))
