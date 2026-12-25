// =====================================================================
// 图 4.6  一次 MPI Sendrecv 调用
// 原图：pipeline_typst/parallelprogramming/figures/sendrecv-right.png（1461×355 px）
// 每个进程向右邻居发送（上方圆点），并从左邻居接收（下方圆点）；
// 最左侧的 NULL 表示进程 p-1 没有左邻居，其接收源为空。
// =====================================================================
#import "../figkit.typ": *

#let W = 14
#let u = W / 1461
#let H = 355 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1461, 355), fill: white, stroke: none)

  // NULL 框
  rc(P(8, 88), P(122, 170), fill: white, stroke: 1.8pt + ink)
  tx(P(65, 129), "NULL", size: 11pt)

  // 三个进程方框：(x0, 标签)
  let procs = ((240, [$p-1$]), (690, [$p$]), (1115, [$p+1$]))
  for (x0, lab) in procs {
    rc(P(x0, 5), P(x0 + 288, 275), fill: white, stroke: 2pt + ink)
    // 上下两个通信点
    cir(P(x0 + 137, 90), 13 * u, fill: ink, stroke: none)
    cir(P(x0 + 137, 148), 13 * u, fill: ink, stroke: none)
    // 接收箭头（从左侧指向下方圆点）
    ln(P(x0 - 65, 148), P(x0 + 122, 148), thick: 1.8pt, arrow: true, scale: 0.7)
    // 发送箭头（从上方圆点指向右侧）
    ln(P(x0 + 152, 90), P(x0 + 320, 90), thick: 1.8pt, arrow: true, scale: 0.7)
    // 进程标签
    tx(P(x0 + 144, 322), lab, size: 16pt)
  }
})
