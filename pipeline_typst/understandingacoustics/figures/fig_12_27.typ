// 图 12.27 N=5 离散线列阵：分子 sin(5x) 与分母 sin(x) 及归一化指向性 |sin5x/(5sinx)|
#set page(width: 14cm, height: 13.63cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1117
#let H = 1088
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 上图坐标：x -5..5（左 72，右 1035）；y -5..5（底 475，顶 45）
#let gx1(x) = 72 + (1035 - 72) * (x + 5) / 10
#let gy1(y) = 260 - (475 - 45) * y / 10
// 下图坐标：x -5..5（左 88，右 990）；y 0..1（底 1020，顶 555）
#let gx2(x) = 88 + (990 - 88) * (x + 5) / 10
#let gy2(y) = 1020 - (1020 - 555) * y

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 上图 =====
  // 标题、网格、坐标轴
  draw.content(P(555, 18), anchor: "center", text(size: 12pt)[N = 5 的离散线列阵])
  for k in range(-5, 6) {
    draw.line(P(gx1(-5), gy1(k)), P(gx1(5), gy1(k)), stroke: 0.4pt + luma(170))
  }
  for k in (-4, -3, -2, -1, 0, 1, 2, 3, 4) {
    draw.line(P(gx1(k), gy1(-5)), P(gx1(k), gy1(5)), stroke: 0.4pt + luma(190))
  }
  draw.line(P(gx1(-5), gy1(-5)), P(gx1(5), gy1(-5)), stroke: 1.2pt + ink)
  draw.line(P(gx1(-5), gy1(-5)), P(gx1(-5), gy1(5)), stroke: 1.2pt + ink)
  for k in range(-5, 6) {
    draw.line(P(gx1(k), gy1(-5)), P(gx1(k), gy1(-5) + 7), stroke: 0.9pt + ink)
    draw.content(P(gx1(k), gy1(-5) + 20), anchor: "center", text(size: 9pt)[#(if k < 0 { "−" + str(-k) } else { str(k) })])
  }
  for k in range(-5, 6) {
    draw.line(P(gx1(-5), gy1(k)), P(gx1(-5) + 7, gy1(k)), stroke: 0.9pt + ink)
    draw.content(P(gx1(-5) - 8, gy1(k)), anchor: "east", text(size: 9pt)[#(if k < 0 { "−" + str(-k) } else { str(k) })])
  }
  draw.content(P(26, 260), anchor: "center", rotate(-90deg, reflow: true, text(size: 9pt)[分子（实线）或分母（虚线）]))
  draw.content(P(555, 505), anchor: "center", text(size: 10pt)[$(k d \/ 2) sin(theta)$])
  // 实线 sin(5x) 与虚线 5 sin(x)
  let s1 = range(600).map(i => {
    let x = -5 + 10 * i / 599
    P(gx1(x), gy1(calc.sin(5 * x)))
  })
  draw.line(..s1, stroke: 1.3pt + ink)
  let s2 = range(600).map(i => {
    let x = -5 + 10 * i / 599
    P(gx1(x), gy1(5 * calc.sin(x)))
  })
  draw.line(..s2, stroke: 1.3pt + ink, dash: "dashed")
  // ===== 下图 =====
  for k in range(0, 11) {
    draw.line(P(gx2(-5), gy2(k * 0.1)), P(gx2(5), gy2(k * 0.1)), stroke: 0.4pt + luma(180))
  }
  draw.line(P(gx2(-5), gy2(0)), P(gx2(5), gy2(0)), stroke: 1.2pt + ink)
  draw.line(P(gx2(-5), gy2(0)), P(gx2(-5), gy2(1)), stroke: 1.2pt + ink)
  for k in range(-5, 6) {
    draw.line(P(gx2(k), gy2(0)), P(gx2(k), gy2(0) + 7), stroke: 0.9pt + ink)
    draw.content(P(gx2(k), gy2(0) + 20), anchor: "center", text(size: 9pt)[#(if k < 0 { "−" + str(-k) } else { str(k) })])
  }
  for k in range(0, 11) {
    draw.line(P(gx2(-5), gy2(k * 0.1)), P(gx2(-5) + 7, gy2(k * 0.1)), stroke: 0.9pt + ink)
    draw.content(P(gx2(-5) - 8, gy2(k * 0.1)), anchor: "east", text(size: 9pt)[#(k * 0.1)])
  }
  draw.content(P(34, 787), anchor: "center", rotate(-90deg, reflow: true, text(size: 9pt)[指向性 $|H(theta)|$]))
  draw.content(P(540, 1058), anchor: "center", text(size: 10pt)[$(k d \/ 2) sin(theta)$])
  // 指向性 |sin(5x)/(5 sin x)|
  let hh = range(1200).map(i => {
    let x = -5 + 10 * i / 1199
    let den = 5 * calc.sin(x)
    let val = if calc.abs(den) < 1e-6 { 1 } else { calc.abs(calc.sin(5 * x) / den) }
    P(gx2(x), gy2(val))
  })
  draw.line(..hh, stroke: 1.3pt + ink)
})
