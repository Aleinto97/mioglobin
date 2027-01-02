export BLOOD_TEST_TIMEOUT_MS=300000; blood check --all-errors 2>&1 | tail -30; blood test engine/layout engine/font engine/page 2>&1 | grep -v '^skipped\|pass cases\|native$' | tail -60
