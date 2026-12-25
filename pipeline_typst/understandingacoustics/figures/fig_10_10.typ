// 图 10.10 归一化输入电抗 X/(ρc) 随 kL/π 变化：余切型实线分支与两条斜渐近虚线
#set page(width: 14cm, height: 7.64cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 953
#let H = 520
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

// 坐标映射：绘图区左 63，右 900；x 0..5；y -10..15（0 在 row 309，约 18.4 px/单位）
#let gx(x) = 63 + 167.4 * x
#let gy(y) = 309 - 18.4 * y

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴
  draw.line(P(63, 20), P(63, 500), stroke: 1.2pt + ink)
  draw.line(P(63, 500), P(900, 500), stroke: 1.2pt + ink)
  // x 刻度与标签 0..5
  for k in range(6) {
    let x = gx(k)
    draw.line(P(x, 500), P(x, 508), stroke: 1.1pt + ink)
    draw.content(P(x, 518), anchor: "center", text(size: 9pt)[#k])
  }
  // y 刻度与标签 -10..15 步长 5
  for v in (-10, -5, 0, 5, 10, 15) {
    let y = gy(v)
    draw.line(P(55, y), P(63, y), stroke: 1.1pt + ink)
    draw.content(P(48, y), anchor: "east", text(size: 9pt)[#v])
  }
  draw.content(P(480, 498), anchor: "center", text(size: 10pt)[$k L \/ pi$])
  draw.content(P(28, 260), anchor: "center", rotate(-90deg, reflow: true, text(size: 10pt)[输入电抗]))
  // 实线余切分支 y = cot(πx)，按 ±15 截断
  for seg in range(5) {
    let pts = ()
    for i in range(200) {
      let t = (i + 0.5) / 200
      let x = seg + t
      let y = 1 / calc.tan(calc.pi * x)
      if y > 15 { y = 15 }
      if y < -15 { y = -15 }
      pts.push(P(gx(x), gy(y)))
    }
    draw.line(..pts, stroke: 1.3pt + ink)
  }
  // 两条斜渐近线（虚线、点线），由原图量取
  let y1(x) = 1.98 * x + 0.32
  let y2(x) = 2.18 * x + 0.62
  draw.line(P(gx(0.45), gy(y1(0.45))), P(gx(5), gy(y1(5))), stroke: 1.3pt + ink, dash: "dashed")
  draw.line(P(gx(0.25), gy(y2(0.25))), P(gx(5), gy(y2(5))), stroke: 1.3pt + ink, dash: "dotted")
})
