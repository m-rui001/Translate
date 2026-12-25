// =====================================================================
// 图 2.8 —— 左：脉冲响应 T(t)；右：阶跃后温度分布 T(x)
// 原图：figures/fig2.8.png（1052×289）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1052
#let H = 289
#let k = kit(W, H, wcm: 14.0)
#let (P, arr, txt, curve, u) = (k.P, k.arr, k.txt, k.curve, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

// 左图钟形曲线取样点（按原图逐点量取）
#let bell = ((50, 214), (60, 204), (71, 207), (100, 184), (120, 161), (140, 134),
  (160, 107), (180, 81), (200, 61), (220, 50), (240, 58), (260, 77),
  (280, 102), (300, 130), (320, 157), (340, 181), (360, 199), (374, 209))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 左图 ----------
  arr((51, 211), (51, 32), t: 1.2pt, scale: 0.7)
  arr((51, 211), (392, 211), t: 1.2pt, scale: 0.7)
  txt(21, 36, [T], size: 12pt)
  txt(400, 208, [t], size: 12pt)
  curve(bell, stroke: st(ink, 1.3pt))

  // ---------- 右图 ----------
  arr((651, 211), (651, 32), t: 1.2pt, scale: 0.7)
  arr((651, 211), (1002, 211), t: 1.2pt, scale: 0.7)
  txt(615, 36, [T], size: 12pt)
  txt(1014, 207, [x], size: 12pt)
  draw.line(P(654, 216), P(1010, 88), stroke: st(ink, 1.3pt))
})
