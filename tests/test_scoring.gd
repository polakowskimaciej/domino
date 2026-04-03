extends TestBase

var scoring := ScoringSystem.new()

func _ready():
	print("=== SCORING TESTS ===")
	
	run_safe(test_exact_score)
	run_safe(test_double_score)
	run_safe(test_near_miss)
	run_safe(test_zero_cases)
	summary()
	print("=== DONE ===")

func run_safe(fn):
	fn.call()

func test_exact_score():
	var r = scoring.calculate(2,3)
	assert_equal(r.score, 5, "2+3=5 score")
	assert_equal(r.is_scoring, true, "2+3 scoring flag")
	
func test_double_score():
	var r = scoring.calculate(5, 5)
	assert_equal(r.score, 20, "double 5|5")
	assert_equal(r.is_double, true, "double flag")

func test_near_miss():
	var r1 = scoring.calculate(2, 4)
	assert_equal(r1.score, 1, "near miss -1")
	
	var r2 = scoring.calculate(3, 1)
	assert_equal(r2.score, 1, "near miss +1")

func test_zero_cases():
	var r1 = scoring.calculate(0, 5)
	assert_equal(r1.score, 5, "0+5 scoring")
	
	var r2 = scoring.calculate(0,0)
	assert_equal(r2.score, 0, "0+0 score zero")
	assert_equal(r2.is_scoring, true, "0+0 is scoring")
	assert_equal(r2.is_double, true, " 0+0 double flag")
	
	var r3 = scoring.calculate(0,1)
	assert_equal(r3.score, 1, "0+1 near miss")
