mkdir -p lab-out
cp -r . /tmp/base
t() { name=$1; shift; rm -rf /tmp/w; cp -r /tmp/base /tmp/w; cd /tmp/w; sh patches/wrap.sh "$@"; case " $* " in *" api "*) patch -p1 -s < patches/apifix.patch || echo "PATCH FAILS";; esac; echo "VARIANT $name"; timeout 500 blood check --all-errors 2>&1 | grep "rejected\|refused\|^ok" | cut -c1-220 | head -6; }
t near near
t screen screen
t loader loader
t images images
t api api
t nearapi near api
