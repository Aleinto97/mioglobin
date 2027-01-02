cat > /tmp/unwrap.sh <<'XXX'
#!/bin/sh
# unwrap.sh FIELD...: takes the list with one in it away again from these parts of `page.Page` and `web.Web`, in the working folder.
F=$(grep -rlE "\[0\]" engine processes browser --include=*.blood)
for f in "$@"; do
  case $f in
    sheets|input|api) perl -pi -e "s/\\bweb\\.$f\\[0\\]/web.$f/g" $F; T=$(echo $f | perl -pe 's/^(.)/\U$1/'); perl -pi -e "s/^    pub $f: Vec<$T>/    pub $f: $T/; s/\\b$f: \\[$T\\.new\\(\\)\\]/$f: $T.new()/" engine/web/web.blood;;
    *) perl -pi -e "s/\\.$f\\[0\\]/.$f/g" $F; T=$(echo $f | perl -pe 's/^(.)/\U$1/'); [ $f = images ] && T=layout.Images; perl -pi -e "s/^    pub $f: Vec<\\Q$T\\E>/    pub $f: $T/; s/\\b$f: \\[(\\Q$T\\E\\.(?:new|blank)\\(\\))\\]/$f: \$1/" engine/page/page.blood;;
  esac
done
XXX
mkdir -p lab-out
n=10
try() { n=$((n + 1)); cp -r engine /tmp/e$n; cp -r processes /tmp/p$n; [ "$OLD" = 1 ] && perl -0pi -e 's/    let away = std\.mem\.take\(mut p\.near\.away\)\n(.*?)    p\.near\.away = move away\n/    let near = std.mem.replace(mut p.near, Near.new())\n    let place = near.seats[realm].place.to_u64()\n    p.fonts.put_down(mut near.files)\n    trade(mut p, mut near.away[place])\n    p.fonts.take_up(mut near.files)\n    p.near = move near\n/s' engine/page/near.blood; [ -n "$*" ] && sh /tmp/unwrap.sh "$@"; echo "VARIANT old=$OLD without $*"; timeout 400 blood check --all-errors 2>&1 | grep "rejected\|refused\|^ok" | cut -c1-200 | head -5; rm -rf engine processes; mv /tmp/e$n engine; mv /tmp/p$n processes; }
try sheets input agent opening images loader screen api
OLD=1 try sheets input agent opening images loader screen api
OLD= try api
OLD=1 try
