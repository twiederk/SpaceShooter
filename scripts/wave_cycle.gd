extends RefCounted

var configs: Array = []
var index := 0


func _init(wave_configs: Array = []) -> void:
	configs = wave_configs


func next_config() -> Resource:
	var config: Resource = configs[index % configs.size()]
	index += 1
	return config
