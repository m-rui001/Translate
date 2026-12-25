// 图 12.6 不同特征设置与预测期限的超额预测表现（相对 VIX 基线，%）
// 原图 1200×855；5 组（1,2,4,6,8 天）×3 方法；数值按像素量取。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1200
#let H = 855
#let wcm = 14.4
#let u = wcm / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let ink = luma(30)
#let gridc = luma(215)
#let c1 = rgb("#134641")
#let c2 = rgb("#91734f")
#let c3 = rgb("#c5b8e4")
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 9pt, lang: "en")
#let vals = ((1.66, 0.71, 0.07), (0.86, 1.5, 1.42), (1.26, 4.7, 3.0), (-2.19, 3.39, 1.33), (-0.69, -1.22, -0.69))
#let days = ("1", "2", "4", "6", "8")
// 每组三根柱的数值
#canvas({
  draw.rect(P(0, H), P(W, 0), fill: white, stroke: none)
  // 网格（-2..5）
  for k in range(-2, 6) {
    let yy = 517.5 - 101.2 * k
    draw.line(P(105, yy), P(1180, yy), stroke: 0.5pt + gridc)
    draw.content(P(98, yy), text(size: 9.5pt)[#k], anchor: "east")
  }
  // 柱（组起点 119 + 221*k，柱宽 54）
  for (k, row) in vals.enumerate() {
    let sx = 119 + 221 * k
    for (j, v) in row.enumerate() {
      let x0 = sx + 59 * j
      let col = if j == 0 { c1 } else if j == 1 { c2 } else { c3 }
      let ytop = 517.5 - 101.2 * v
      draw.rect(P(x0, 517.5), P(x0 + 53, ytop), fill: col, stroke: none)
    }
    draw.content(P(119 + 221 * k + 86, 800), text(size: 9.5pt)[#days.at(k)], anchor: "center")
  }
  // 坐标轴
  draw.line(P(105, 517.5), P(1180, 517.5), stroke: 0.8pt + ink)
  draw.line(P(105, 12), P(105, 774), stroke: 0.8pt + luma(60))
  draw.line(P(105, 774), P(1180, 774), stroke: 0.8pt + luma(60))
  // 图例
  draw.rect(P(928, 16), P(1176, 168), fill: white, stroke: 0.7pt + luma(80))
  draw.content(P(1052, 34), text(size: 9.5pt)[方法], anchor: "center")
  for (j, lab) in ("LDA", "D2V(PV-DM)", "D2V(PV-DB)").enumerate() {
    let col = if j == 0 { c1 } else if j == 1 { c2 } else { c3 }
    let yy = 66 + 32 * j
    draw.rect(P(940, yy - 7), P(978, yy + 7), fill: col, stroke: none)
    draw.content(P(988, yy), text(size: 9.5pt)[#lab], anchor: "west")
  }
  // 轴标题
  draw.content(P(640, 830), text(size: 10.5pt)[提前天数], anchor: "center")
  draw.content(P(22, 290), text(size: 10.5pt, rotate(-90deg, reflow: true)[预测优势 (%)]), anchor: "center")
})
