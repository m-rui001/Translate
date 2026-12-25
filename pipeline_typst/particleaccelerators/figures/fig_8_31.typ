// 图 8.31  工作点随场指数 n 的变化（左轴 νx 绿方块，右轴 νy 蓝圆点，红线为整数共振）
// 原图 1063×745 px，双纵轴 gnuplot 图
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 9.81cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt)
#let W = 1063
#let H = 745
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#222222")
#let grn = rgb("#1a9850")
#let blu = rgb("#1a3fc0")
#let red = rgb("#c02020")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 88
  let x1 = 960
  let y0 = 24
  let y1 = 650
  // 在左侧留出双轴标注空间
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: blk, thickness: 0.8pt), fill: none)
  let xm(v) = x0 + v / 0.6 * (x1 - x0)
  let yl(v) = y1 - v / 60 * (y1 - y0)
  for i in range(0, 7) {
    draw.line(P(xm(i * 0.1), y1), P(xm(i * 0.1), y1 + 8), stroke: 0.7pt)
    draw.content(P(xm(i * 0.1), y1 + 22), anchor: "center", text(size: 10pt)[#(i * 0.1)])
  }
  for i in range(0, 7) {
    draw.line(P(x0, yl(i * 10)), P(x0 - 8, yl(i * 10)), stroke: 0.7pt)
    draw.content(P(x0 - 12, yl(i * 10)), anchor: "east", text(size: 10pt)[#(i * 10)])
  }
  // 尖端附近水平红线（ν=整数）
  draw.line(P(x0, yl(0)), P(x1, yl(0)), stroke: (paint: red, thickness: 1.0pt))
  draw.line(P(x0, yl(50)), P(x1, yl(50)), stroke: (paint: red, thickness: 0.8pt, dash: "dashed"))
  // 绿色：νx 随 n 上升（平方根型）
  let gpts = range(0, 31).map(i => {
    let n = i / 30 * 0.6
    let v = 52 * calc.pow(n / 0.6, 0.5) - 2
    P(xm(n), yl(v))
  })
  draw.line(..gpts, stroke: (paint: grn, thickness: 1.2pt))
  for i in range(0, 31) {
    let n = i / 30 * 0.6
    let v = 52 * calc.pow(n / 0.6, 0.5) - 2
    draw.rect(P(xm(n) - 4, yl(v) - 4), P(xm(n) + 4, yl(v) + 4), fill: white, stroke: (paint: grn, thickness: 1.0pt))
  }
  // 蓝色：νy 线性上升
  let bpts = range(0, 31).map(i => {
    let n = i / 30 * 0.6
    let v = 58 * (n / 0.6) + 2
    P(xm(n), yl(v))
  })
  draw.line(..bpts, stroke: (paint: blu, thickness: 1.2pt))
  for i in range(0, 31) {
    let n = i / 30 * 0.6
    let v = 58 * (n / 0.6) + 2
    draw.circle(P(xm(n), yl(v)), radius: 2.4 * u, fill: blu, stroke: none)
  }
  // 图例
  draw.content(P(x0 + 140, y0 + 30), anchor: "west", text(size: 11pt, fill: blu)[`zpop1.plt` : (M,1) $nu_y$])
  draw.content(P(x0 + 140, y0 + 60), anchor: "west", text(size: 11pt, fill: grn)[`zpop1.plt` : (M,2) $nu_x$])
  draw.content(P(520, 700), anchor: "center", text(size: 12pt)[指数 $n$])
  draw.content(P(28, 330), anchor: "center", rotate(-90deg, reflow: true, text(size: 12pt)[$nu_x$]))
  draw.content(P(1020, 330), anchor: "center", rotate(90deg, reflow: true, text(size: 12pt)[$nu_y$]))
  // 右轴刻度
  for i in range(0, 7) {
    draw.line(P(x1, yl(i * 10)), P(x1 + 8, yl(i * 10)), stroke: 0.7pt)
    draw.content(P(x1 + 12, yl(i * 10)), anchor: "west", text(size: 10pt)[#(i * 0.1)])
  }
})
