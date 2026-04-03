extends Node

var total_failures := 0

func _ready():
	print("=== RUNNING ALL TESTS ===")
	run("res://tests/test_scoring.gd")
	run("res://tests/test_tile_pool.gd")
	print("=== ALL TESTS DONE ===")
	
func run(path: String):
	print("")
	print("Running: ", path)
	
	var test = load(path).new()
	add_child(test)
	await get_tree().process_frame
	
	total_failures += test.failures
