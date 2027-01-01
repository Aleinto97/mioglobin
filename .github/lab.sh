mkdir -p lab-out; export BLOOD_TEST_TIMEOUT_MS=300000; blood test engine/js/native_tests.blood 2>&1 | grep -v "^skipped" | tail -60
