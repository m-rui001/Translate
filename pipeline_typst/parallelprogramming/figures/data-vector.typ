// =====================================================================
// 图 6.2  由组成类型的带步长元素块构成的向量数据类型
// 原图：pipeline_typst/parallelprogramming/figures/data-vector.png（7894×2367 px）
// 3 个块（每块 4 个元素），块间以 stride 为间隔；blklen 为块长，count 为块数。
// =====================================================================
#import "../figkit.typ": *

#let W = 14
#let u = W / 1000
#let H = 300 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Comic Sans MS", "Noto Sans SC"), size: 8pt, lang: "en")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 300), fill: white, stroke: none)

  // 缓冲区外框
  rc(P(4, 100), P(996, 202), fill: white, stroke: 0.8pt + rgb("#444444"))
  // 3 个块，每块 4 个元素
  for b in (5, 300, 600) {
    for i in range(4) {
      hatch-cell(P(b + i * 49.5, 102), P(b + (i + 1) * 49.5, 200))
    }
  }

  // blklen 尺寸线（左上方）
  ln(P(5, 26), P(203, 26), thick: 0.8pt, arrow: true, start-arrow: true, scale: 0.6)
  rc(P(55, 12), P(155, 42), fill: white, stroke: none)
  tx(P(105, 26), "blklen", size: 15pt)

  // stride 尺寸线（块 1 起点到块 2 起点）
  ln(P(5, 248), P(300, 248), thick: 0.8pt, arrow: true, start-arrow: true, scale: 0.6)
  rc(P(100, 234), P(205, 264), fill: white, stroke: none)
  tx(P(152, 248), "stride", size: 15pt)

  // 块编号 1,2,3
  tx(P(30, 212), "1", size: 15pt)
  tx(P(328, 212), "2", size: 15pt)
  tx(P(628, 212), "3", size: 15pt)

  // count 尺寸线（覆盖三个块）
  ln(P(5, 285), P(650, 285), thick: 0.8pt)
  ln(P(5, 274), P(5, 296), thick: 0.8pt)
  ln(P(650, 274), P(650, 296), thick: 0.8pt)
  rc(P(275, 270), P(380, 300), fill: white, stroke: none)
  tx(P(327, 285), "count", size: 15pt)
})
