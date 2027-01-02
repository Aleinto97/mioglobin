blood check --all-errors 2>&1 | tail -5; blood test engine/layout engine/js 2>&1 | grep -v "^  pass\|^layout\.\|^js\." | tail -40
