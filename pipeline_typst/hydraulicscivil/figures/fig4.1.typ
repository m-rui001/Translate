// =====================================================================
// 图 4.1 —— 正交曲线坐标系（流函数 ψ = const. 与势函数 φ = const.）
// 原图：figures/fig4.1.png（430×407）
// 三族 ψ 曲线（自左下向右上弯曲）与四族 φ 曲线正交相交，交点处标有直角弧与点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 430
#let H = 407
#let k = kit(W, H, wcm: 9.5)
#let (P, arr, txt, curve, u) = (k.P, k.arr, k.txt, k.curve, k.u)

#set page(width: 9.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

// 三族 ψ = const 曲线（自左下陡升、向右上趋平）
#let psi1 = ((30, 235), (55, 185), (85, 143), (125, 108), (175, 80), (235, 62), (300, 52), (370, 48), (425, 50))
#let psi2 = ((35, 278), (62, 235), (95, 196), (135, 162), (180, 136), (230, 116), (288, 102))
#let psi3 = ((30, 290), (60, 258), (95, 228), (135, 202), (180, 180), (230, 165), (285, 155), (345, 152), (395, 158))

// 四族 φ = const 曲线（自左上向右下）
#let phi4 = ((162, 30), (205, 62), (255, 100), (310, 145), (362, 190), (408, 228))
#let phi3 = ((68, 90), (95, 125), (130, 160), (170, 195), (215, 228), (260, 252), (300, 270))
#let phi2 = ((28, 155), (65, 185), (105, 215), (150, 245), (195, 275), (240, 300), (285, 322))
#let phi1 = ((130, 250), (150, 280), (172, 308), (195, 332), (216, 352))

// 直角标记（弧 + 点）
#let rightmark(cx, cy, r: 17) = {
  let pts = ()
  for i in range(9) {
    let a = (40 + 50 * i / 8) * calc.pi / 180
    pts.push(P(cx + r * calc.cos(a), cy + r * calc.sin(a)))
  }
  draw.line(..pts, stroke: st(ink, 1.1pt))
  draw.circle(P(cx + r * 0.72, cy + r * 0.70), radius: 2.2 * u, fill: ink)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴
  arr((105, 334), (105, 62), t: 1.8pt, scale: 1.0)
  arr((105, 334), (382, 334), t: 1.8pt, scale: 1.0)
  txt(84, 78, [y], size: 13pt, style: "italic")
  txt(392, 336, [x], size: 13pt, style: "italic")

  // 曲线网
  curve(psi1, stroke: st(ink, 1.5pt))
  curve(psi2, stroke: st(ink, 1.5pt))
  curve(psi3, stroke: st(ink, 1.5pt))
  curve(phi4, stroke: st(ink, 1.5pt))
  curve(phi3, stroke: st(ink, 1.5pt))
  curve(phi2, stroke: st(ink, 1.5pt))
  curve(phi1, stroke: st(ink, 1.5pt))

  // 正交标记
  rightmark(62, 226)
  rightmark(238, 128)
  rightmark(226, 214)

  // 曲线标注
  txt(263, 44, [ψ#sub[1]=const.], size: 15pt)
  txt(318, 88, [ψ#sub[2]], size: 15pt)
  txt(396, 157, [ψ#sub[3]], size: 15pt)
  txt(398, 222, [φ#sub[4]], size: 15pt)
  txt(336, 262, [φ#sub[3]], size: 15pt)
  txt(292, 307, [φ#sub[2]], size: 15pt)
  txt(283, 372, [φ#sub[1]=const.], size: 15pt)
})
