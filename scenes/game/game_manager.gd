extends Node

var chain_system := ChainSystem.new()
var tile_pool := TilePool.new()
var DEBUG_MODE := true

func _ready():
	if DEBUG_MODE:
		run_test_sequence()
	else:
		start_game()
	print("=== TEST START ===")
	
	chain_system.reset()
	
	tile_pool.generate_double_six()
	tile_pool.shuffle()

	var hand = tile_pool.draw(3)

	for t in hand:
		print("DRAW:", t.as_text())
		
	test_place(hand[0], false)
	test_place(hand[1], false)
	test_place(hand[2], true)
	
	print_chain()


func test_place(tile: DominoTile, left: bool):
	var success = chain_system.place(tile, left)
	print("Place ", tile, " left=", left, " -> ", success)


func print_chain():
	var result = []
	for t in chain_system.chain:
		result.append(t.as_text())
	
	print("CHAIN: ", result)
	print("LEFT: ", chain_system.left_end, " RIGHT: ", chain_system.right_end)
	
func run_test_sequence():
	print("=== TEST START ===")
	
	chain_system.reset()
	
	var t1 = DominoTile.new(2, 3)
	var t2 = DominoTile.new(3, 5)
	var t3 = DominoTile.new(1, 2)
	var t4 = DominoTile.new(6, 6)
	
	test_place(t1, false)
	test_place(t2, false)
	test_place(t3, true)
	test_place(t4, false)
	
	print_chain()
	
func start_game():
	print("=== GAME START ===")
	
	chain_system.reset()
	tile_pool.generate_double_six()
	tile_pool.shuffle()
	
	var hand = tile_pool.draw(3)
	
	for t in hand:
		print("DRAW:", t.as_text())
