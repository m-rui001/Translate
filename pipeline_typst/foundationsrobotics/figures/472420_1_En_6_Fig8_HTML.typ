// 图 6.8  正态分布（3σ 经验法则）
// 原图 1063×387
#import "_kit.typ": *
#fig(1063, 387, wcm: 14, h => {
  let (P, rect, txt, ln, curve, pl) = (h.P, h.rect, h.txt, h.ln, h.curve, h.pl)
  let mx = 531.5
  let sd = 118
  let base = 340
  // 各区间填色（由深到浅）
  let cols = (rgb("#b9b5d6"), rgb("#8f8bc0"), rgb("#5d5a9e"), rgb("#5d5a9e"), rgb("#8f8bc0"), rgb("#b9b5d6"))
  for k in range(-3, 3) {
    let x0 = mx + k * sd
    let x1 = mx + (k + 1) * sd
    // 用密集曲线点构造填充多边形
    let pts = ((x0, base),)
    for i in range(0, 21) {
      let x = x0 + (x1 - x0) * i / 20
      let z = (x - mx) / sd
      let y = base - 322 * calc.exp(-0.5 * z * z)
      pts.push((x, y))
    }
    pts.push((x1, base))
    pl(pts, fill: cols.at(k + 3), stroke: none, close: true)
  }
  // 钟形曲线
  let cpts = ()
  for i in range(0, 101) {
    let x = 6 + i * 10.5
    let z = (x - mx) / sd
    cpts.push((x, base - 322 * calc.exp(-0.5 * z * z)))
  }
  curve(cpts, stroke: st(ink, 1.4pt))
  // 分隔竖线
  for k in range(-3, 4) {
    let x = mx + k * sd
    let y = base - 322 * calc.exp(-0.5 * k * k)
    ln((x, y), (x, base), stroke: st(ink, 1.6pt))
  }
  // 百分比标注
  txt(mx - 0.5 * sd, 196, [34.13%], size: 11pt)
  txt(mx + 0.5 * sd, 196, [34.13%], size: 11pt)
  txt(mx - 1.5 * sd, 240, [13.59%], size: 11pt)
  txt(mx + 1.5 * sd, 240, [13.59%], size: 11pt)
  txt(mx - 2.5 * sd, 286, [2.14%], size: 11pt)
  txt(mx + 2.5 * sd, 286, [2.14%], size: 11pt)
  // 横轴标签
  for k in range(-3, 4) {
    let x = mx + k * sd
    if k == 0 {
      txt(x, 366, [$mu$], size: 11pt)
    } else if k < 0 {
      txt(x, 366, [$-#(-k) sigma$], size: 11pt)
    } else {
      txt(x, 366, [$+#k sigma$], size: 11pt)
    }
  }
})
