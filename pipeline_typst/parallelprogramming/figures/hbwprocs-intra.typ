// =====================================================================
// 图 16.1  带宽的节点内与节点间方案
// 原图：pipeline_typst/parallelprogramming/figures/hbwprocs-intra.png（494×441 px）
// 两个节点（圆角矩形）各有 2 个处理器（圆角方块），中间双向箭头表示节点间通信，
// 节点内部两处理器之间的双向箭头表示节点内通信。
// =====================================================================
#import "../figkit.typ": *

#let W = 8
#let u = W / 494
#let H = 441 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(494, 441), fill: white, stroke: none)

  // 左右两个节点外框
  rc(P(7, 7), P(168, 434), fill: rgb("#f3f3f3"), stroke: 1.2pt + rgb("#444444"), radius: 12pt)
  rc(P(325, 7), P(486, 434), fill: rgb("#f3f3f3"), stroke: 1.2pt + rgb("#444444"), radius: 12pt)

  // 每个节点内的两个处理器
  for bx in (7, 325) {
    rc(P(bx + 44, 85), P(bx + 122, 164), fill: white, stroke: 1.6pt + rgb("#444444"), radius: 10pt)
    rc(P(bx + 44, 270), P(bx + 122, 349), fill: white, stroke: 1.6pt + rgb("#444444"), radius: 10pt)
    // 节点内双向箭头（两处理器之间）
    ln(P(bx + 83, 166), P(bx + 83, 268), thick: 1.2pt, arrow: true, start-arrow: true, scale: 0.7)
  }
  // 节点间双向箭头（左节点右缘 <-> 右节点左缘）
  ln(P(193, 220), P(360, 220), thick: 1.2pt, arrow: true, start-arrow: true, scale: 0.7)
})
