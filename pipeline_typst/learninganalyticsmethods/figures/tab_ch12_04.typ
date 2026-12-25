// 表 12.4：发射矩阵 + 下方一阶自回归路径图（全矢量）
#import "@preview/cetz:0.5.3": canvas, draw
#let s = 400.0 / 934.0
#let P(x, y) = (x * s * 1pt, -y * s * 1pt)
#set page(width: 400pt, height: 464 * s * 1pt, margin: 0pt, fill: white)
#context canvas({
  import draw: *
  // 白色满幅底板固定包围盒
  draw.rect(P(0, 0), P(934, 464), fill: white, stroke: none)
  // —— 表格横线 ——
  for (y, w) in ((8, 0.9pt), (42, 0.5pt), (76, 0.5pt), (109, 0.5pt), (110, 0.9pt)) {
    draw.line(P(0, y), P(934, y), stroke: w + luma(151))
  }
  // —— 表格竖线 ——
  for x in (405, 798) {
    draw.line(P(x, 8), P(x, 109), stroke: 0.45pt + luma(170))
  }
  // —— 表格文本 ——
  let ts = 30 * s * 1pt
  draw.content(P(601.5, 25), text(size: ts)[Low scores], anchor: "center")
  draw.content(P(866, 25), text(size: ts)[High scores], anchor: "center")
  draw.content(P(18, 59), text(size: ts)[Low ability], anchor: "west")
  draw.content(P(601.5, 59), text(size: ts)[0.9], anchor: "center")
  draw.content(P(866, 59), text(size: ts)[0.1], anchor: "center")
  draw.content(P(18, 92.5), text(size: ts)[High ability], anchor: "west")
  draw.content(P(601.5, 92.5), text(size: ts)[0.2], anchor: "center")
  draw.content(P(866, 92.5), text(size: ts)[0.8], anchor: "center")
  // —— 路径图：Y_1..Y_4（观测）与 Z_1..Z_4（潜在）——
  let xs = (127, 351, 576, 800)
  let yc = 185
  let zc = 364
  let r = 33
  for i in range(4) {
    draw.circle(P(xs.at(i), yc), radius: r * s * 1pt, stroke: 0.7pt + luma(140))
    draw.circle(P(xs.at(i), zc), radius: r * s * 1pt, stroke: 0.7pt + luma(140))
    draw.content(P(xs.at(i), yc), text(size: 13pt)[$Y_#(i + 1)$], anchor: "center")
    draw.content(P(xs.at(i), zc), text(size: 13pt)[$Z_#(i + 1)$], anchor: "center")
    // Z -> Y 竖直箭头（向上）
    draw.line(P(xs.at(i), zc - r), P(xs.at(i), yc + r), stroke: 1.1pt + black,
      mark: (end: "triangle", fill: black, scale: 0.55))
    // Z_i -> Z_{i+1} 水平箭头
    if i < 3 {
      draw.line(P(xs.at(i) + r, zc), P(xs.at(i + 1) - r, zc), stroke: 1.1pt + black,
        mark: (end: "triangle", fill: black, scale: 0.55))
    }
  }
})
