// =====================================================================
// 图 9.13 —— 3n+1 程序长度数据的 Cullen 和 Frey 图
// 原图：figures/9.13.png（729×1128 px）
// 横轴：偏度平方（0–4）；纵轴：峰度（1–10，向下增大）。
// 灰色包络带；橙色自助法点；蓝色观测值；左上符号与右侧图例对应理论分布。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 8.6
#let u = W / 729
#set page(width: W*1cm, height: 1128 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let GY = rgb("#d2d2d2")
#let OR = rgb("#ffa500")
#let BL = rgb("#2020e0")
#let rnd(i) = { let v = calc.sin(i * 12.9898 + 5.3) * 43758.5453; v - calc.floor(v) }

#context canvas({
  draw.rect(P(0, 0), P(729, 1128), fill: white, stroke: none)
  let x0 = 118
  let x1 = 700
  let ytop = 406
  let ybot = 1000
  let X(t) = x0 + t / 4 * (x1 - x0)
  let Y(v) = ytop + (v - 1) / 9 * (ybot - ytop)
  // 灰色包络带
  draw.line(P(X(0), Y(0.75)), P(X(4), Y(4.5)), P(X(4), Y(9.0)), P(X(0), Y(4.9)), close: true, fill: GY, stroke: none)
  // 参考线：虚线（伽马）与点线
  draw.line(P(X(0), Y(3.5)), P(X(4), Y(9.0)), stroke: (paint: K, thickness: 1.4pt, dash: (8pt, 5pt)))
  draw.line(P(X(0.05), Y(3.3)), P(X(3.95), Y(10.2)), stroke: (paint: K, thickness: 1.2pt, dash: (2pt, 4pt)))
  // 橙色自助法点（空心圆）
  for i in range(0, 42) {
    let tx = 0.38 + 0.28 * rnd(i + 11)
    let ty = 5.0 + 0.7 * rnd(i + 71) * (0.55 + 0.45 * rnd(i + 131))
    draw.circle(P(X(tx), Y(ty)), radius: 8.2 * u, fill: none, stroke: 1.8pt + OR)
  }
  // 蓝色观测值
  draw.circle(P(X(0.5), Y(5.2)), radius: 12.5 * u, fill: BL, stroke: 1.2pt + K)
  // 左侧理论分布符号
  // 三角形（y=2）
  draw.line(P(X(0) - 14, Y(2) + 14), P(X(0), Y(2) - 16), stroke: 2.4pt + K)
  draw.line(P(X(0), Y(2) - 16), P(X(0) + 14, Y(2) + 14), stroke: 2.4pt + K)
  draw.line(P(X(0) - 14, Y(2) + 14), P(X(0) + 14, Y(2) + 14), stroke: 2.4pt + K)
  // 星号（y=3）
  for ang in (0, 60, 120) {
    let dx = 15 * calc.cos(ang * calc.pi / 180)
    let dy = 15 * calc.sin(ang * calc.pi / 180)
    draw.line(P(X(0) - dx, Y(3) - dy), P(X(0) + dx, Y(3) + dy), stroke: 2.2pt + K)
  }
  // 加号（y=4）
  draw.line(P(X(0) - 15, Y(4)), P(X(0) + 15, Y(4)), stroke: 2.6pt + K)
  draw.line(P(X(0), Y(4) - 15), P(X(0), Y(4) + 15), stroke: 2.6pt + K)
  // 方块（x=4, y=9）
  draw.rect(P(X(4) - 13, Y(9) + 13), P(X(4) + 13, Y(9) - 13), fill: K, stroke: none)
  // 坐标轴
  draw.line(P(x0, 372), P(x0, ybot + 8), stroke: 1.2pt + K)
  draw.line(P(x0 - 8, ybot), P(x1 + 8, ybot), stroke: 1.2pt + K)
  for t in range(0, 5) {
    let x = X(t)
    draw.line(P(x, ybot), P(x, ybot + 9), stroke: 1.1pt + K)
    draw.content(P(x, ybot + 36), text(size: 11pt)[#t], anchor: "center")
  }
  for v in range(1, 11) {
    let y = Y(v)
    draw.line(P(x0 - 9, y), P(x0, y), stroke: 1.1pt + K)
    draw.content(P(x0 - 18, y), text(size: 11pt)[#v], anchor: "east")
  }
  draw.content(P(410, 1074), text(size: 12pt)[偏度平方], anchor: "center")
  draw.content(P(34, 670), text(size: 12pt, rotate(-90deg, reflow: true)[峰度]), anchor: "center")
  // 标题与图例
  draw.content(P(410, 352), text(size: 15pt)[Cullen和Frey图], anchor: "center")
  draw.content(P(240, 402), text(size: 11pt, fill: BL)[G 观测值], anchor: "west")
  draw.content(P(240, 440), text(size: 11pt, fill: OR)[G 自助法值], anchor: "west")
  draw.content(P(470, 400), text(size: 11pt)[理论分布], anchor: "west")
  let rows = (
    ("✱", "正态"), ("△", "均匀"), ("■", "指数"), ("+", "逻辑斯蒂"),
    ("□", "贝塔"), ("···", "对数正态"), ("--", "伽马"),
  )
  for (i, (sym, name)) in rows.enumerate() {
    let yy = 440 + i * 33
    draw.content(P(470, yy), text(size: 10pt)[#sym], anchor: "west")
    draw.content(P(502, yy), text(size: 10pt)[#name], anchor: "west")
  }
  draw.content(P(470, 678), text(size: 6.5pt)[（Weibull 接近 gamma 与对数正态）], anchor: "west")
})
