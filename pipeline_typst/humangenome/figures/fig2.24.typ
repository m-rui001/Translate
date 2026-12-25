// 图 2.24 —— 两个样本之间的期望差异数：2E(T₂)μL = 4NμL
// 原图 3587×1093，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 3587
#let H = 1093
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let rd = rgb("#e0403a")
  let bl = rgb("#3050d8")
  let h = 15pt
  txt(40, 360, "期望", size: h, anchor: "west")
  txt(40, 500, "差异数", size: h, anchor: "west")
  txt(40, 640, "= 2 E(T₂) μL", size: h, anchor: "west")
  txt(40, 790, "= 4N μL", size: h, anchor: "west")
  // 红树
  ln((720, 1010), (720, 180), stroke: st(rd, 5pt))
  ln((1020, 1010), (1020, 180), stroke: st(rd, 5pt))
  ln((720, 180), (1020, 180), stroke: st(rd, 5pt)); ln((870, 180), (870, 140), stroke: st(rd, 5pt))
  circle(720, 1010, 12, stroke: st(rd, 3pt))
  circle(1020, 1010, 12, stroke: st(rd, 3pt))
  for (x, y) in ((1020, 240), (720, 400), (1020, 500), (1020, 820), (720, 850)) { circle(x, y, 15, fill: bl) }
  arr((1350, 520), (1650, 520), col: ink, t: 4pt, scale: 0.9)
  // 两条黑色单倍型
  ln((1750, 400), (2500, 400), stroke: st(ink, 5pt))
  ln((1750, 660), (2500, 660), stroke: st(ink, 5pt))
  for (x, y) in ((1950, 400), (2250, 400), (1900, 660), (2100, 660), (2280, 660)) { circle(x, y, 18, fill: bl) }
  txt(3100, 160, "但实际的", size: h)
  txt(3160, 320, "数目", size: h)
  txt(3200, 480, "会变化", size: h)
})
