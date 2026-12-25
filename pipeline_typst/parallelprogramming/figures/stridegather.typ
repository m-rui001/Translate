// =====================================================================
// 图 6.11  收集带步长类型的放置位置
// 原图：pipeline_typst/parallelprogramming/figures/stridegather.png（1095×430 px）
// 上排：三个进程各自的带步长局部数据（stride=3）；
// 下排：MPI_Gather 收集后在根进程缓冲区中的落位（0,3,6,9 | 1,4,7,10 | 2,5,8,11）。
// =====================================================================
#import "../figkit.typ": *

#let W = 14
#let u = W / 1095
#let H = 430 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

// 顶部局部数据框：4 个格子，写有标签
#let topbox(x0, labels) = {
  for (i, s) in labels.enumerate() {
    rc(P(x0 + i * 62, 12), P(x0 + (i + 1) * 62, 112), fill: rgb("#cfe2f3"), stroke: 1.2pt + ink)
    tx(P(x0 + i * 62 + 31, 64), s, size: 10pt)
  }
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1095, 430), fill: white, stroke: none)

  // 上排三个进程的局部数据
  topbox(8, ("0", "3", "6", "9"))
  topbox(300, ("1", "4", "7", "10"))
  topbox(632, ("2", "5", "8", "11"))

  // 下排收集缓冲区：19 个格子
  let cells = ("0", "x", "x", "3", "x", "x", "6", "x", "x", "9", "1", "x", "x", "4", "x", "", "", "", "")
  for (i, s) in cells.enumerate() {
    rc(P(8 + i * 56, 172), P(8 + (i + 1) * 56, 268), fill: white, stroke: 1.2pt + ink)
    tx(P(8 + i * 56 + 28, 220), s, size: 9pt, fill: rgb("#777777"))
  }

  // 灰色弧形箭头：三个进程的数据落到收集缓冲区的对应位置
  let arrs = (
    (70, 115, 36, 170), (194, 115, 80, 170), (318, 115, 180, 170), (442, 115, 236, 170),
    (362, 115, 580, 170), (486, 115, 636, 170), (610, 115, 690, 170), (734, 115, 746, 170),
    (694, 115, 860, 170), (818, 115, 916, 170), (942, 115, 972, 170), (1020, 115, 1048, 170),
  )
  for (x1, y1, x2, y2) in arrs {
    blob((P(x1, y1), P((x1 + x2) / 2 - 10, 150), P(x2, y2)), thick: 1.2pt, closed: false, arrow: true, samples: 8)
  }

  // 底部标注：strided 类型的 extent 与 stride=1 的相邻块
  ln(P(8, 330), P(430, 330), thick: 0.9pt, fill: rgb("#4a6a9a"))
  ln(P(8, 320), P(8, 340), thick: 0.9pt, fill: rgb("#4a6a9a"))
  ln(P(430, 320), P(430, 340), thick: 0.9pt, fill: rgb("#4a6a9a"))
  tx(P(220, 360), "带步长类型的范围", size: 9pt)

  // 从第一个 strided 类型到下一块的 stride=1
  ln(P(440, 290), P(520, 290), thick: 0.9pt, fill: rgb("#4a6a9a"))
  ln(P(440, 280), P(440, 300), thick: 0.9pt, fill: rgb("#4a6a9a"))
  ln(P(520, 280), P(520, 300), thick: 0.9pt, fill: rgb("#4a6a9a"))
  tx(P(560, 280), "从第一个带步长类型", size: 9pt, anchor: "west")
  tx(P(560, 302), "到下一块的步长 1", size: 9pt, anchor: "west")
})
