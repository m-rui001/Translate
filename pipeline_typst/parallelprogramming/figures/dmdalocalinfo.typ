// =====================================================================
// 图 32.2  DMDALocalInfo 结构各字段示意
// 原图：pipeline_typst/parallelprogramming/figures/dmdalocalinfo.png（988×544 px）
// 大框为全局网格，粗线划分出本进程负责的局部子域；
// 灰色矩形表示局部域（gxs,gys 起），细线标注 xm/gxm/ym/gym 等尺寸。
// =====================================================================
#import "../figkit.typ": *

#let W = 15
#let u = W / 988
#let H = 544 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "en")

// 尺寸线（两端短横线）
#let hdim(x0, x1, y) = {
  ln(P(x0, y), P(x1, y), thick: 0.8pt, fill: ink)
  ln(P(x0, y - 6), P(x0, y + 6), thick: 0.8pt, fill: ink)
  ln(P(x1, y - 6), P(x1, y + 6), thick: 0.8pt, fill: ink)
}
#let vdim(x, y0, y1) = {
  ln(P(x, y0), P(x, y1), thick: 0.8pt, fill: ink)
  ln(P(x - 6, y0), P(x + 6, y0), thick: 0.8pt, fill: ink)
  ln(P(x - 6, y1), P(x + 6, y1), thick: 0.8pt, fill: ink)
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(988, 544), fill: white, stroke: none)

  // 局部域灰色区域（先画在底层）：上半浅灰（与邻域交叠区），下半深灰
  rc(P(286, 245), P(712, 285), fill: rgb("#d9d9d9"), stroke: 1.8pt + ink)
  rc(P(286, 285), P(712, 530), fill: rgb("#b3b3b3"), stroke: 1.8pt + ink)

  // 全局大框 + 内部粗分界线
  rc(P(43, 40), P(975, 530), fill: none, stroke: 2.6pt + ink)
  ln(P(325, 40), P(325, 530), thick: 2.4pt, fill: ink)
  ln(P(675, 40), P(675, 530), thick: 2.4pt, fill: ink)
  ln(P(43, 285), P(975, 285), thick: 2.4pt, fill: ink)

  // 顶部向右箭头（全局 x 方向）、左侧向下箭头（全局 y 方向）
  ln(P(155, 12), P(385, 12), thick: 3pt, arrow: true, scale: 0.8)
  ln(P(12, 115), P(12, 365), thick: 3pt, arrow: true, scale: 0.8)

  // 局部域起止点箭头与标签
  ln(P(548, 140), P(345, 312), thick: 1.2pt, arrow: true, scale: 0.7)
  tx(P(560, 110), "(xs,ys)", size: 10pt)
  ln(P(185, 400), P(303, 255), thick: 1.2pt, arrow: true, scale: 0.7)
  tx(P(185, 412), "(gxs,gys)", size: 10pt)

  // 水平尺寸：xm（局部宽度）与 gxm（含 ghost 区的宽度）
  hdim(350, 655, 425)
  tx(P(502, 400), "xm", size: 10pt)
  hdim(310, 695, 480)
  tx(P(502, 455), "gxm", size: 10pt)

  // 垂直尺寸：ym（局部高度）与 gym（含 ghost 区的高度）
  vdim(740, 306, 517)
  tx(P(755, 408), "ym", size: 10pt, anchor: "west")
  vdim(815, 258, 517)
  tx(P(830, 388), "gym", size: 10pt, anchor: "west")
})
