// =====================================================================
// 图 9.8 —— 四棱锥形容器：俯视图 z+b_o 与剖面漏斗形 A(z)、α、b_o
// 原图：figures/fig9.8.png（596×363）
// 左：方形俯视图，四角对角汇聚于中心方孔 b_o；右：倒锥剖面，液面 A(z)。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 596
#let H = 363
#let k = kit(W, H, wcm: 10.0)
#let (P, txt, u) = (k.P, k.txt, k.u)

#set page(width: 10.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let blue = rgb("#1f77b4")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 左：俯视图 ============
  draw.rect(P(50, 95), P(400, 300), stroke: st(ink, 2.8pt))
  // 中心小方孔
  draw.rect(P(208, 168), P(236, 196), stroke: st(ink, 2.8pt))
  // 四条对角线
  draw.line(P(50, 95), P(208, 168), stroke: st(ink, 2.8pt))
  draw.line(P(400, 95), P(236, 168), stroke: st(ink, 2.8pt))
  draw.line(P(50, 300), P(208, 196), stroke: st(ink, 2.8pt))
  draw.line(P(400, 300), P(236, 196), stroke: st(ink, 2.8pt))
  // 顶部尺寸 z+b_O
  draw.line(P(40, 82), P(412, 82), stroke: st(ink, 3.2pt))
  draw.line(P(30, 95), P(55, 72), stroke: st(ink, 3.4pt))
  draw.line(P(422, 95), P(447, 72), stroke: st(ink, 3.4pt))
  txt(212, 42, [$z + b#sub[o]$], size: 26pt)
  // 底部尺寸 b_O
  draw.line(P(208, 238), P(236, 238), stroke: st(ink, 3.2pt))
  draw.line(P(198, 250), P(218, 230), stroke: st(ink, 3.4pt))
  draw.line(P(226, 250), P(246, 230), stroke: st(ink, 3.4pt))
  txt(224, 276, [$b#sub[o]$], size: 26pt)

  // ============ 右：倒锥剖面 ============
  draw.line(P(520, 70), P(650, 300), stroke: st(ink, 2.8pt))
  draw.line(P(885, 70), P(650, 300), stroke: st(ink, 2.8pt))
  // 液面
  draw.line(P(545, 110), P(860, 110), stroke: st(blue, 3.2pt))
  draw.line(P(718, 95), P(750, 95), P(734, 118), close: true, stroke: st(blue, 2.6pt))
  draw.line(P(723, 126), P(745, 126), stroke: st(blue, 2.4pt))
  draw.line(P(728, 132), P(740, 132), stroke: st(blue, 2.4pt))
  txt(470, 135, [$A(z)$], size: 26pt)
  // 角度 α
  let arc = ()
  for i in range(15) {
    let a = (-90 + i * 33 / 14) * calc.pi / 180
    arc.push(P(650 + 68 * calc.cos(a), 300 + 68 * calc.sin(a)))
  }
  draw.line(..arc, stroke: st(ink, 2.8pt))
  draw.line(P(650, 300), P(650, 200), stroke: st(ink, 2.4pt, dash: (2pt, 3pt)))
  txt(665, 252, [$alpha$], size: 22pt)
  // 底部尺寸 b_O
  draw.line(P(626, 325), P(676, 325), stroke: st(ink, 3.2pt))
  draw.line(P(618, 336), P(636, 314), stroke: st(ink, 3.4pt))
  draw.line(P(666, 336), P(684, 314), stroke: st(ink, 3.4pt))
  txt(650, 352, [$b#sub[o]$], size: 26pt)
  // z 箭头
  draw.line(P(800, 300), P(800, 180), stroke: st(ink, 3.4pt),
    mark: (end: "triangle", scale: 1.2, fill: ink))
  txt(818, 175, [$z$], size: 26pt)
})
