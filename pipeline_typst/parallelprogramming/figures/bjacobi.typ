// =====================================================================
// 图 34.1  块 Jacobi 与加性 Schwarz 预条件器示意
// 原图：pipeline_typst/parallelprogramming/figures/bjacobi.png（848×717 px）
// 左：域划分（Domain partitioning），上下两行展示交叠/不交叠子域；
// 右：对应的矩阵块（Matrix blocks），对角线上的三个块分别染成黄/青/品红。
// =====================================================================
#import "../figkit.typ": *

#let W = 14
#let u = W / 848
#let H = 717 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(848, 717), fill: white, stroke: none)

  // ---------- 标题 ----------
  tx(P(175, 20), "区域划分", size: 10pt, weight: "bold")
  tx(P(575, 20), "矩阵块", size: 10pt, weight: "bold")

  // ---------- 左列：两行域划分 ----------
  // 外框（上行、下行）
  rc(P(5, 78), P(427, 350), fill: none, stroke: 1.6pt + ink, radius: 1pt)
  rc(P(5, 440), P(427, 668), fill: none, stroke: 1.6pt + ink, radius: 1pt)
  // 上行：三个等宽、不交叠的子域
  rc(P(13, 102), P(165, 324), fill: rgb("#ffff00"), stroke: 0.8pt + ink)
  rc(P(173, 102), P(313, 324), fill: rgb("#00ffff"), stroke: 0.8pt + ink)
  rc(P(321, 102), P(419, 324), fill: rgb("#ff00ff"), stroke: 0.8pt + ink)
  // 下行：三个交叠的子域（青、品红被拉长并相互覆盖）
  rc(P(15, 444), P(165, 666), fill: rgb("#ffff00"), stroke: 0.8pt + ink)
  rc(P(156, 450), P(331, 660), fill: rgb("#00ffff"), stroke: 0.8pt + ink)
  rc(P(321, 444), P(419, 666), fill: rgb("#ff00ff"), stroke: 0.8pt + ink)

  // ---------- 右列：两行矩阵块 ----------
  // 上行矩阵外框
  rc(P(447, 40), P(846, 378), fill: none, stroke: 1.6pt + ink, radius: 1pt)
  rc(P(527, 79), P(643, 182), fill: rgb("#ffff00"), stroke: 0.8pt + ink)
  rc(P(652, 190), P(755, 289), fill: rgb("#00ffff"), stroke: 0.8pt + ink)
  rc(P(765, 296), P(839, 376), fill: rgb("#ff00ff"), stroke: 0.8pt + ink)
  // 下行矩阵外框（右缘略被原图裁切）
  rc(P(440, 400), P(846, 714), fill: none, stroke: 1.6pt + ink, radius: 1pt)
  rc(P(527, 409), P(660, 537), fill: rgb("#ffff00"), stroke: 0.8pt + ink)
  rc(P(646, 515), P(772, 637), fill: rgb("#00ffff"), stroke: 0.8pt + ink)
  rc(P(752, 617), P(837, 708), fill: rgb("#ff00ff"), stroke: 0.8pt + ink)
})
