// 皮层锥体神经元形态：顶树突、胞体、基底树突与长轴突
#set page(width: 8cm, height: 26.06cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 559
#let H = 1821
#let K = kit(W, H, wcm: 8.0)
#let (P, txt, rect, ln, curve, arr) = (K.P, K.txt, K.rect, K.ln, K.curve, K.arr)
#let branch(x, y, ang, len, depth, col) = {
  if depth > 0 and len > 3 {
    let x2 = x + len * calc.cos(ang)
    let y2 = y + len * calc.sin(ang)
    curve(((x, y), ((x + x2) / 2 + 2, (y + y2) / 2 - 2), (x2, y2)), stroke: st(col, 0.7pt))
    branch(x2, y2, ang - 0.42, len * 0.75, depth - 1, col)
    branch(x2, y2, ang + 0.36, len * 0.72, depth - 1, col)
  }
}
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  let cx = 220.0
  let cy = 700.0
  // 顶树突主干
  curve(((cx, cy), (cx + 10, 560), (cx - 6, 400), (cx + 8, 250), (cx, 150)), stroke: st(ink, 1.5pt))
  // 顶树突分支簇
  for k in range(12) {
    let y = 190 + k * 30
    if y < 660 {
      branch(cx, y, -0.85 + (calc.rem(k, 3) - 1) * 0.25, 44, 3, ink)
      branch(cx, y, 3.3 + (calc.rem(k, 3) - 1) * 0.2, 38, 3, ink)
    }
  }
  // 胞体（梭形）
  curve(((cx, 660), (cx + 26, 700), (cx + 10, 760), (cx, 790), (cx - 12, 760), (cx - 28, 700)), stroke: st(ink, 1.5pt), fill: rgb("#eeeeee"), close: true)
  // 基底树突
  for k in range(9) {
    let y = 770 + calc.rem(k, 3) * 14
    let a = -0.6 + k * 0.22
    branch(cx, y, 0.3 + a * 0.4, 46, 4, ink)
    if k > 4 { branch(cx, y, 2.8 - a * 0.3, 36, 3, ink) }
  }
  // 长轴突
  curve(((cx, 790), (cx + 6, 1000), (cx - 4, 1300), (cx + 8, 1560), (cx, 1720)), stroke: st(ink, 1.2pt))
  for k in range(8) {
    if k == 3 { branch(cx, 980 + k * 70, 0.7, 30, 2, ink) }
  }
  // 标注
  txt(300, 330, [树突], size: 9pt)
  arr((298, 330), (256, 350), t: 0.5pt, scale: 0.3)
  txt(300, 740, [细胞], size: 9pt)
  txt(300, 760, [胞体], size: 9pt)
  arr((298, 742), (252, 730), t: 0.5pt, scale: 0.3)
  txt(300, 1430, [轴突], size: 9pt)
  arr((298, 1430), (242, 1400), t: 0.5pt, scale: 0.3)
})
