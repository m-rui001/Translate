// =====================================================================
// 图 2.6 —— 足球场上的球员站位（EULER 队 vs KLOPP 队）
// 原图：figures/fig2.6.png（499×361）
// 全部 11 vs 11 站位以 ⊗（EULER）与 ×（KLOPP）表示，并标出场地方位轴。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 499
#let H = 361
#let k = kit(W, H, wcm: 12.5)
#let (P, rect, arr, txt, u) = (k.P, k.rect, k.arr, k.txt, k.u)

#set page(width: 12.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

// 普通 ×（KLOPP 队）
#let xmark(cx, cy, s: 8.0) = {
  draw.line(P(cx - s, cy - s), P(cx + s, cy + s), stroke: st(ink, 1.5pt))
  draw.line(P(cx - s, cy + s), P(cx + s, cy - s), stroke: st(ink, 1.5pt))
}
// 圆圈内 ×（EULER 队）
#let oxmark(cx, cy, r: 10.5) = {
  draw.circle(P(cx, cy), radius: r * u, stroke: st(ink, 1.5pt))
  xmark(cx, cy, s: 6.8)
}

// KLOPP 队 11 个 ×
#let xs = ((31, 148), (120, 113), (116, 202), (142, 164), (198, 208),
  (223, 109), (265, 146), (275, 269), (334, 176), (371, 117))
// EULER 队 11 个 ⊗
#let oxs = ((191, 52), (350, 67), (175, 69), (164, 105), (124, 142),
  (193, 151), (381, 151), (285, 201), (379, 210), (332, 232), (184, 249), (435, 143))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 球场外边线
  draw.rect(P(22, 20), P(477, 294), stroke: st(ink, 1.9pt))
  // 中线与中圈
  draw.line(P(249, 20), P(249, 294), stroke: st(ink, 1.9pt))
  draw.circle(P(249, 157), radius: 43 * u, stroke: st(ink, 1.9pt))
  // 左右禁区与小禁区
  draw.rect(P(22, 69), P(94, 250), stroke: st(ink, 1.9pt))
  draw.rect(P(22, 131), P(45, 187), stroke: st(ink, 1.9pt))
  draw.rect(P(405, 69), P(477, 250), stroke: st(ink, 1.9pt))
  draw.rect(P(454, 131), P(477, 187), stroke: st(ink, 1.9pt))

  // 以中场中心为原点的 x、y 坐标轴
  arr((249, 157), (336, 157), t: 1.1pt, scale: 0.55)
  arr((249, 157), (249, 72), t: 1.1pt, scale: 0.55)
  txt(236, 70, [y], size: 13pt)
  txt(356, 168, [x], size: 12pt)

  // 球员站位
  for p in xs { xmark(p.at(0), p.at(1)) }
  for p in oxs { oxmark(p.at(0), p.at(1)) }

  // 底部两队名牌
  draw.rect(P(91, 314), P(229, 344), stroke: st(ink, 1.7pt), radius: 2pt)
  txt(160, 329, [EULER], size: 17pt)
  draw.rect(P(273, 314), P(410, 344), stroke: st(ink, 1.7pt), radius: 2pt)
  txt(341, 329, [KLOPP], size: 17pt)
})
