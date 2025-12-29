{
	test_ok = 1
	expected_status = ""
	expected_result = ""
	delete arguments
	i = 0

	for (c = 1; c <= NF; c++) {
		if (c > 0 && $(c-1) == "=") {
			expected_result = $(c)
		} else if (c > 0 && $(c-1) == "?") {
			expected_status = $(c)
		} else if ($(c) != "=" && $(c) != "?") {
			arguments[i++] = $(c)
		}
	}

	args = concat(arguments)
	tmp_file = "/tmp/vecopea." NR ".txt"

	actual_status = system(prog args " >" tmp_file)
	ok = getline actual_result <tmp_file
	if (!ok) {
		test_ok = 0
		print "retrieval of result for line nr", NR, "failed:", $0
	}
	if (expected_status && actual_status != expected_status) {
		test_ok = 0
		print prog args, "expected status", expected_status, "got", actual_status
	}
	if (expected_result && actual_result != expected_result) {
		test_ok = 0
		print prog args, "expected result", expected_result, "got", actual_result
	}

	results[NR] = test_ok
}

END {
	ok = 0
	err = 0
	for (t in results) {
		if (results[t] && output == "verbose") {
			print t, "ok"
			ok++
		} else if (output == "verbose") {
			print t, "err"
			err++
		}
	}
	if (output == "verbose" || output == "stats") {
		print "total", ok, "ok;", err, "err"
	}
}

function concat(array) {
	n = 0
	for (e in array) {
		n++
	}
	result = ""
	for (i = 0; i < n; i++) {
		result = result " " array[i]
	}
	return result
}
