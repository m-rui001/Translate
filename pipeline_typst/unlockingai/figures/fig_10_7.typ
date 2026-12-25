// =====================================================================
// 图 10.7  仓库/室内平面图：网格化自由空间、障碍物与定位圆点
// 原图：fig_10_7.png（469×364 px）。浅橙主区 + 浅青右区，细点线网格，
// 绿色/蓝灰大圆为锚点或区域标记，红框粉底矩形为障碍物。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12.5
#let u = W / 469
#let H = 364
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let blue = rgb("#4a6fa5")
#let peach = rgb("#fbe6d8")
#let cyan = rgb("#d6ece8")
#let green-c = rgb("#cde5cd")
#let blue-c = rgb("#b9c8d8")
#let obs-fill = rgb("#f7c6c6")
#let obs-stroke = rgb("#a13a3a")

#canvas({
  draw.rect(P(0, 0), P(469, 364), fill: white, stroke: none)
  // 外框
  draw.rect(P(4, 4), P(465, 360), fill: none, stroke: 2.2pt + blue)
  // 主区域与右区
  draw.rect(P(10, 12), P(345, 353), fill: peach, stroke: none)
  draw.rect(P(352, 12), P(458, 353), fill: cyan, stroke: none)
  // 网格点线
  for i in range(0, 15) {
    let x = 10 + i * 24
    if x <= 458 {
      draw.line(P(x, 12), P(x, 353), stroke: (paint: rgb("#e07b5a"), thickness: 0.4pt, dash: ("dot", 0.8pt, 2.4pt)))
    }
  }
  for j in range(0, 15) {
    let y = 12 + j * 24
    if y <= 353 {
      draw.line(P(10, y), P(458, y), stroke: (paint: rgb("#e07b5a"), thickness: 0.4pt, dash: ("dot", 0.8pt, 2.4pt)))
    }
  }
  // 网格编号小字（顶部与左侧）
  for i in range(0, 15) {
    let x = 22 + i * 24
    if x < 340 {
      draw.content(P(x, 20), text(size: 4.5pt, fill: luma(80))[#("A" + str(i))], anchor: "center")
    }
  }
  for j in range(0, 14) {
    let y = 44 + j * 24
    if y < 345 {
      draw.content(P(18, y), text(size: 4.5pt, fill: luma(80))[#str(j + 1)], anchor: "center")
    }
  }
  // 锚点圆（绿 / 蓝灰）
  let circle(x, y, fill, stroke) = draw.circle(P(x, y), radius: 15 * u, fill: fill, stroke: 1pt + stroke)
  circle(52, 34, green-c, rgb("#6a9a6a"))
  circle(254, 34, green-c, rgb("#6a9a6a"))
  circle(46, 342, green-c, rgb("#6a9a6a"))
  circle(470 - 0, 40, blue-c, rgb("#5a7a9a"))
  circle(265, 342, blue-c, rgb("#5a7a9a"))
  circle(462, 342, blue-c, rgb("#5a7a9a"))
  // 障碍物：轴对齐矩形
  let ob(x1, y1, x2, y2) = draw.rect(P(x1, y1), P(x2, y2), fill: obs-fill, stroke: 2pt + obs-stroke)
  ob(120, 62, 146, 114)
  ob(186, 76, 256, 112)
  ob(170, 252, 233, 284)
  ob(436, 152, 466, 216)
  // 倾斜障碍物（左下）
  let rot-ob(cx, cy, w, h, rot) = {
    let pts = ((-w / 2, -h / 2), (w / 2, -h / 2), (w / 2, h / 2), (-w / 2, h / 2))
    let c = calc.cos(rot); let s = calc.sin(rot)
    let tp = pts.map(p => (cx + p.at(0) * c - p.at(1) * s, cy + p.at(0) * s + p.at(1) * c))
    draw.line(..tp.map(p => P(p.at(0), p.at(1))), close: true, fill: obs-fill, stroke: 2pt + obs-stroke)
  }
  rot-ob(58, 202, 70, 36, 0.72)
})
