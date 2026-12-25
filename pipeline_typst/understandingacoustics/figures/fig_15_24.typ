// 图 15.24：声腔中点放置样品（灰色块）与两段 L/2 长度标注
#set page(width: 14cm, height: 4.77cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 15pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 543
#let H = 185
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)
#let grayh = luma(200)

// 单向尺寸段：从 x0 到 x1 的水平箭头（箭头位于 left/right 端）
#let dimseg(x0, x1, y, lab, arrow-at: "left") = {
  draw.line(P(x0, y), P(x1, y), stroke: 1.4pt + ink)
  if arrow-at == "left" {
    draw.line(P(x0, y), P(x0 + 16, y - 6), stroke: 1.4pt + ink)
    draw.line(P(x0, y), P(x0 + 16, y + 6), stroke: 1.4pt + ink)
  } else {
    draw.line(P(x1, y), P(x1 - 16, y - 6), stroke: 1.4pt + ink)
    draw.line(P(x1, y), P(x1 - 16, y + 6), stroke: 1.4pt + ink)
  }
  draw.content(P((x0 + x1) / 2, y), anchor: "center", text(size: 17pt, fill: ink)[#lab])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 矩形声腔
  draw.rect(P(8, 5), P(535, 118), stroke: 3.5pt + ink)
  // 中部样品块（带点纹填充）
  draw.rect(P(245, 76), P(283, 116), fill: grayh, stroke: 1.6pt + ink)
  for k in range(0, 9) {
    for j in range(0, 6) {
      draw.circle(P(249 + k * 4, 80 + j * 6), radius: 0.6 * u, fill: luma(70), stroke: none)
    }
  }
  // 中线虚线
  draw.line(P(264, 10), P(264, 76), stroke: (paint: ink, thickness: 1.6pt, dash: (8pt, 6pt)))
  draw.line(P(264, 116), P(264, 122), stroke: 1.6pt + ink)
  // 下方两段 L/2
  draw.line(P(8, 158), P(8, 136), stroke: 1.6pt + ink)
  draw.line(P(264, 158), P(264, 136), stroke: 1.6pt + ink)
  draw.line(P(535, 158), P(535, 136), stroke: 1.6pt + ink)
  dimseg(8, 132, 158, [L/2], arrow-at: "left")
  draw.line(P(132, 158), P(264, 158), stroke: 1.4pt + ink)
  draw.line(P(264, 158), P(248, 152), stroke: 1.4pt + ink)
  draw.line(P(264, 158), P(248, 164), stroke: 1.4pt + ink)
  dimseg(278, 410, 158, [L/2], arrow-at: "right")
  draw.line(P(278, 158), P(278, 158), stroke: 1.4pt + ink)
  draw.line(P(410, 158), P(535, 158), stroke: 1.4pt + ink)
  draw.line(P(278, 158), P(294, 152), stroke: 1.4pt + ink)
  draw.line(P(278, 158), P(294, 164), stroke: 1.4pt + ink)
})
