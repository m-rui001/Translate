// =====================================================================
// 图 10.3  在派生类型处写入（MPI_Put 的派生数据类型）
// 原图：pipeline_typst/parallelprogramming/figures/write-at-derived.png（1920×966 px）
// 三行窗口视图中，每个进程把同一派生类型（三个棕色块）分散写入窗口的不同位置；
// 彩色箭头从进程框指向该进程写入的三个块。
// =====================================================================
#import "../figkit.typ": *

#let W = 14
#let u = W / 1000
#let H = 503 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#let g = rgb("#2f9a2f")
#let r = rgb("#e03a3a")
#let b = rgb("#2f6fd0")
#let brown = rgb("#a8825a")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 503), fill: white, stroke: none)

  // 三行窗口条（每行三个棕色派生类型块）
  let rows = (
    (4, 62, (20, 292, 560), 290, "进程 0 的视图"),
    (180, 238, (82, 312, 552), 620, "进程 1 的视图"),
    (350, 405, (190, 410, 645), 720, "进程 2 的视图"),
  )
  for (y0, y1, xs, tx0, lab) in rows {
    rc(P(4, y0), P(996, y1), fill: rgb("#c9c9c9"), stroke: 1.4pt + ink)
    for x in xs {
      rc(P(x, y0 + 7), P(x + 55, y1 - 7), fill: brown, stroke: 1.4pt + ink)
    }
    tx(P(tx0, (y0 + y1) / 2), lab, size: 10pt, anchor: "west")
  }

  // proc 0 框与三条绿色箭头
  rc(P(20, 92), P(212, 150), fill: rgb("#b6e0b6"), stroke: 1.4pt + ink)
  tx(P(116, 121), "进程 0", size: 10pt)
  ln(P(22, 88), P(22, 66), thick: 1.2pt, fill: g, arrow: true, scale: 0.6)
  ln(P(90, 90), P(225, 48), thick: 1.2pt, fill: g, arrow: true, scale: 0.55)
  ln(P(140, 90), P(560, 52), thick: 1.2pt, fill: g, arrow: true, scale: 0.55)

  // proc 1 框与红色箭头
  rc(P(95, 262), P(290, 322), fill: rgb("#f8c8c8"), stroke: 1.4pt + ink)
  tx(P(192, 292), "进程 1", size: 10pt)
  ln(P(95, 290), P(94, 242), thick: 1.2pt, fill: r, arrow: true, scale: 0.6)
  ln(P(190, 260), P(320, 222), thick: 1.2pt, fill: r, arrow: true, scale: 0.55)
  ln(P(225, 260), P(570, 224), thick: 1.2pt, fill: r, arrow: true, scale: 0.55)

  // proc 2 框与蓝色箭头
  rc(P(203, 445), P(405, 500), fill: rgb("#c2dcf8"), stroke: 1.4pt + ink)
  tx(P(304, 472), "进程 2", size: 10pt)
  ln(P(203, 465), P(203, 408), thick: 1.2pt, fill: b, arrow: true, scale: 0.6)
  ln(P(300, 443), P(420, 400), thick: 1.2pt, fill: b, arrow: true, scale: 0.55)
  ln(P(330, 443), P(670, 400), thick: 1.2pt, fill: b, arrow: true, scale: 0.55)
})
