// 图 10.20 号筒与直管辐射功率比随归一化频率 f/f_co 变化
#set page(width: 14cm, height: 8.86cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 842
#let H = 533
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 坐标映射：x 0..5，y 0..2；左 114，右 742；底 460，顶 22
#let gx(x) = 114 + (742 - 114) * x / 5
#let gy(y) = 460 - (460 - 22) * y / 2

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 水平网格线
  for k in range(1, 10) {
    let y = gy(k * 0.2)
    draw.line(P(114, y), P(742, y), stroke: 0.5pt + luma(160))
  }
  // 坐标轴
  draw.line(P(114, 460), P(742, 460), stroke: 1.2pt + ink)
  draw.line(P(114, 22), P(114, 460), stroke: 1.2pt + ink)
  // x 刻度 0..5
  for k in range(6) {
    let x = gx(k)
    draw.line(P(x, 460), P(x, 454), stroke: 1.1pt + ink)
    draw.content(P(x, 482), anchor: "center", text(size: 10pt)[#k])
  }
  // y 刻度 0..2 步长 0.2
  for k in range(11) {
    let y = gy(k * 0.2)
    draw.line(P(114, y), P(120, y), stroke: 1.1pt + ink)
    draw.content(P(102, y), anchor: "east", text(size: 9.5pt)[#(k * 0.2)])
  }
  draw.content(P(430, 510), anchor: "center", text(size: 11pt)[$f \/ f_("co")$])
  draw.content(P(34, 240), anchor: "center", rotate(-90deg, reflow: true, text(size: 11pt)[$Pi_("horn") \/ Pi_("duct")$]))
  // 实线：sqrt(1 - 1/x²)，x 从 1 起
  let pts1 = ()
  for i in range(200) {
    let x = 1 + 4 * i / 199
    pts1.push(P(gx(x), gy(calc.sqrt(1 - 1 / (x * x)))))
  }
  draw.line(..pts1, stroke: 1.5pt + ink)
  // 虚线：1 / sqrt(1 - 1/x²)，y 截断到 2.0
  let pts2 = ()
  for i in range(200) {
    let x = 1.03 + 3.97 * i / 199
    let y = 1 / calc.sqrt(1 - 1 / (x * x))
    if y > 2.0 { y = 2.0 }
    pts2.push(P(gx(x), gy(y)))
  }
  draw.line(..pts2, stroke: 1.4pt + ink, dash: "dashed")
})
