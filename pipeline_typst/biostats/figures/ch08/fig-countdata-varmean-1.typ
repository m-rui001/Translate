// 计数数据的均值–方差关系（六边形分箱密度图，手写 CeTZ 近似）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 10cm, height: 10cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 10.0 / 480
// 数据坐标：x = log(mean) ∈ [-3, 12]；y = log(var) ∈ [-3, 21]
#let X(v) = 190 + v * 18.75
#let Y(v) = 338 - v * 16.0
#context canvas({
  bg(u, 480, 480)
  gpanel(u, 148, 12, 394, 406, gx: (157, 188, 220, 251, 283, 315, 347, 378), gy: (21, 60, 100, 140, 179, 219, 258, 298, 337, 376))
  gaxis(u, 148, 12, 394, 406,
    xticks: ((190, "0"), (265, "4"), (340, "8"), (415, "12")),
    yticks: ((338, "0"), (258, "5"), (178, "10"), (98, "15"), (18, "20")),
    xlab: "log(mean)", ylab: "log(var)", xoff: 14, yoff: 8, xlab-off: 38, ylab-off: 42, tick: 9pt, lab: 12pt)
  // 六边形分箱：沿 log(var)≈1.4*log(mean)+2.2 的对角带分布
  let r = 5.6
  let dx = r * 1.732; let dy = r * 1.5
  for i in range(-2, 34) {
    for j in range(0, 38) {
      let cx = 146 + i * dx + (if calc.rem(j, 2) == 1 { dx / 2 } else { 0 })
      let cy = 12 + j * dy
      if cx > 394 or cy > 406 { continue }
      let xd = (cx - 190) / 18.75
      let yd = (338 - cy) / 16.0
      let mu = 1.25 * xd + 1.3
      let sd = 2.45 + 0.06 * calc.max(xd, 0)
      let w = calc.exp(-((yd - mu) * (yd - mu)) / (2 * sd * sd))
      if w > 0.10 and xd > -1.6 and xd < 11.0 and yd < 20.0 {
        let t = calc.min(1, w / 0.85)
        // 低密度边缘→浅蓝，中高密度→深海军蓝，核心处略偏钢蓝
        let col = if t > 0.82 { rgb("#3C79B0") } else if t > 0.35 { rgb("#1B3555") } else { rgb("#8AB8D8") }
        dot(u, cx, cy, r: 5.2, fill: col)
      }
    }
  }
  // 两条参考线：红=方差随均值平方增长（斜率 2）；绿=泊松方差=均值（斜率 1）
  ln(u, X(-1.9), Y(-4.0), X(9.6), Y(20.0), stroke: 1.5pt + rgb("#E41A1C"))
  ln(u, X(-2.2), Y(-2.0), X(11.2), Y(12.8), stroke: 1.3pt + rgb("#39A33A"))
})
