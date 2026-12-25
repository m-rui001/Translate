// =====================================================================
// 图 6.7  MPI 结构数据类型的元素
// 原图：pipeline_typst/parallelprogramming/figures/data-struct.png（9209×2155 px）
// 3 个结构块（各含 4/3/3 个组成元素），块起点以 displacements 给出。
// =====================================================================
#import "../figkit.typ": *

#let W = 14
#let u = W / 1000
#let H = 256 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Comic Sans MS", "Noto Sans SC"), size: 8pt, lang: "en")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 256), fill: white, stroke: none)

  // 缓冲区外框
  rc(P(4, 64), P(996, 150), fill: white, stroke: 0.8pt + rgb("#444444"))

  // 三个结构块
  for i in range(4) { hatch-cell(P(10 + i * 50.5, 66), P(10 + (i + 1) * 50.5, 148)) }
  for i in range(3) { hatch-cell(P(260 + i * 51.7, 66), P(260 + (i + 1) * 51.7, 148)) }
  for i in range(3) { hatch-cell(P(475 + i * 51.7, 66), P(475 + (i + 1) * 51.7, 148)) }

  // 块标签
  tx(P(105, 107), "类型 1", size: 15pt)
  tx(P(340, 107), "类型 2", size: 15pt)
  tx(P(540, 107), "类型 3", size: 15pt)

  // count = 3
  tx(P(790, 107), "count = 3", size: 15pt)

  // 顶部块长标注
  for (x0, x1, s) in ((10, 212, "blklen 1"), (260, 415, "blklen2"), (475, 630, "blklen3")) {
    ln(P(x0, 28), P(x1, 28), thick: 0.8pt, arrow: true, start-arrow: true, scale: 0.55)
    tx(P((x0 + x1) / 2, 12), s, size: 15pt)
  }

  // displacements 轴
  ln(P(10, 212), P(660, 212), thick: 0.8pt)
  ln(P(10, 200), P(10, 224), thick: 0.8pt)
  ln(P(660, 200), P(660, 224), thick: 0.8pt)
  rc(P(220, 196), P(440, 228), fill: white, stroke: none)
  tx(P(330, 212), "位移", size: 15pt)
  // 位移编号 1,2,3
  for (x, s) in ((25, "1"), (260, "2"), (475, "3")) {
    ln(P(x, 212), P(x, 226), thick: 0.8pt)
    tx(P(x + 8, 240), s, size: 14pt, anchor: "west")
  }
})
