#!/bin/sh
# This browser comes from Hemoglobin and has a name of its own. This gives it to whatever comes from there: run it after each merge, as often as you like.
# The name of the package stays, `hemo`, and so does that of the object that our own pages have, so that a merge finds the same lines.
set -e
cd "$(dirname "$0")/.."
git ls-files '*.blood' docs/agents.md | grep -v -e '^site/' -e '^cocoa/' -e '^user32/' -e '^packaging/' > /tmp/mio-files
# Its addresses first, then the name wherever somebody can read it.
xargs sed -i -E \
    -e 's|https://hemoglobin\.io/|https://github.com/Aleinto97/mioglobin|g' \
    -e 's|https://github\.com/G-man3207/Hemoglobin|https://github.com/Aleinto97/mioglobin|g' \
    -e 's/Hemoglobin/Mioglobin/g' -e 's/hemoglobin/mioglobin/g' < /tmp/mio-files
# The program: in what it says, in the names of its files and folders, and in the first of its arguments. Not in comments, nor where it is the name of the package. Addresses like `hemo:plugin` stay, and so does what the script behind that object is called.
grep -v -e '^package.blood$' -e '^engine/web/script/hemo.blood$' -e '^engine/web/parts.blood$' -e '^engine/web/script_tests.blood$' /tmp/mio-files | xargs sed -i -E \
    -e '/^ *\/\//b' -e '/^namespace /b' -e '/typeof hemo/b' -e '/starts_with."hemo:"/b' -e '/part_value.mut p, "hemo"/b' -e '/[.]Told => "hemo"/b' \
    -e 's/(^|[^A-Za-z0-9_.$@-])hemo($|[^A-Za-z0-9_.:]|:[^a-z])/\1mio\2/g'
rm /tmp/mio-files
# One letter less in a text of which a test looks at the beginning.
sed -i 's/sent\[24\.\.44\], "new: ID=mio-\${w\.id}"\[\.\.20\]/sent[24..43], "new: ID=mio-${w.id}"[..19]/' window/window_tests.blood
# The first line of what is kept on the disk has to be as long as before.
sed -i -E 's/"What Mioglobin keeps, version ([0-9]+) {8}"/"What Mioglobin keeps, version \1         "/' net/boxes.blood net/state_tests.blood
# The examples for plugins are where they come from.
sed -i 's|/Mioglobin/HEAD/plugin/examples/|/Hemoglobin/HEAD/plugin/examples/|' plugin/examples_tests.blood
