B="blood build hemo.main --lto thin -o /tmp/hemo"; df -h . | tail -1; time timeout 300 $B 2>&1 | tail -12; echo "== v2"; cp patches/child.v2 processes/child.blood; time timeout 300 $B 2>&1 | tail -12
