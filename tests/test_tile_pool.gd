extends TestBase
var pool = TilePool.new()

func _ready():
	print("=== TILE POOL TESTS ===")
	
	test_count()
	test_uniqueness()
	test_all_tiles_present()
	test_draw()
	summary()
	print("=== DONE ===")
	
func test_count():
	pool.generate_double_six()
	
	assert_true(pool.tiles.size() == 28, "tile count = 28")
	
func test_uniqueness():
	pool.generate_double_six()
	
	var seen := {}
	
	for t in pool.tiles:
		var key = str(t.a) + "|" + str(t.b)
		
		if seen.has(key):
			assert_true(false, "duplicate tile " + key)
			return
		seen[key] = true
		
	assert_true(true, "no duplicates")

func test_all_tiles_present():
	pool.generate_double_six()
	
	var expected := {}
	
	for i in range(7):
		for j in range(i, 7):
			expected[str(i) + "|" + str(j)] = true
	for t in pool.tiles:
		var key = str(t.a) + "|" + str(t.b)
		
		if not expected.has(key):
			assert_true(false, "unexpected tile " + key)
			return
		
		expected.erase(key)
		
	if expected.size() > 0:
		assert_true(false, "missing tiles: " + str(expected.keys()))
	else:
		assert_true(true, "all tiles present")
		
func test_draw():
	pool.generate_double_six()
	
	var drawn = pool.draw(5)
	
	assert_true(drawn.size() == 5, "draw returns correct count")
	assert_true(pool.tiles.size() == 23, "pool reduced correctly")
