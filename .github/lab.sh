mkdir -p lab-out; export BLOOD_TEST_TIMEOUT_MS=300000; timeout 2400 blood test engine/js engine/web 2>&1 | grep -v '^skipped' | tee lab-out/test.txt | grep -v 'pass cases\|(depth' | tail -100
