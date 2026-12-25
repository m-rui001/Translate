// =====================================================================
// 图 9.7 —— 例题：水位下降容器（含英文题干与容器/孔口尺寸示意）
// 原图：figures/fig9.7.png（1227×1044）为原书页面截屏（右侧文字被裁切）。
// 容器截面积 A_C = 3.0 m²，孔口 A_O = 7.854×10⁻³ m²，μ = 0.65，
// 水位从 4.0 m 降至 2.0 m。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1227
#let H = 1044
#let k = kit(W, H, wcm: 14.0)
#let (P, txt, curve, u) = (k.P, k.txt, k.curve, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let blue = rgb("#1f77b4")
#let olive = rgb("#a4ac8e")

#let wtri(x, y) = {
  draw.line(P(x - 22, y - 4), P(x + 22, y - 4), P(x, y + 24), close: true,
    stroke: st(blue, 2.4pt))
  draw.line(P(x - 15, y + 34), P(x + 15, y + 34), stroke: st(blue, 2.2pt))
  draw.line(P(x - 15, y + 32), P(x - 30, y + 32), stroke: st(blue, 2.2pt))
  draw.line(P(x + 15, y + 32), P(x + 30, y + 32), stroke: st(blue, 2.2pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 上部文字 ============
  draw.rect(P(28, 25), P(198, 68), fill: olive, stroke: none)
  txt(38, 52, [示例], size: 17pt, anchor: "west")
  txt(22, 130, [水位下降的容器出流], size: 16pt, anchor: "west")
  txt(22, 196, [本例中，容器底面积 $A#sub[C] = 3.0 "m"^2$ 与水位无关（式 9.7），这使问题简化。], size: 10.5pt, anchor: "west")
  txt(22, 248, [水面从 $z#sub[T]$ 降至 $z#sub[B] = 2.0$ m；开口面积 $A#sub[O] = 7.854 times 10^(-3) "m"^2$，$mu = 0.65$。], size: 10.5pt, anchor: "west")
  txt(22, 300, [求水面从 4.0 m 降至 2.0 m 需要多长时间？], size: 11pt, anchor: "west")

  // ============ 容器 ============
  draw.line(P(258, 430), P(258, 990), stroke: st(ink, 2.6pt))
  draw.line(P(662, 430), P(662, 990), stroke: st(ink, 2.6pt))
  draw.line(P(258, 990), P(662, 990), stroke: st(ink, 2.6pt))
  // 灰色区域（初始水位到 z_B 之间）
  draw.rect(P(260, 468), P(660, 605), fill: rgb("#d9d9d9"), stroke: none)
  // 初始水面
  draw.line(P(258, 468), P(662, 468), stroke: st(blue, 3.0pt))
  wtri(585, 464)
  // 下降后水位（蓝虚线）
  draw.line(P(258, 605), P(662, 605), stroke: st(blue, 2.6pt, dash: (5pt, 4pt)))
  wtri(585, 601)
  // 下降箭头
  draw.line(P(380, 470), P(380, 614), stroke: st(blue, 3.2pt),
    mark: (end: "triangle", scale: 1.2, fill: blue))

  // z_T 与 z_B、z 箭头
  draw.line(P(418, 870), P(418, 472), stroke: st(ink, 2.4pt),
    mark: (end: "triangle", scale: 1.1, fill: ink))
  draw.line(P(405, 860), P(430, 860), stroke: st(ink, 2.2pt))
  txt(392, 665, [$z#sub[T]$], size: 24pt)
  draw.line(P(460, 870), P(460, 612), stroke: st(ink, 2.4pt),
    mark: (end: "triangle", scale: 1.1, fill: ink))
  txt(472, 732, [$z#sub[B]$], size: 24pt)
  draw.line(P(500, 870), P(500, 790), stroke: st(ink, 2.4pt),
    mark: (end: "triangle", scale: 1.1, fill: ink))
  txt(486, 790, [$z$], size: 24pt)
  draw.line(P(420, 870), P(820, 870), stroke: st(ink, 2.2pt, dash: (7pt, 5pt)))
  draw.line(P(420, 863), P(820, 863), stroke: st(ink, 2.2pt, dash: (7pt, 5pt)))

  // 出口流线
  curve(((662, 825), (720, 828), (760, 840), (800, 852)),
    stroke: st(blue, 3.0pt))
  curve(((662, 905), (720, 900), (760, 889), (800, 878)),
    stroke: st(blue, 3.0pt))
  draw.line(P(662, 905), P(662, 990), stroke: st(ink, 2.6pt))

  // A_O 尺寸
  draw.line(P(628, 825), P(628, 908), stroke: st(ink, 2.4pt))
  draw.line(P(618, 833), P(638, 817), stroke: st(ink, 2.4pt))
  draw.line(P(618, 916), P(638, 900), stroke: st(ink, 2.4pt))
  txt(608, 872, [$A#sub[O]$], size: 22pt)

  // 出口段与 A_1
  draw.rect(P(820, 820), P(842, 905), stroke: st(ink, 2.6pt))
  draw.line(P(800, 850), P(800, 882), stroke: st(ink, 2.4pt))
  draw.line(P(790, 857), P(810, 841), stroke: st(ink, 2.4pt))
  draw.line(P(790, 889), P(810, 873), stroke: st(ink, 2.4pt))
  txt(790, 862, [$A#sub[1]$], size: 22pt)
  // b_O 与 h_O
  draw.line(P(850, 820), P(878, 820), stroke: st(ink, 2.6pt))
  draw.line(P(850, 905), P(878, 905), stroke: st(ink, 2.6pt))
  draw.line(P(850, 820), P(850, 905), stroke: st(ink, 2.6pt))
  draw.line(P(878, 820), P(878, 905), stroke: st(ink, 2.6pt))
  txt(890, 870, [$h#sub[o]$], size: 22pt)
  txt(858, 940, [$b#sub[o]$], size: 22pt)
  draw.line(P(870, 825), P(870, 905), stroke: st(ink, 2.2pt))
  draw.line(P(862, 832), P(878, 816), stroke: st(ink, 2.2pt))
  draw.line(P(862, 915), P(878, 899), stroke: st(ink, 2.2pt))
})
