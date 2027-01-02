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
git config user.email a@b; git config user.name a
n=0
try() { n=$((n + 1)); cp -r engine /tmp/e$n; cp -r processes /tmp/p$n; sh /tmp/unwrap.sh "$@"; echo "VARIANT without $*"; timeout 400 blood check --all-errors 2>&1 | grep "rejected\|refused\|^ok" | cut -c1-200 | head -5; rm -rf engine processes; mv /tmp/e$n engine; mv /tmp/p$n processes; }
try sheets input agent opening
try sheets input agent opening images loader
try sheets input agent opening images loader screen
try images loader screen opening agent
try sheets input
