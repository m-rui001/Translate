// =====================================================================
// 图 10.1  在偏移处写入（MPI_Put 的 offset 参数）
// 原图：pipeline_typst/parallelprogramming/figures/write-at-offset.png（1928×505 px）
// 顶部灰色条为窗口（内存）；三个进程（绿/红/蓝）各自以不同的起始偏移写入数据，
// 竖直箭头表示写入位置，水平尺寸线标注 offset 的含义。
// =====================================================================
#import "../figkit.typ": *

#let W = 14
#let u = W / 1000
#let H = 262 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#let g = rgb("#8cc47a")
#let r = rgb("#f08a80")
#let b = rgb("#6bb8f0")
#let dim-c = rgb("#5b7fa6")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 262), fill: white, stroke: none)

  // 顶部窗口灰条与三个写入数据块
  rc(P(4, 4), P(996, 52), fill: rgb("#c9c9c9"), stroke: 1.4pt + ink)
  rc(P(10, 9), P(150, 47), fill: g, stroke: 1.4pt + ink)
  rc(P(255, 9), P(395, 47), fill: r, stroke: 1.4pt + ink)
  rc(P(510, 9), P(655, 47), fill: b, stroke: 1.4pt + ink)

  // 底部三个进程框
  rc(P(3, 210), P(205, 256), fill: g, stroke: 1.4pt + ink)
  tx(P(104, 233), "进程 0", size: 10pt)
  rc(P(260, 210), P(452, 256), fill: r, stroke: 1.4pt + ink)
  tx(P(356, 233), "进程 1", size: 10pt)
  rc(P(510, 210), P(710, 256), fill: b, stroke: 1.4pt + ink)
  tx(P(610, 233), "进程 2", size: 10pt)

  // 三条竖直写入箭头
  ln(P(13, 205), P(13, 56), thick: 1.2pt, fill: g, arrow: true, scale: 0.65)
  ln(P(262, 205), P(262, 56), thick: 1.2pt, fill: r, arrow: true, scale: 0.65)
  ln(P(512, 205), P(512, 56), thick: 1.2pt, fill: b, arrow: true, scale: 0.65)

  // 蓝色 offset 尺寸线（proc 2 -> 视窗起点）
  ln(P(20, 92), P(512, 92), thick: 1pt, fill: b)
  ln(P(20, 82), P(20, 102), thick: 1pt, fill: b)
  ln(P(512, 82), P(512, 102), thick: 1pt, fill: b)
  tx(P(280, 76), "偏移", size: 10pt)
  // 红色 offset 尺寸线（proc 1 -> 视窗起点）
  ln(P(13, 150), P(262, 150), thick: 1pt, fill: r)
  ln(P(13, 140), P(13, 160), thick: 1pt, fill: r)
  ln(P(262, 140), P(262, 160), thick: 1pt, fill: r)
  tx(P(130, 134), "偏移", size: 10pt)
})
