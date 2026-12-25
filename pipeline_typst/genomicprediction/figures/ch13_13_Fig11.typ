// 图 13.11：1D 卷积在数据序列上的工作示意
#import "../fig_common.typ": *
#let W = 1381
#let H = 1131
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let b = rgb("#bdd7ee")
  let o = rgb("#f8cbad")
  // 输入序列 1×10
  let n = 10
  for j in range(n) {
    let x = 30 + j * 130
    draw.rect(P(x, 60), P(x + 130, 190), fill: if j < 3 { o } else { b }, stroke: (paint: black, thickness: 1.4pt))
    draw.content(P(x + 65, 125), text(font: sans-font, size: 18pt, "x" + str(j + 1)), anchor: "center", padding: 0pt)
  }
  // 滤波器 1×3
  for j in range(3) {
    draw.rect(P(300 + j * 130, 380), P(430 + j * 130, 510), fill: b, stroke: (paint: black, thickness: 1.4pt))
    draw.content(P(365 + j * 130, 445), text(font: sans-font, size: 18pt, "w" + str(j + 1)), anchor: "center", padding: 0pt)
  }
  // 输出序列 1×8
  for j in range(8) {
    let x = 30 + j * 162
    draw.rect(P(x, 700), P(x + 162, 830), fill: b, stroke: (paint: black, thickness: 1.4pt))
    draw.content(P(x + 81, 765), text(font: sans-font, size: 16pt, "y" + str(j + 1)), anchor: "center", padding: 0pt)
  }
  // 箭头与说明
  block-arrow(P, 400, 280, 660, 100, fill: black)
  draw.content(P(420, 620), text(font: sans-font, size: 18pt, "Filter 1 × 3, stride 1"), anchor: "center", padding: 0pt)
  block-arrow(P, 400, 900, 660, 100, fill: black)
  draw.content(P(690, 1050), text(font: sans-font, size: 18pt, "1D feature map (1 × 8)"), anchor: "center", padding: 0pt)
})
