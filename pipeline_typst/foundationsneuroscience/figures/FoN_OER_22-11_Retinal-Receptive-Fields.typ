// ============================================================
//  图：视网膜感受野（FoN_OER_22-11_Retinal-Receptive-Fields，1281x656）
//  左：视网膜表面，中央凹（Fovea）及三个不同离心度的感受野（Cell 1-3）；
//  右：三种感受野对应的感光细胞→双极细胞→神经节细胞汇聚通路。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 656 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 656), fill: white, stroke: none)

  // ---------- 左：视网膜球面 ----------
  draw.circle(P(330, 240), radius: (150 * u, 140 * u), fill: rgb("#e8a8b0"), stroke: 1.6pt + DGRAY)
  // 黄斑/中央凹（偏左上）
  draw.circle(P(255, 185), radius: 0.12, fill: rgb("#f2e0a0"), stroke: 1.2pt + DGRAY)
  // 三个感受野（由小到大，颜色加深）
  draw.circle(P(265, 195), radius: 0.10, fill: rgb("#f2c94c"), stroke: 1pt + black)
  draw.circle(P(375, 255), radius: 0.16, fill: rgb("#f2c94c"), stroke: 1pt + black)
  draw.circle(P(450, 310), radius: 0.28, fill: rgb("#f2c94c"), stroke: 1pt + black)
  // 标签引线
  T(P(340, 45), [中央凹], size: 10.5pt)
  ARR(P(310, 62), P(256, 175), stroke: 0.9pt + black, scale: 0.42)
  T(P(300, 430), [细胞 1], size: 10pt)
  T(P(400, 430), [细胞 2], size: 10pt)
  T(P(540, 430), [细胞 3], size: 10pt)
  ARR(P(300, 405), P(268, 205), stroke: 0.9pt + black, scale: 0.42)
  ARR(P(400, 405), P(376, 270), stroke: 0.9pt + black, scale: 0.42)
  ARR(P(540, 405), P(464, 322), stroke: 0.9pt + black, scale: 0.42)
  T(P(415, 470), [感受野], size: 10.5pt)

  // ---------- 右：三种汇聚通路 ----------
  let OR = rgb("#c77b2b")
  // 通路 1：1 感光 → 1 双极 → 1 神经节（中央凹，无汇聚）
  T(P(730, 590), [细胞 1], size: 10pt)
  photorec(u, 700, 60, 250, col: rgb("#8a5aa8"))
  bipolar(u, 700, 250, 400)
  ganglion(u, 700, 400, 540)
  // 细胞间连接
  draw.line(P(700, 250), P(700, 250), stroke: 1pt + black)

  // 通路 2：2 感光汇聚
  T(P(880, 590), [细胞 2], size: 10pt)
  for cx in (850, 900) { photorec(u, cx, 60, 250, col: rgb("#8a5aa8")) }
  bipolar(u, 875, 250, 400)
  ganglion(u, 875, 400, 540)
  draw.line(P(850, 235), P(875, 260), stroke: 1pt + black)
  draw.line(P(900, 235), P(875, 260), stroke: 1pt + black)

  // 通路 3：7 感光汇聚
  T(P(1120, 590), [细胞 3], size: 10pt)
  for i in range(7) {
    photorec(u, 1020 + i * 30, 60, 250, col: rgb("#8a5aa8"))
  }
  // 双极细胞与水平细胞（绿色小体、横向连接）
  for cx in (1045, 1120, 1195) { bipolar(u, cx, 270, 400) }
  draw.line(P(990, 270), P(1230, 270), stroke: 3pt + OR)
  ganglion(u, 1120, 420, 540)
  for cx in (1045, 1120, 1195) {
    draw.line(P(cx, 400), P(1120, 430), stroke: 1.2pt + black)
    draw.line(P(1020 + (cx - 1045) / 30 * 30, 235), P(cx, 270), stroke: 1pt + black)
  }
})
