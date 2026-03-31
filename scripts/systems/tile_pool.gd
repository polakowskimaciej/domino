class_name TilePool

var tiles: Array = []

func generate_double_six():
	tiles.clear()
	for i in range(7):
		for j in range(i, 7):
			tiles.append(DominoTile.new(i, j))


func shuffle():
	tiles.shuffle()


func draw(n: int) -> Array:
	var result: Array = []
	for i in range(n):
		if tiles.is_empty():
			break
		result.append(tiles.pop_back())
	return result


func is_empty() -> bool:
	return tiles.is_empty()
