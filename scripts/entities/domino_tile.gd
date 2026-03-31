class_name DominoTile

var a: int
var b: int

func _init(_a: int, _b: int):
	a = _a
	b = _b

func flipped() -> DominoTile:
	return DominoTile.new(b, a)

func as_text() -> String:
	return str(a) + "|" + str(b)
	
	
func _to_string() -> String:
	return "%d|%d" % [a,b]
