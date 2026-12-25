// =====================================================================
// 图 9.6 —— 变截面水箱：水平薄层 A_R(z)·dz 与流量 Q(z)
// 原图：figures/fig9.6.png（647×321）
// 梯形断面水箱，顶部液面；灰色薄层厚 dz，面积 A_R(z)；z 轴向上，Q(z) 向右。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 647
#let H = 321
#let k = kit(W, H, wcm: 12.5)
#let (P, txt, u) = (k.P, k.txt, k.u)

#set page(width: 12.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let blue = rgb("#1f77b4")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 梯形水箱壁与底
  draw.line(P(28, 25), P(165, 262), stroke: st(ink, 3.6pt))
  draw.line(P(165, 262), P(470, 262), stroke: st(ink, 3.6pt))
  draw.line(P(470, 262), P(585, 25), stroke: st(ink, 3.6pt))

  // 顶部液面
  draw.line(P(0, 38), P(580, 38), stroke: st(blue, 3.4pt))
  draw.line(P(385, 25), P(417, 25), P(401, 50), close: true, stroke: st(blue, 2.6pt))
  draw.line(P(391, 58), P(411, 58), stroke: st(blue, 2.4pt))
  draw.line(P(395, 66), P(407, 66), stroke: st(blue, 2.4pt))

  // 灰色薄层 A_R(z)·dz
  draw.line(P(40, 42), P(570, 42), P(562, 70), P(48, 70), close: true,
    fill: rgb("#dcdcdc"), stroke: none)
  draw.line(P(45, 70), P(565, 70), stroke: st(blue, 3.2pt))
  txt(195, 58, [$A_R (z)$], size: 25pt)

  // dz 标注
  draw.line(P(588, 42), P(588, 74), stroke: st(ink, 3.4pt))
  draw.line(P(575, 48), P(602, 36), stroke: st(ink, 3.4pt))
  draw.line(P(575, 80), P(602, 68), stroke: st(ink, 3.4pt))
  txt(612, 55, [$d z$], size: 22pt)

  // 取出 Q(z) 流出块
  draw.line(P(470, 185), P(510, 185), stroke: st(white, 12pt))
  draw.line(P(470, 220), P(510, 220), stroke: st(white, 12pt))
  draw.line(P(470, 185), P(510, 185), stroke: st(ink, 3.2pt))
  draw.line(P(470, 220), P(510, 220), stroke: st(ink, 3.2pt))
  // z 轴
  draw.line(P(470, 190), P(470, 150), stroke: st(ink, 3.4pt),
    mark: (end: "triangle", scale: 1.1, fill: ink))
  txt(448, 145, [$z$], size: 25pt)
  draw.line(P(455, 202), P(485, 202), stroke: st(ink, 3.2pt))
  // Q(z) 箭头
  draw.line(P(545, 225), P(640, 225), stroke: st(ink, 3.6pt),
    mark: (end: "triangle", scale: 1.2, fill: ink))
  txt(585, 258, [$Q(z)$], size: 25pt)
})
