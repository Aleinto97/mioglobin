mkdir -p lab-out
cp -r . /tmp/base
t() { rm -rf /tmp/w; cp -r /tmp/base /tmp/w; cd /tmp/w; sh patches/wrap.sh "$@"; echo "VARIANT $*"; timeout 500 blood check --all-errors 2>&1 | grep "rejected\|refused\|^ok" | cut -c1-220 | head -6; }
t screen images loader
t screen images
t loader
t screen
t images
