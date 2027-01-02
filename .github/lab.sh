export BLOOD_TEST_TIMEOUT_MS=300000; blood check --all-errors 2>&1 | tail -30; blood test engine/paint engine/layout engine/dom engine/css 2>&1 | grep -v '^skipped\|pass cases\|native$' | tail -40
