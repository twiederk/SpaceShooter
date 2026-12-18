extends RefCounted


# Slot offsets of a centered grid, relative to the formation origin (top center).
static func slots(rows: int, cols: int, spacing: Vector2) -> Array[Vector2]:
	var result: Array[Vector2] = []
	for r in rows:
		for c in cols:
			result.append(Vector2((c - (cols - 1) / 2.0) * spacing.x, r * spacing.y))
	return result
