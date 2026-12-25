// 图 8.30  周期晶格光学函数：βx、βy、Dx、Dy 随 s 变化
// 原图 1063×748 px，matplotlib 风格四曲线图
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14.5cm, height: 10.2cm, margin: 0pt)
#set text(font: ("DejaVu Sans", "Noto Sans SC"), size: 9pt)
#let W = 1063
#let H = 748
#let u = 14.5 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#111111")
#let red = rgb("#c02020")
#let blue = rgb("#2040c0")
#let cyan = rgb("#20b0c0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 80
  let x1 = 1030
  let y0 = 40
  let y1 = 650
  // 左轴 β 0..10，右轴 D 0..2（示意）
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: blk, thickness: 0.8pt), fill: none)
  let xm(s) = x0 + s / 20.5 * (x1 - x0)
  let ym(v) = y1 - v / 10 * (y1 - y0)
  for i in (0, 5, 10, 15, 20) {
    draw.line(P(xm(i), y1), P(xm(i), y1 + 7), stroke: 0.7pt)
    draw.content(P(xm(i), y1 + 22), anchor: "center", text(size: 10pt)[#i])
  }
  for i in (0, 2, 4, 6, 8, 10) {
    draw.line(P(x0, ym(i)), P(x0 - 7, ym(i)), stroke: 0.7pt)
    draw.content(P(x0 - 12, ym(i)), anchor: "east", text(size: 10pt)[#i])
  }
  // βx（红）：四个峰，采用 |cos| 型
  let bx = range(0, 400).map(i => {
    let s = i / 399 * 20
    let b = 3.0 + 6.0 * calc.pow(calc.abs(calc.sin(calc.pi * s / 5.0)), 1.5)
    P(xm(s), ym(b))
  })
  draw.line(..bx, stroke: (paint: red, thickness: 2pt))
  // βy（蓝）：相移峰
  let by = range(0, 400).map(i => {
    let s = i / 399 * 20
    let b = 2.6 + 4.6 * calc.pow(calc.abs(calc.cos(calc.pi * s / 5.0)), 1.4)
    P(xm(s), ym(b))
  })
  draw.line(..by, stroke: (paint: blue, thickness: 2pt))
  // Dx（黑）：峰在偶极子处
  let dx = range(0, 400).map(i => {
    let s = i / 399 * 20
    let d = 0.5 + 1.6 * calc.pow(calc.abs(calc.sin(calc.pi * (s + 0.6) / 5.0)), 2)
    P(xm(s), ym(d))
  })
  draw.line(..dx, stroke: (paint: blk, thickness: 1.8pt))
  // Dy（青）：小波动
  let dy = range(0, 400).map(i => {
    let s = i / 399 * 20
    let d = 0.15 + 0.25 * calc.abs(calc.sin(calc.pi * s / 5.0))
    P(xm(s), ym(d))
  })
  draw.line(..dy, stroke: (paint: cyan, thickness: 1.8pt))
  // 图例
  draw.content(P(x0 + 30, y0 + 26), anchor: "west", text(size: 12pt, fill: red)[$beta_x$])
  draw.content(P(x0 + 30, y0 + 52), anchor: "west", text(size: 12pt, fill: blue)[$beta_y$])
  draw.content(P(x0 + 30, y0 + 78), anchor: "west", text(size: 12pt, fill: blk)[$D_x$])
  draw.content(P(x0 + 30, y0 + 104), anchor: "west", text(size: 12pt, fill: cyan)[$D_y$])
  draw.content(P((x0 + x1) / 2, y1 + 56), anchor: "center", text(size: 12pt)[s (m)])
  draw.content(P(30, 340), anchor: "center", rotate(-90deg, reflow: true, text(size: 12pt)[$beta$ (m)]))
})
