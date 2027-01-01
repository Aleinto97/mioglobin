mkdir -p lab-out; export BLOOD_TEST_TIMEOUT_MS=60000
cat >> engine/page/lab_tests.blood <<'EOF'

test "zz what comes between" {
    let l = played("<style>@keyframes x { to { opacity: .9 } } .a, .b { animation: x 50ms }</style><div id=box></div>")
    let _ = l.eval("""
        var starts = 0, over = 0, frames = 0, log = []
        const loop = () => { log.push('L'); if (over < 30 && frames++ < 60) for (let i = 0; i < 400; i++) requestAnimationFrame(i < 399 ? () => getComputedStyle(box).opacity : loop) }
        loop()
        for (let i = 0; i < 30; i++) {
          const e = document.createElement('p')
          e.style.animationDuration = 30 + i * 2.3 + 'ms'
          e.className = 'a'
          box.append(e)
          e.getAnimations()[0].finished.then(() => { log.push('f' + i); e.classList.remove('a') })
          e.addEventListener('animationstart', () => starts++)
          e.addEventListener('animationcancel', () => log.push('c' + i))
          e.addEventListener('animationend', () => { log.push('e' + i); e.classList.add('b'); over++ })
        }
        0
        """)
    l.run(900.0)
    let _ = dbg(l.eval("over + ' ' + starts"))
    for k in 0..6u64 { let _ = dbg(l.eval("log.slice(${k * 24}, ${k * 24 + 24}).join(' ')")) }
    assert false
}
EOF
awk '/^        \.EndMoves => \{$/ { print; print "            let _ = dbg(\"END since ${p.since - p.started} now ${p.now - p.started} ticked ${p.screen.ticked - p.started} css ${p.css.now} ordered ${p.screen.ordered} awaits ${p.awaits_orders()} news ${p.css.has_news()}\")"; next }
/^pub fn send_motion\(/ { print; print "    let _ = dbg(\"SEND first ${is_first} since ${p.since - p.started} css ${p.css.now}\")"; next } { print }' engine/web/motion.blood > /tmp/m.new
cp /tmp/m.new engine/web/motion.blood; sed -i 's/^fn Page\.awaits_orders/pub fn Page.awaits_orders/; ' engine/page/orders.blood; sed -i 's/^    ordered: bool = false/    pub ordered: bool = false/; s/^    ticked: /    pub ticked: /' engine/page/frame.blood
blood test "page.zz what comes between" 2>&1 | tee lab-out/a.txt | tail -250
