mkdir -p lab-out; export BLOOD_TEST_TIMEOUT_MS=60000
for i in 1 2 3 4 5 6; do blood test "page.nothing comes between the promise of an animation that is over and its event, also when a script saw the end in the middle of a frame" 2>&1 | tail -6; done
blood test engine/page/lab_tests.blood 2>&1 | tail -40
