// =====================================================================
// 图 6.8  向量数据类型的 extent
// 原图：pipeline_typst/parallelprogramming/figures/extentvector.png（428×240 px）
// 三个元素块（块大小 bs=2），块起点间距 stride=3；整段跨度标为 extent=8。
// =====================================================================
#import "../figkit.typ": *

#let W = 10
#let u = W / 428
#let H = 240 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "en")

#let block(x0, y0, x1, y1) = {
  rc(P(x0, y0), P(x1, y1), fill: rgb("#d8f0c8"), stroke: 0.9pt + rgb("#6aa84f"))
  rc(P(x0 + 1, y0 + 16), P(x1 - 1, y1 - 1), fill: rgb("#b6e09a"), stroke: none)
  rc(P(x0, y0), P(x1, y1), fill: none, stroke: 0.9pt + rgb("#6aa84f"))
}

#let dim(x0, x1, y, label) = {
  ln(P(x0, y), P(x1, y), thick: 0.7pt, fill: rgb("#4a6a9a"))
  ln(P(x0, y - 8), P(x0, y + 8), thick: 0.7pt, fill: rgb("#4a6a9a"))
  ln(P(x1, y - 8), P(x1, y + 8), thick: 0.7pt, fill: rgb("#4a6a9a"))
  tx(P((x0 + x1) / 2, y - 2), label, size: 9pt, anchor: "south")
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(428, 240), fill: white, stroke: none)

  // 三个元素块
  for (x0, x1) in ((7, 106), (160, 267), (315, 423)) {
    block(x0, 53, x1, 103)
  }

  // 总跨度 extent=8
  dim(0, 285, 20, "extent=8")
  // 块大小 bs=2（= 一个块宽）
  dim(7, 107, 150, "bs=2")
  // 步长 stride=3（= 相邻块起点间距）
  dim(7, 170, 205, "stride=3")
})
