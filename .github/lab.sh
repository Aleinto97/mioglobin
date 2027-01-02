mkdir -p lab-out
cp -r . /tmp/base
t() { name=$1; shift; rm -rf /tmp/w; cp -r /tmp/base /tmp/w; cd /tmp/w; for p in "$@"; do patch -p1 -s < patches/$p.patch || echo "PATCH FAILS $p"; done; echo "VARIANT $name"; timeout 500 blood check --all-errors 2>&1 | grep "rejected\|refused\|^ok" | cut -c1-220 | head -6; }
t dom dom
t gates gates
t arrays arrays
t around around
t select select
t base
