extends Node
class_name  TestBase

var failures := 0
var passes := 0

func assert_equal(actual, expected, label: String):
	if actual != expected:
		failures += 1
		print("FAIL: ", label, " | got = ", actual, " expected = ", expected)
	else:
		passes += 1
		print ("OK: ", label)

func assert_true(cond: bool, label: String):
	if not cond:
		failures += 1
		print("FAIL: ", label)
	else: 
		passes += 1
		print("OK: ", label)
		
func summary():
	print("---")
	print("PASSES: ", passes)
	print("FAILURES: ", failures)
	print("---")
