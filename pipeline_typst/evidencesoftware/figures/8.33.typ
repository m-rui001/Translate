// =====================================================================
// 图 8.33 —— 总访问次数为 25/50/75/100 时，变量读取访问次数的分布
// 原图：figures/8.33.png（758×756 px）
// 四面板：红色柱 = 运行加权优先连接算法；蓝色线 = 平滑数据；
// 绿色线 = 拟合指数分布；黑色“+”为观测值。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 758
#set page(width: W*1cm, height: 756 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let RD = rgb("#D04040")
#let BL = rgb("#3060D0")
#let GR = rgb("#28A040")
#let BK = rgb("#000000")

#let panel(x0, y0, w, h, tot) = {
  draw.line(P(x0, y0), P(x0, y0 + h), stroke: 1pt + K)
  draw.line(P(x0, y0 + h), P(x0 + w, y0 + h), stroke: 1pt + K)
  draw.content(P(x0 + w / 2, y0 + h + 24), text(size: 8pt)[读取访问次数], anchor: "center")
  draw.content(P(x0 + w / 2, y0 - 12), text(size: 9pt)[总访问次数 #tot], anchor: "center")
  // 红色柱（对数坐标高度近似）
  for i in range(1, 25) {
    let x = x0 + 10 + i * (w - 20) / 25
    let v = calc.pow(1 - (i - 1) / 26, 2.2)
    let hh = h * (0.08 + 0.82 * v) * (0.9 + 0.2 * calc.sin(i * 1.3 + tot))
    draw.rect(P(x, y0 + h - hh), P(x + (w - 20) / 34, y0 + h), fill: RD, stroke: none)
  }
  // 蓝色平滑曲线下降
  let pts = ()
  for i in range(26) {
    let t = i / 25
    pts.push(P(x0 + 10 + t * (w - 20), y0 + h - h * (0.08 + 0.85 * calc.exp(-3.0 * t))))
  }
  for i in range(pts.len() - 1) { draw.line(pts.at(i), pts.at(i + 1), stroke: 1.5pt + BL) }
  // 绿色指数曲线
  let ptsg = ()
  for i in range(26) {
    let t = i / 25
    ptsg.push(P(x0 + 10 + t * (w - 20), y0 + h - h * (0.05 + 0.80 * calc.exp(-4.5 * t))))
  }
  for i in range(ptsg.len() - 1) { draw.line(ptsg.at(i), ptsg.at(i + 1), stroke: 1.5pt + GR) }
  // 黑色加号
  for i in range(1, 20) {
    let t = i / 20
    let px = x0 + 10 + t * (w - 20)
    let py = y0 + h - h * (0.07 + 0.82 * calc.exp(-3.5 * t)) - 4 * calc.sin(i * 1.9)
    draw.line(P(px - 4, py), P(px + 4, py), stroke: 1pt + BK)
    draw.line(P(px, py - 4), P(px, py + 4), stroke: 1pt + BK)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(758, 756), fill: white, stroke: none)
  panel(70, 30, 300, 320, 25)
  panel(430, 30, 300, 320, 50)
  panel(70, 400, 300, 320, 75)
  panel(430, 400, 300, 320, 100)
})
