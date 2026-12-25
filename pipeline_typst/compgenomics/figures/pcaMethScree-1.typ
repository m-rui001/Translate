// CpG 甲基化 PCA 碎石图：前三个主成分的方差解释量（品红色柱）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let val = (232, 130, 109, 0)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  draw.content(P(480, 86), text(size: 12.0pt, weight: "bold")[CpG 甲基化 PCA 碎石图], anchor: "center")
  // 坐标轴（仅左轴与下轴）
  draw.line(P(155, 200), P(155, 760), stroke: 1.8pt + black)
  draw.line(P(155, 760), P(830, 760), stroke: 1.8pt + black)
  for v in (0, 50, 100, 150, 200) {
    let yy = 760 - v / 240 * 560
    draw.line(P(155, yy), P(173, yy), stroke: 1.6pt + black)
    draw.content(P(112, yy), text(size: 9.2pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P(60, 480), text(size: 9.9pt, rot(-90deg, reflow: true)[Variances]), anchor: "center")
  // 四根柱子
  for (i, h) in val.enumerate() {
    let xa = 185 + i * 174
    let yb = 760 - h / 240 * 560
    if h > 0 {
      draw.rect(P(xa, yb), P(xa + 144, 760), fill: rgb("#d400ff"), stroke: 1.5pt + black)
    } else {
      draw.line(P(xa, 758), P(xa + 144, 758), stroke: 2pt + black)
    }
  }
})
