// ============================================================
// 图 8.4 随机效应模型与混合效应模型的关系示意图
// 原图：ch08_ch08-0048_0_rem_mem_sep.png（1060×435）
// 左：随机效应模型（预测效应为常数 μ̂）；右：元回归（预测效应随 x 线性变化）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1060
#let H = 435
#let k = kit(W, H, wcm: 12.0, font: "Times New Roman")
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let arr = k.arr
#let dot = k.dot

#set page(width: 12.0cm, height: 12.0cm * H / W, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：Random-Effects Model =================
  txt(232, 55, [Random-Effects Model], size: 11pt, weight: "bold")
  arr((22, 343), (22, 70), t: 1.4pt, scale: 0.55)
  arr((22, 343), (435, 343), t: 1.4pt, scale: 0.55)
  txt(22, 62, [$hat(theta)$], size: 11pt)
  txt(8, 212, [$hat(mu)$], size: 11pt)
  txt(18, 362, [0], size: 10pt)
  txt(448, 343, [$x$], size: 12pt)
  // 预测效应水平线
  ln((22, 212), (435, 212), stroke: st(rgb("#777777"), 1.2pt))
  txt(378, 224, [Predicted Effect], size: 7.5pt, fill: rgb("#666666"))
  // 研究点及误差虚线
  for (x, y, r) in ((60, 300, 5), (105, 249, 5), (178, 272, 5), (207, 168, 6.5), (286, 160, 5), (348, 88, 6.5)) {
    ln((x, 212), (x, y), stroke: st(rgb("#555555"), 0.8pt, dash: (1pt, 1.6pt)))
    dot(x, y, r, fill: rgb("#8a8a8a"))
  }
  // 标注
  txt(118, 140, [True Effect Size], size: 7.5pt, anchor: "east")
  ln((122, 146), (200, 166), stroke: st(rgb("#555555"), 0.7pt))
  txt(302, 310, [Prediction Error\ (Unexplained Heterogeneity Variance)], size: 7.2pt)
  ln((262, 315), (176, 256), stroke: st(rgb("#555555"), 0.7pt))

  // ================= 右：Meta-Regression =================
  txt(778, 55, [Meta-Regression], size: 11pt, weight: "bold")
  arr((628, 343), (628, 70), t: 1.4pt, scale: 0.55)
  arr((628, 343), (1025, 343), t: 1.4pt, scale: 0.55)
  txt(628, 62, [$hat(theta)$], size: 11pt)
  txt(612, 300, [$theta$], size: 11pt)
  txt(623, 362, [0], size: 10pt)
  txt(1032, 343, [$x$], size: 12pt)
  // 回归线
  ln((628, 280), (990, 75), stroke: st(rgb("#666666"), 1.4pt))
  txt(950, 122, [Predicted Effect], size: 7.5pt, fill: rgb("#666666"))
  // 研究点
  let liney(x) = 280 - (x - 628) * 0.566
  for (x, y, r) in ((668, 292, 5), (712, 249, 5), (780, 268, 5), (812, 164, 5.5), (904, 160, 5), (960, 85, 6)) {
    ln((x, liney(x)), (x, y), stroke: st(rgb("#555555"), 0.8pt, dash: (1pt, 1.6pt)))
    dot(x, y, r, fill: rgb("#8a8a8a"))
  }
  txt(700, 134, [True Effect Size], size: 7.5pt, anchor: "east")
  ln((704, 142), (808, 158), stroke: st(rgb("#555555"), 0.7pt))
  txt(885, 286, [Prediction Error\ (Unexplained Heterogeneity Variance)], size: 7.2pt)
  ln((860, 262), (786, 200), stroke: st(rgb("#555555"), 0.7pt))
})
