extends Node

var chain_system := ChainSystem.new()
var tile_pool := TilePool.new()
var DEBUG_MODE := true
var scoring_system := ScoringSystem.new()

func _ready():
	if DEBUG_MODE:
		run_test_sequence()
		return
	else:
		start_game()


func test_place(tile: DominoTile, left: bool):
	var success = chain_system.place(tile, left)
	print("Place ", tile, " left=", left, " -> ", success)
	
	if success:
		var score_data = scoring_system.calculate(
			chain_system.left_end,
			chain_system.right_end
		)
		
		print_score(score_data)

func print_chain():
	var result = []
	for t in chain_system.chain:
		result.append(t.as_text())
	
	print("CHAIN: ", result)
	print("LEFT: ", chain_system.left_end, " RIGHT: ", chain_system.right_end)
	
func print_score(data: Dictionary):
	if data.is_scoring:
		print("SCORE:", data.score)
	elif data.is_near:
		print("NEAR +1")
	else: 
		print("NO SCORE")
		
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
