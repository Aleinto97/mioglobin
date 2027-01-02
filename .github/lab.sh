blood check --all-errors 2>&1 | tail -5; blood test engine/js/native_tests.blood --timeout 300 2>&1 | grep -v "^  pass\|^[a-z]*\.[a-z]" | tail -40
