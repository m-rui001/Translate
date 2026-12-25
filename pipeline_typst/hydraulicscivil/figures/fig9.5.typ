// =====================================================================
// 图 9.5 —— 水箱三角形薄壁堰/孔口：b(h_T)、b(h')、2α 与 h_B、h_T
// 原图：figures/fig9.5.png（659×630）
// 两侧虚线为水箱壁，底部实线；倒三角孔口顶宽 b(h_T)，下部宽 b(h')，顶角 2α。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 659
#let H = 630
#let k = kit(W, H, wcm: 10.5)
#let (P, txt, u) = (k.P, k.txt, k.u)

#set page(width: 10.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let blue = rgb("#1f77b4")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 水箱（虚线壁 + 实线底）
  draw.line(P(55, 35), P(55, 585), stroke: st(ink, 3.0pt, dash: (7pt, 5pt)))
  draw.line(P(566, 35), P(566, 585), stroke: st(ink, 3.0pt, dash: (7pt, 5pt)))
  draw.line(P(55, 588), P(566, 588), stroke: st(ink, 3.4pt))
  // 水面
  draw.line(P(30, 70), P(610, 70), stroke: st(blue, 3.4pt))
  draw.line(P(430, 55), P(462, 55), P(446, 80), close: true, stroke: st(blue, 2.6pt))
  draw.line(P(436, 88), P(456, 88), stroke: st(blue, 2.4pt))
  draw.line(P(440, 96), P(452, 96), stroke: st(blue, 2.4pt))

  // h' 箭头
  draw.line(P(348, 75), P(348, 130), stroke: st(ink, 3.2pt),
    mark: (end: "triangle", scale: 1.2, fill: ink))
  txt(378, 130, [$h'$], size: 26pt)

  // h_B 尺寸
  draw.line(P(170, 70), P(170, 530), stroke: st(ink, 3.0pt))
  draw.line(P(152, 76), P(190, 60), stroke: st(ink, 3.0pt))
  draw.line(P(152, 536), P(190, 520), stroke: st(ink, 3.0pt))
  txt(145, 315, [$h#sub[B]$], size: 26pt)

  // h_T 尺寸
  draw.line(P(510, 70), P(510, 315), stroke: st(ink, 3.0pt))
  draw.line(P(492, 76), P(530, 60), stroke: st(ink, 3.0pt))
  draw.line(P(492, 321), P(530, 305), stroke: st(ink, 3.0pt))
  txt(525, 180, [$h#sub[T]$], size: 26pt)

  // 倒三角孔口
  draw.line(P(200, 290), P(450, 290), stroke: st(ink, 3.4pt))
  draw.line(P(200, 290), P(328, 545), stroke: st(ink, 3.4pt))
  draw.line(P(450, 290), P(328, 545), stroke: st(ink, 3.4pt))
  // 顶宽 b(h_T)
  draw.line(P(198, 268), P(468, 268), stroke: st(ink, 3.0pt))
  draw.line(P(188, 292), P(212, 262), stroke: st(ink, 3.4pt))
  draw.line(P(440, 282), P(465, 252), stroke: st(ink, 3.4pt))
  txt(330, 255, [$b(h#sub[T])$], size: 25pt)
  // b(h')
  draw.line(P(250, 388), P(420, 388), stroke: st(ink, 3.0pt, dash: (6pt, 5pt)))
  draw.line(P(242, 400), P(262, 376), stroke: st(ink, 3.4pt))
  draw.line(P(410, 400), P(430, 376), stroke: st(ink, 3.4pt))
  txt(330, 355, [$b(h')$], size: 25pt)
  // 2α 圆弧
  let arc = ()
  for i in range(25) {
    let a = (140 + i * 100 / 24) * calc.pi / 180
    arc.push(P(328 + 82 * calc.cos(a), 478 - 82 * calc.sin(a)))
  }
  draw.line(..arc, stroke: st(ink, 3.0pt))
  txt(328, 482, [$2 alpha$], size: 25pt)
})
