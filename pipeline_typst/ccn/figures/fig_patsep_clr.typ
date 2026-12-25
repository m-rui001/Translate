// 模式分离互补学习：海马（A/B 分离编码）与皮层（A/B 重叠表征）
#set page(width: 10cm, height: 15.37cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(285, 438, wcm: 10.0)
#let (P, txt, rect, ln, circle, arr, curve) = (K.P, K.txt, K.rect, K.ln, K.circle, K.arr, K.curve)
#context canvas({
  draw.rect(P(0,0), P(285,438), fill: white, stroke: none)
  // 上方 Hippocampus 框
  rect(20, 20, 265, 190, fill: rgb("#fafafa"), stroke: st(ink, 1.4pt))
  txt(100, 40, [海马], size: 9pt)
  // 散布灰点
  for i in range(40) {
    circle(40 + calc.rem(i * 47, 210), 60 + calc.rem(i * 31, 115), 4, fill: rgb("#a0a0a0"), stroke: st(ink, 0.5pt))
  }
  // A 红点簇与 B 橙点簇
  circle(80, 90, 20, fill: rgb("#f5c6c6"), stroke: st(rgb("#c62828"), 1.0pt))
  circle(200, 132, 20, fill: rgb("#f5d6a0"), stroke: st(rgb("#c88020"), 1.0pt))
  txt(76, 90, [A], size: 8pt); txt(196, 132, [B], size: 8pt)
  for (dx, dy) in ((-8, -4), (4, -6), (-2, 8)) { circle(80 + dx, 90 + dy, 3, fill: rgb("#e53935")) }
  for (dx, dy) in ((-8, -4), (4, -6), (-2, 8)) { circle(200 + dx, 132 + dy, 3, fill: rgb("#f0a030")) }
  // 下方 Cortex 框
  rect(20, 230, 265, 420, fill: rgb("#fafafa"), stroke: st(ink, 1.4pt))
  txt(100, 250, [皮层], size: 9pt)
  // 两个重叠大椭圆 A、B
  draw.circle(P(115, 335), radius: 85 * K.u, fill: rgb("#f5c6c688"), stroke: st(ink, 1.2pt))
  draw.circle(P(175, 335), radius: 85 * K.u, fill: rgb("#f5d6a088"), stroke: st(ink, 1.2pt))
  txt(80, 300, [A], size: 9pt); txt(220, 300, [B], size: 9pt)
  // 内部点：红/橙/灰
  for i in range(14) {
    circle(60 + calc.rem(i * 23, 70), 320 + calc.rem(i * 17, 70), 4, fill: rgb("#e53935"))
  }
  for i in range(14) {
    circle(160 + calc.rem(i * 27, 70), 320 + calc.rem(i * 19, 70), 4, fill: rgb("#f0a030"))
  }
  // 从海马 A/B 到皮层重叠区的连线
  ln((80, 110), (100, 255), stroke: st(ink, 1.0pt))
  ln((200, 152), (180, 255), stroke: st(ink, 1.0pt))
})
