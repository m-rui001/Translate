// =====================================================================
// 图 6.6  MPI 索引数据类型的元素
// 原图：pipeline_typst/parallelprogramming/figures/data-indexed.png（7950×2084 px）
// 3 个块分别从位移 0、5、11 开始，块长分别为 blklen1=4、blklen2=3、blklen3=1。
// =====================================================================
#import "../figkit.typ": *

#let W = 14
#let u = W / 1000
#let H = 262 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Comic Sans MS", "Noto Sans SC"), size: 4.12pt, lang: "en")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 262), fill: white, stroke: none)

  // 缓冲区外框
  rc(P(4, 56), P(996, 150), fill: white, stroke: 0.41pt + rgb("#444444"))

  // 三个数据块（浅灰实心格，宽 50）
  for i in range(4) { rc(P(10 + i * 50, 62), P(10 + (i + 1) * 50, 146), fill: rgb("#cfcfcf"), stroke: 0.72pt + rgb("#666666")) }
  for i in range(3) { rc(P(260 + i * 50, 62), P(260 + (i + 1) * 50, 146), fill: rgb("#cfcfcf"), stroke: 0.72pt + rgb("#666666")) }
  rc(P(555, 62), P(605, 146), fill: rgb("#cfcfcf"), stroke: 0.72pt + rgb("#666666"))

  // 省略虚线
  ln(P(455, 56), P(455, 150), thick: 0.41pt, dash: "dashed")
  ln(P(505, 56), P(505, 150), thick: 0.41pt, dash: "dashed")

  // count = 3
  tx(P(780, 105), "count = 3", size: 7.73pt)

  // 顶部块长标注
  for (x0, x1, s) in ((10, 210, "blklen1"), (260, 410, "blklen2"), (555, 605, "blklen3")) {
    ln(P(x0, 26), P(x1, 26), thick: 0.41pt, arrow: true, start-arrow: true, scale: 0.55)
    tx(P((x0 + x1) / 2, 10), s, size: 7.73pt)
  }

  // 底部位移箭头与 displacements 轴
  for (x, d) in ((10, "0"), (260, "5"), (555, "11")) {
    ln(P(x, 196), P(x, 158), thick: 0.46pt, arrow: true, scale: 0.55)
    tx(P(x + 8, 186), d, size: 7.21pt, anchor: "west")
  }
  ln(P(10, 238), P(670, 238), thick: 0.41pt, arrow: true, scale: 0.6)
  rc(P(225, 222), P(445, 252), fill: white, stroke: none)
  tx(P(330, 238), "位移", size: 7.73pt)
})
