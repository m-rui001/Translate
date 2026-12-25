// =====================================================================
// 图 6.1  由组成类型元素构成的连续数据类型
// 原图：pipeline_typst/parallelprogramming/figures/data-contiguous.png（9475×1594 px）
// 连续排列的 count 个组成类型元素（斜纹格），用于一次连续发送/接收。
// =====================================================================
#import "../figkit.typ": *

#let W = 14
#let u = W / 1000
#let H = 168 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Comic Sans MS", "Noto Sans SC"), size: 8pt, lang: "en")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 168), fill: white, stroke: none)

  // 缓冲区外框
  rc(P(4, 8), P(996, 98), fill: white, stroke: 0.8pt + rgb("#444444"))
  // 6 个连续斜纹元素
  for i in range(6) {
    hatch-cell(P(10 + i * 53.3, 10), P(10 + (i + 1) * 53.3, 96))
  }

  // 下方双向尺寸线 count
  ln(P(10, 140), P(330, 140), thick: 0.8pt, arrow: true, start-arrow: true, scale: 0.6)
  rc(P(110, 126), P(225, 156), fill: white, stroke: none)
  tx(P(168, 140), "count", size: 15pt)
})
