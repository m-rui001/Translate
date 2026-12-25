// ============================================================
// 图 3.1 均值的“抽样分布”（1000 个样本）
// 原图：ch03_ch03-0034_0_samplingdist-1.png（1344×960）
// 直方图：灰色柱体 + 黑色描边，y 轴 Frequency，x 轴 Calculated Mean。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1344
#let H = 960
#let k = kit(W, H, wcm: 11.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 11.0cm, height: 11.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

// 柱体：左边界 x、顶边 y（基线 y=740，每 20 频数约 127px）
#let bars = (
  (195, 731), (224, 731), (258, 714), (287, 701), (317, 708), (346, 681),
  (375, 695), (404, 642), (434, 603), (463, 544), (492, 459), (521, 499),
  (551, 446), (580, 303), (609, 361), (638, 257), (668, 179), (697, 250),
  (726, 322), (755, 198), (785, 433), (814, 388), (843, 499), (872, 472),
  (902, 616), (931, 544), (960, 636), (989, 662), (1019, 708), (1048, 727),
  (1077, 727), (1106, 727), (1136, 727), (1165, 732), (1194, 732),
)
#let bw = 27

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 柱体 ----
  for (x, y) in bars {
    draw.rect(P(x, y), P(x + bw, 740), fill: rgb("#c8c8c8"), stroke: st(rgb("#222222"), 0.5pt))
  }

  // ---- 坐标轴 ----
  ln((155, 191), (155, 740), stroke: st(ink, 0.7pt))
  ln((155, 740), (1224, 740), stroke: st(ink, 0.7pt))
  // y 轴刻度
  for (y, lab) in ((740, "0"), (613, "20"), (486, "40"), (358, "60"), (231, "80")) {
    ln((139, y), (155, y), stroke: st(ink, 0.7pt))
    txt(120, y, lab, size: 7pt, anchor: "east")
  }
  // x 轴刻度（0.5 间隔）
  for (x, lab) in ((404, "9.5"), (697, "10.0"), (989, "10.5")) {
    ln((x, 740), (x, 767), stroke: st(ink, 0.7pt))
    txt(x, 808, lab, size: 7pt)
  }
  ln((404, 767), (989, 767), stroke: st(ink, 0.7pt))

  // ---- 轴标题 ----
  txt(30, 430, [Frequency], size: 8pt, angle: -90deg)
  txt(680, 895, [Calculated Mean], size: 8pt)
})
