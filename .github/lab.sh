mkdir -p lab-out; export BLOOD_TEST_TIMEOUT_MS=120000; blood test engine/page engine/dom engine/html engine/css engine/layout 2>&1 | grep -v '^skipped' | tee lab-out/test.txt | tail -200
