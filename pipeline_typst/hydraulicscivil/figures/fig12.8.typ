// =====================================================================
// 图 12.8 —— 倾斜管段微元 dx 的受力与动量平衡（含重力与壁面切应力）
// 原图：figures/fig12.8.png（1089×475）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1089
#let H = 475
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let dash-pat = (7pt, 4pt)

// 沿管轴倾斜排列的文字
#let T(x, y, body, size: 13pt, ang: 15deg) = {
  draw.content(P(x, y), anchor: "center",
    rotate(ang, reflow: true, text(size: size, body)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 管轴线（虚线，向右下倾斜）与右端水平参考线
  draw.line(P(15, 72), P(1020, 340), stroke: st(ink, 1.4pt, dash: dash-pat))
  draw.line(P(860, 395), P(1020, 395), stroke: st(ink, 1.4pt, dash: dash-pat))
  draw.line(P(930, 365), P(930, 395), stroke: st(ink, 1.2pt))

  // 控制体微元（灰色平行四边形）
  pl(((395, 175), (560, 210), (540, 305), (375, 270)),
    stroke: st(ink, 1.3pt, dash: (3pt, 2pt)), fill: rgb("#e8e8e8"), close: true)

  // 面板上的力与箭头
  arr((100, 110), (390, 190), t: 1.4pt, scale: 0.65)
  arr((600, 245), (665, 265), t: 1.4pt, scale: 0.65)
  arr((450, 125), (558, 165), t: 1.4pt, scale: 0.65)
  arr((520, 185), (405, 213), t: 1.2pt, scale: 0.55)
  arr((440, 272), (525, 290), t: 1.2pt, scale: 0.55)
  arr((490, 210), (490, 240), t: 1.2pt, scale: 0.55)

  // 微元长度 dx
  draw.line(P(340, 290), P(520, 340), stroke: st(ink, 1.2pt))
  draw.line(P(340, 290), P(350, 302), stroke: st(ink, 1.2pt))
  draw.line(P(520, 340), P(530, 352), stroke: st(ink, 1.2pt))
  txt(440, 315, [$d x$], size: 13pt)

  // 倾角 δ
  txt(945, 372, [$δ$], size: 15pt)

  // 表达式（沿管轴倾斜）
  T(145, 62, [$ρ A (v (∂ v)/(∂ x) + (∂ v)/(∂ t)) (−(d x)/2)$], size: 12.5pt, ang: 15deg)
  T(140, 165, [$p + (∂ p)/(∂ x) (−(d x)/2)$], size: 12.5pt, ang: 15deg)
  T(470, 80, [$F_G = −ρ g A d x sin δ$], size: 12.5pt, ang: 15deg)
  T(760, 245, [$ρ A (v (∂ v)/(∂ x) + (∂ v)/(∂ t)) (+(d x)/2)$], size: 12.5pt, ang: 15deg)
  T(780, 355, [$p + (∂ p)/(∂ x) (+(d x)/2)$], size: 12.5pt, ang: 15deg)

  // 标注
  txt(470, 160, [$τ_0$], size: 12pt)
  txt(430, 285, [$τ_0$], size: 12pt)
  txt(510, 225, [$w$], size: 13pt)
  txt(585, 225, [$p A$], size: 12pt)
})
