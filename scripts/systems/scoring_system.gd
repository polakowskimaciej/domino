class_name ScoringSystem

func calculate(left: int, right: int) -> Dictionary:
	var sum = left + right
	
	var result = {
		"score": 0,
		"is_scoring": false,
		"is_near": false,
		"is_double": false
	}
	# detect double
	if left == right:
		result.is_double = true

	# main scoring rule
	if sum % 5 == 0:
		result.is_scoring = true
		result.score = sum
		if result.is_double:
			result.score *= 2
	# near miss
	elif sum % 5 == 1 or sum % 5 == 4:
		result.is_near = true
		result.score = 1
	return result
