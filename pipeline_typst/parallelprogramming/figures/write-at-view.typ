// =====================================================================
// 图 10.2  在视图处写入（MPI_Put 的 win 视图 / MPI_Win_create 的 disp_unit）
// 原图：pipeline_typst/parallelprogramming/figures/write-at-view.png（1920×962 px）
// 三行分别表示 proc 0/1/2 的窗口视图：灰条为窗口，棕色块为该进程可见的视图。
// =====================================================================
#import "../figkit.typ": *

#let W = 14
#let u = W / 1000
#let H = 501 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let g = rgb("#8cc47a")
#let r = rgb("#f08a80")
#let b = rgb("#6bb8f0")
#let brown = rgb("#a8825a")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 501), fill: white, stroke: none)

  // 三行窗口条：(y0, y1, 棕色块 x0, x1, 标签 x)
  let rows = (
    (6, 58, 17, 215, 258),
    (190, 243, 252, 450, 492),
    (346, 396, 496, 692, 725),
  )
  for (i, (y0, y1, vx0, vx1, lx)) in rows.enumerate() {
    rc(P(4, y0), P(996, y1), fill: rgb("#c9c9c9"), stroke: 1.4pt + ink)
    rc(P(vx0, y0 + 5), P(vx1, y1 - 5), fill: brown, stroke: 1.4pt + ink)
    tx(P(lx, (y0 + y1) / 2), "进程 " + str(i) + " 的视图", size: 9pt, anchor: "west")
  }

  // 三个进程框与竖直箭头
  rc(P(15, 95), P(215, 141), fill: g, stroke: 1.4pt + ink)
  tx(P(115, 118), "进程 0", size: 9pt)
  ln(P(16, 92), P(16, 61), thick: 1.4pt, fill: g, arrow: true, scale: 0.65)

  rc(P(252, 296), P(450, 343), fill: r, stroke: 1.4pt + ink)
  tx(P(351, 320), "进程 1", size: 9pt)
  ln(P(250, 293), P(250, 246), thick: 1.4pt, fill: r, arrow: true, scale: 0.65)

  rc(P(504, 417), P(700, 462), fill: b, stroke: 1.4pt + ink)
  tx(P(602, 440), "进程 2", size: 9pt)
  ln(P(500, 414), P(500, 399), thick: 1.4pt, fill: b, arrow: true, scale: 0.65)
})
