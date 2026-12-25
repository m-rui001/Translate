// 不同位移（碱基对）下的 Jaccard 相似度曲线，红色虚线标出峰值位置。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  let x0 = 158
  let x1 = 884
  let y0 = 40
  let y1 = 834
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.0pt + rgb("#333333"))
  let px(v) = x0 + (x1 - x0) * (v + 18) / 438
  let py(v) = y1 - (y1 - y0) * (v - 0.002) / 0.036
  // 网格
  for v in (0, 100, 200, 300, 400) {
    draw.line(P(px(v), y0), P(px(v), y1), stroke: 0.8pt + rgb("#e0e0e0"))
    draw.line(P(px(v), y1), P(px(v), y1 + 9), stroke: 1.0pt + black)
    draw.content(P(px(v), y1 + 34), text(size: 5.3pt)[#v], anchor: "center")
  }
  for v in (0.01, 0.02, 0.03) {
    draw.line(P(x0, py(v)), P(x1, py(v)), stroke: 0.8pt + rgb("#e0e0e0"))
    draw.line(P(x0 - 9, py(v)), P(x0, py(v)), stroke: 1.0pt + black)
    draw.content(P(x0 - 14, py(v)), text(size: 5.3pt)[#v], anchor: "east")
  }
  // 黑色散点：峰值在 115 附近的高斯型曲线
  for i in range(230) {
    let x = 2 + i * 1.72
    let g = calc.exp(-calc.pow((x - 115) / 115, 2))
    let v = if x < 115 { 0.009 + 0.026 * g } else { 0.0035 + 0.0315 * g }
    let jit = (rnd(i, 1) - 0.5) * 0.0008
    draw.circle(P(px(x), py(v + jit)), radius: 4.5 * u, fill: black, stroke: none)
  }
  // 红色虚线（x ≈ 115）
  for k in range(8) {
    let ya = 0.006 + k * 0.004
    draw.line(P(px(115), py(ya)), P(px(115), py(calc.min(0.036, ya + 0.0026))), stroke: 2.2pt + rgb("#f00000"))
  }
  draw.content(P(38, 440), text(size: 6.0pt, rot(-90deg, reflow: true)[Jaccard 相似度]), anchor: "center")
  draw.content(P(520, 900), text(size: 6.4pt)[位移（碱基对）], anchor: "center")
})
