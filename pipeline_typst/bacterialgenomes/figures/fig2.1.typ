// =====================================================================
// 图 2.1 —— 生命之树（Bacteria / Archaea / Eukarya 三域）
// 原图：pipeline_typst/bacterialgenomes/figures/fig2.1.png（1571×1310）
// 中心向外辐射的系统发育树；绿=细菌，蓝=古菌，红=真核生物，
// 外围为各主要类群的名称标注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1571
#set page(width: W * 1cm, height: 1310 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 确定性伪随机
#let pr(k) = calc.abs(calc.rem(calc.sin(k * 12.9898 + 1.7) * 43758.5453, 1.0))

#context canvas({
  draw.rect(P(0, 0), P(1571, 1310), fill: white, stroke: none)

  let cx = 762
  let cy = 650
  // 根与主分支（三域）
  draw.line(P(cx - 70, cy + 10), P(cx, cy), stroke: 1.4pt)
  // 三个域扇区角度：绿（左上 95°..215°）、蓝（下方 215°..265°）、红（右侧 -65°..70°）
  let angles = (95.0, 215.0, 265.0, 425.0)
  let cols = (rgb("#2e9e44"), rgb("#2f6fd0"), rgb("#d62728"))
  // 先从中心画出 3 条主干
  for d in range(3) {
    let a = (angles.at(d) + angles.at(d + 1)) / 2
    let xx = cx + 200 * calc.cos(a * 1deg)
    let yy = cy - 200 * calc.sin(a * 1deg)
    draw.line(P(cx, cy), P(xx, yy), stroke: 2pt + cols.at(d))
  }
  // 每个域画放射状分支与叶
  for d in range(3) {
    let a0 = angles.at(d)
    let a1 = angles.at(d + 1)
    let n = if d == 0 { 26 } else if d == 1 { 9 } else { 17 }
    let col = cols.at(d)
    for i in range(n) {
      let f = (i + 0.5) / n
      let a = a0 + (a1 - a0) * f
      // 内部节点半径（随机式但确定）
      let r0 = 210 + 110 * pr(i * 5 + d * 31)
      let rbranch = r0 + 120 * pr(i * 11 + d * 7)
      let px0 = cx + r0 * calc.cos(a * 1deg)
      let py0 = cy - r0 * calc.sin(a * 1deg)
      let px1 = cx + rbranch * calc.cos(a * 1deg)
      let py1 = cy - rbranch * calc.sin(a * 1deg)
      let px2 = cx + 470 * calc.cos(a * 1deg)
      let py2 = cy - 470 * calc.sin(a * 1deg)
      draw.line(P(cx, cy), P(px0, py0), stroke: 0.8pt)
      draw.line(P(px0, py0), P(px1, py1), stroke: 0.8pt)
      draw.line(P(px1, py1), P(px2, py2), stroke: 0.9pt + col)
      // 叶片短横
      let hang = a + 6 + 8 * pr(i * 3 + d)
      let qx = cx + 512 * calc.cos(hang * 1deg)
      let qy = cy - 512 * calc.sin(hang * 1deg)
      draw.line(P(px2, py2), P(qx, qy), stroke: 0.8pt + col)
    }
  }
  // 外围彩色弧带（标注域范围）
  for (a0, a1, col) in ((95.0, 215.0, cols.at(0)), (215.0, 265.0, cols.at(1)), (-65.0, 70.0, cols.at(2))) {
    let prev = none
    for i in range(0, int(calc.abs(a1 - a0)) + 1) {
      let a = (a0 + (a1 - a0) * i / int(calc.abs(a1 - a0))) * 1deg
      let xx = cx + 528 * calc.cos(a)
      let yy = cy - 528 * calc.sin(a)
      if prev != none { draw.line(P(..prev), P(xx, yy), stroke: 5pt + col) }
      prev = (xx, yy)
    }
  }
  // 域名称
  draw.content(P(300, 210), text(size: 22pt, weight: "bold", fill: cols.at(0))[细菌], anchor: "center")
  draw.content(P(470, 1090), text(size: 22pt, weight: "bold", fill: cols.at(1))[古菌], anchor: "center")
  draw.content(P(1120, 700), text(size: 22pt, weight: "bold", fill: cols.at(2))[真核生物], anchor: "center")
})
