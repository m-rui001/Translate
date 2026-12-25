// =====================================================================
// 图 6.10  两个向量连续类型在调整 extent 前后
// 原图：pipeline_typst/parallelprogramming/figures/extentpad.png（896×315 px）
// 上行：extent=8，由若干块（block size = 2）拼成，块之间保留空洞；
// 下行：resized extent=9，各块均匀分布。
// =====================================================================
#import "../figkit.typ": *

#let W = 14
#let u = W / 896
#let H = 315 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "en")

// 绿色渐变块
#let block(x0, y0, x1, y1) = {
  rc(P(x0, y0), P(x1, y1), fill: rgb("#d8f0c8"), stroke: 0.9pt + rgb("#6aa84f"))
  // 底部略深的绿色，模拟原图纵向渐变
  rc(P(x0 + 1, y0 + 16), P(x1 - 1, y1 - 1), fill: rgb("#b6e09a"), stroke: none)
  rc(P(x0, y0), P(x1, y1), fill: none, stroke: 0.9pt + rgb("#6aa84f"))
}

// 水平尺寸标注线（两端短竖线 + 中间文字）
#let dim(x0, x1, y, label) = {
  ln(P(x0, y), P(x1, y), thick: 0.7pt, fill: rgb("#4a6a9a"))
  ln(P(x0, y - 9), P(x0, y + 9), thick: 0.7pt, fill: rgb("#4a6a9a"))
  ln(P(x1, y - 9), P(x1, y + 9), thick: 0.7pt, fill: rgb("#4a6a9a"))
  tx(P((x0 + x1) / 2, y - 2), label, size: 9pt, anchor: "south")
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(896, 315), fill: white, stroke: none)

  // ---------- 上行：extent = 8 ----------
  dim(0, 290, 22, "extent=8")
  for (x0, x1) in ((7, 107), (165, 266), (321, 420), (425, 526), (582, 681), (738, 839)) {
    block(x0, 53, x1, 103)
  }
  // 第 3 块内部的分隔线（两个相连的元素块）
  ln(P(371, 55), P(371, 103), thick: 0.9pt, fill: rgb("#6aa84f"))

  // ---------- 下行：resized extent = 9 ----------
  dim(0, 240, 228, "resized extent=9")
  for (x0, x1) in ((20, 108), (161, 266), (318, 422), (499, 579), (633, 733), (786, 892)) {
    block(x0, 259, x1, 308)
  }
})
