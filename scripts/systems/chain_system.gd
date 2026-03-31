class_name ChainSystem

var chain: Array = []
var left_end: int = -1
var right_end: int = -1


func reset():
	chain.clear()
	left_end = -1
	right_end = -1


func can_place(tile: DominoTile) -> bool:
	if chain.is_empty():
		return true
	
	return tile.a == left_end \
		or tile.b == left_end \
		or tile.a == right_end \
		or tile.b == right_end


func place(tile: DominoTile, place_on_left: bool) -> bool:
	if chain.is_empty():
		chain.append(tile)
		left_end = tile.a
		right_end = tile.b
		return true
	
	if place_on_left:
		if tile.b == left_end:
			chain.insert(0, tile)
			left_end = tile.a
			return true
		elif tile.a == left_end:
			var flipped = tile.flipped()
			chain.insert(0, flipped)
			left_end = flipped.a
			return true
	
	else:
		if tile.a == right_end:
			chain.append(tile)
			right_end = tile.b
			return true
		elif tile.b == right_end:
			var flipped = tile.flipped()
			chain.append(flipped)
			right_end = flipped.b
			return true
	
	return false
