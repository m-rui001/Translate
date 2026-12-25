// 图 8.56  不同色散/步长条件下 |S_z| 随圈数的线性漂移：三条直线（陡、中、平）
// 原图 1064×757 px，单面板 gnuplot 图
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 9.96cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt)
#let W = 1064
#let H = 757
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#222222")
#let blue = rgb("#1a3fc0")
#let red = rgb("#c02020")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 105
  let x1 = 950
  let y0 = 45
  let y1 = 650
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: blk, thickness: 0.8pt), fill: none)
  let xm(t) = x0 + t / 6400 * (x1 - x0)
  let ym(v) = y1 - (v - 1.0) / 0.021 * (y1 - y0)
  for i in range(0, 7) {
    draw.line(P(xm(i * 1000), y1), P(xm(i * 1000), y1 + 8), stroke: 0.7pt)
    draw.content(P(xm(i * 1000), y1 + 22), anchor: "center", text(size: 10pt)[#(i * 1000)])
  }
  for i in range(0, 12) {
    let v = 1.0 + i * 0.002
    draw.line(P(x0, ym(v)), P(x0 - 8, ym(v)), stroke: 0.7pt)
    draw.content(P(x0 - 12, ym(v)), anchor: "east", text(size: 9pt)[#calc.round(v, digits: 3)])
  }
  // 三条直线：4 cm、2 cm、1 cm 步长对应的不同斜率
  draw.line(P(xm(0), ym(1.0)), P(xm(6400), ym(1.02)), stroke: (paint: red, thickness: 0.9pt))
  draw.line(P(xm(0), ym(1.0)), P(xm(6400), ym(1.0023)), stroke: (paint: blue, thickness: 0.9pt))
  draw.line(P(xm(0), ym(1.0)), P(xm(6400), ym(1.00025)), stroke: (paint: blk, thickness: 0.9pt))
  // 标注
  draw.content(P(xm(4700), ym(1.0165)), anchor: "center", text(size: 9pt)[4 cm])
  draw.content(P(xm(5600), ym(1.0045)), anchor: "center", text(size: 9pt)[2 cm])
  draw.content(P(xm(4700), ym(1.0010)), anchor: "center", text(size: 9pt)[1 cm])
  draw.content(P(527, 700), anchor: "center", text(size: 12pt)[圈数])
  draw.content(P(38, 340), anchor: "center", rotate(-90deg, reflow: true, text(size: 12pt)[$abs(S_z)$]))
  draw.content(P(520, 24), anchor: "center", text(size: 9pt)[Zgoubi: Spop  13-10-2023])
})
