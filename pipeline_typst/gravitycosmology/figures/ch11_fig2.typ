// 图 11.2：Schwarzschild 时空中 {t=T1} 的图形示例（对数图，定性示意）
#set page(width: 13cm, height: (13 * 490 / 892) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 892
#let H = 490
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 3D 曲面示意：多层起伏的彩色带（从蓝到红）与网格线
  let mid = (v) => 260 + 0.35 * v
  // 用许多纵向切片绘制曲面：每一片是一个填充条带，颜色按高度变化
  let n = 26
  let cols = (rgb("#3b4cc0"), rgb("#5a7fd0"), rgb("#7fb3d5"), rgb("#9fd09a"), rgb("#d8e05a"), rgb("#f4c430"), rgb("#f39c12"), rgb("#e05a20"), rgb("#c0392b"))
  for k in range(0, n) {
    let t = k / (n - 1)
    let colr = cols.at(calc.min(cols.len() - 1, int(t * cols.len())))
    let xL = 45 + k * 30
    let xR = 105 + k * 30
    let y0 = 390 - 60 * calc.sin(k / n * 3.0)
    let y1 = 180 - 95 * calc.exp(- ((k - 14) / 6) * ((k - 14) / 6)) - 40 * calc.sin(k * 0.4) + 30 * calc.cos(k * 0.22)
    let y2 = 150 - 75 * calc.sin(k * 0.35 + 1.0) + 55 * calc.exp(- ((k - 20) / 5) * ((k - 20) / 5))
    draw.line(P(xL, y2 + 50), P(xR, y2 - 10), P(xR + 25, y1 + 70), P(xL + 10, y0 + 40), close: true, fill: colr.transparentize(25%), stroke: none)
  }
  // 网格经线
  for k in range(0, 13) {
    let xx = 60 + k * 62
    draw.catmull(P(xx, 400 - 30 * calc.sin(k * 0.6)), P(xx + 30, 340 - 30 * calc.sin(k * 0.5)), P(xx + 55, 270 - 40 * calc.sin(k * 0.45)), P(xx + 75, 190 - 50 * calc.sin(k * 0.4)), P(xx + 90, 140 - 40 * calc.sin(k * 0.35)), stroke: 0.45pt + rgb("#ffffff80"))
  }
  // 网格纬线
  for j in range(0, 7) {
    let yy = 130 + j * 42
    draw.catmull(P(60, yy + 45), P(240, yy - 10), P(420, yy + 5), P(620, yy - 30), P(820, yy - 5), P(980, yy + 25), stroke: 0.45pt + rgb("#ffffff80"))
  }
  // 顶部红色高光与边缘补线
  draw.catmull(P(200, 105), P(400, 75), P(650, 90), P(850, 60), P(980, 105), stroke: 1pt + rgb("#c0392b"))
  draw.catmull(P(60, 395), P(250, 430), P(450, 360), P(700, 375), P(960, 405), stroke: 1.1pt + ink)
  // 竖直 t 轴
  draw.line(P(475, 215), P(475, 40), stroke: 1pt + ink, mark: (end: (symbol: ">", fill: ink)))
  draw.content(P(490, 45), anchor: "west", text(size: 13pt)[$t$])
  // 底部坐标轴与椭圆投影
  for k in range(0, 3) {
    let rx = 120 + k * 55
    draw.circle(P(500, 485), radius: rx * u, stroke: 0.8pt + ink)
  }
  // 让它们成椭圆
  draw.line(P(330, 420), P(760, 425), stroke: 1pt + ink, mark: (end: (symbol: ">", fill: ink)))
  draw.content(P(765, 425), anchor: "west", text(size: 13pt)[$arrow(a)$])
  draw.line(P(450, 470), P(760, 505), stroke: 1pt + ink, mark: (end: (symbol: ">", fill: ink)))
  draw.content(P(765, 505), anchor: "west", text(size: 13pt)[$arrow(x)$])
  draw.content(P(105, 210), text(size: 13pt)[$T(arrow(x))$])
  draw.content(P(30, 480), text(size: 13pt)[${t = -3}$])
})
