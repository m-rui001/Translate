// =====================================================================
// 图 10.31 —— 两块边长为 L、间距为 0.7L 的平行正方形板（1 与 2）
// 原图：figures/fig10-31-zh.png（773×312）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 773
#let H = 312
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.0pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上板 1 =================
  let p1 = ((45, 125), (240, 30), (495, 40), (290, 138))
  pl(p1, fill: white, stroke: st(ink, 2.4pt), close: true)
  // 阴影短线
  for i in range(0, 8) {
    pl(((95 + i * 10, 115 - i * 2), (185 + i * 10, 110 - i * 2)), stroke: st(ink, 0.9pt))
  }
  txt(270, 80, [1], size: 11pt)

  // ================= 下板 2 =================
  let p2 = ((290, 275), (575, 275), (750, 190), (480, 185))
  pl(p2, fill: white, stroke: st(ink, 2.4pt), close: true)
  // 阴影短线
  for i in range(0, 10) {
    pl(((340 + i * 14, 255 - i * 1), (470 + i * 12, 250 - i * 1)), stroke: st(ink, 0.9pt))
  }
  txt(540, 240, [2], size: 11pt)

  // 小板标记符号（两板边缘的小方形）
  rect(285, 138, 305, 160, fill: white, stroke: st(ink, 1.2pt))
  rect(495, 160, 515, 182, fill: white, stroke: st(ink, 1.2pt))

  // 竖直虚线（连接两板对应角）
  pl(((495, 40), (495, 185)), stroke: st(ink, 1.6pt, dash: (10pt, 6pt)))
  pl(((305, 155), (305, 275)), stroke: st(ink, 1.6pt, dash: (10pt, 6pt)))

  // ================= 尺寸标注 =================
  // 水平间距 L
  pl(((45, 135), (45, 190)), stroke: st(ink, 1.1pt))
  pl(((290, 138), (290, 190)), stroke: st(ink, 1.1pt))
  arr((45, 175), (165, 175), t: 1.3pt, scale: 0.6)
  arr((290, 175), (185, 175), t: 1.3pt, scale: 0.6)
  txt(175, 180, [$L$], size: 10pt)

  // 竖直间距 0.7 L
  pl(((515, 40), (585, 40)), stroke: st(ink, 1.1pt))
  pl(((515, 185), (585, 185)), stroke: st(ink, 1.1pt))
  arr((570, 45), (570, 110), t: 1.3pt, scale: 0.55)
  arr((570, 180), (570, 120), t: 1.3pt, scale: 0.55)
  txt(530, 105, [0.7 $L$], size: 10pt)
})
