// =====================================================================
// 图 8.39 —— 比率随代码行数变化的坐标图（轴值为由 x 轴值计算出的比率）
// 原图：figures/8.39.png（760×455 px）
// 红/青两条渐近曲线；横轴为代码行数（对数），纵轴为故障数/代码行数。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 760
#set page(width: W*1cm, height: 455 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let RD = rgb("#D04040")
#let CY = rgb("#20A0B0")

#context canvas({
  draw.rect(P(0, 0), P(760, 455), fill: white, stroke: none)
  let (x0, y0, x1, y1) = (90, 40, 720, 370)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.1pt + K)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.1pt + K)
  for (i, t) in ("10", "100", "1000", "10000", "100000").enumerate() {
    let x = x0 + (i + 0.5) * (x1 - x0) / 5
    draw.line(P(x, y1), P(x, y1 + 6), stroke: 1pt + K)
    draw.content(P(x, y1 + 24), text(size: 8pt)[#t], anchor: "center")
  }
  for (i, t) in ("0", "1", "2", "3", "4", "5").enumerate() {
    let y = y1 - i * (y1 - y0) / 5
    draw.line(P(x0 - 6, y), P(x0, y), stroke: 1pt + K)
    draw.content(P(x0 - 10, y), text(size: 8pt)[#t], anchor: "east")
  }
  let pr = (); let pc = ()
  for i in range(81) {
    let t = i / 80
    let x = x0 + t * (x1 - x0)
    pr.push(P(x, y1 - (y1 - y0) * (0.75 - 0.6 * calc.exp(-4 * t))))
    pc.push(P(x, y1 - (y1 - y0) * (0.55 - 0.15 * calc.exp(-4 * t)) + 30))
  }
  for i in range(80) { draw.line(pr.at(i), pr.at(i + 1), stroke: 1.6pt + RD) }
  for i in range(80) { draw.line(pc.at(i), pc.at(i + 1), stroke: 1.6pt + CY) }
  draw.content(P(405, 415), [代码行数], anchor: "center")
  draw.content(P(32, 205), text(rotate(-90deg, reflow: true)[故障数 / 代码行数]), anchor: "center")
})
