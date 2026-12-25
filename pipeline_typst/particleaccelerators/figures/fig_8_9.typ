// 图 8.9  |x|、|y|（或 √(βε)）随 s 的变化：红色椭圆环区段 + 蓝色点线晶格
// 原图 1064×752 px，单面板 gnuplot 图
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 9.9cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt)
#let W = 1064
#let H = 752
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#222222")
#let red = rgb("#c02020")
#let blue = rgb("#1a3fc0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 105
  let x1 = 950
  let y0 = 45
  let y1 = 640
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: blk, thickness: 0.8pt), fill: none)
  let xm(s) = x0 + s / 40 * (x1 - x0)
  let ym(v) = y1 - v / 0.05 * (y1 - y0)
  for i in (0, 5, 10, 15, 20, 25, 30, 35, 40) {
    draw.line(P(xm(i), y1), P(xm(i), y1 + 8), stroke: 0.7pt)
    draw.content(P(xm(i), y1 + 22), anchor: "center", text(size: 9pt)[#i])
  }
  for i in range(0, 6) {
    let v = i * 0.01
    draw.line(P(x0, ym(v)), P(x0 - 8, ym(v)), stroke: 0.7pt)
    draw.content(P(x0 - 12, ym(v)), anchor: "east", text(size: 9pt)[#calc.round(v, digits: 2)])
  }
  // 红色竖直椭圆带（4 个偶极子）与蓝色点线晶格
  for k in range(0, 4) {
    let a = 1.5 + k * 9.5
    let b = a + 4.0
    draw.line(..range(0, 41).map(i => {
      let t = 2 * calc.pi * i / 40
      P(xm((a + b) / 2 + (b - a) / 2 * calc.cos(t)), ym(0.035 + 0.035 * calc.sin(t)))
    }), stroke: (paint: red, thickness: 1.2pt))
    draw.line(P(xm(a), y0), P(xm(a), y1), stroke: (paint: red, thickness: 0.8pt, dash: "dashed"))
    draw.line(P(xm(b), y0), P(xm(b), y1), stroke: (paint: red, thickness: 0.8pt, dash: "dashed"))
  }
  // 蓝色点线包络（两个分支）
  for sgn in (-1, 1) {
    let pts = range(0, 300).map(i => {
      let s = i / 299 * 39
      let inDip = calc.rem(s - 1.5, 9.5) < 4.0
      let v = if inDip { 0.03 + 0.012 * calc.sin(s * 1.2 + sgn) } else { 0.012 + 0.004 * calc.sin(s * 2 + sgn) }
      P(xm(s), ym(calc.abs(v)))
    })
    draw.line(..pts, stroke: (paint: blue, thickness: 0.8pt, dash: "dotted"))
  }
  draw.content(P(527, 700), anchor: "center", text(size: 12pt)[$s$ (m)])
  draw.content(P(38, 340), anchor: "center", rotate(-90deg, reflow: true, text(size: 12pt)[$abs(x), abs(y)$ (m)]))
  draw.content(P(520, 24), anchor: "center", text(size: 9pt)[Zgoubi: Spop  13-10-2023])
})
