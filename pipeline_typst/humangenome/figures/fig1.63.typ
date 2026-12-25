// 图 1.63 —— 软骨发育不全发生率随父亲年龄增加（1987）
// 原图 391×362
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 391
#let H = 362
#let wcm = 8.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(195, 28, "Achondroplasia", size: 7.7pt, weight: "bold")
  txt(195, 55, "n = 152", size: 7.1pt)
  let ox = 70
  let oy = 290
  let sx = 4.6
  let sy = 36
  arr((ox, oy), (370, oy), col: ink, t: 1.4pt, scale: 0.3)
  arr((ox, oy), (ox, 70), col: ink, t: 1.4pt, scale: 0.3)
  for i in range(7) {
    let y = oy - i * sy
    ln((ox - 4, y), (ox, y), stroke: st(ink, 1.2pt))
  }
  for i in range(5) {
    let x = ox + (i + 1) * 40
    ln((x, oy), (x, oy + 5), stroke: st(ink, 1.2pt))
  }
  txt(34, 170, "O/E", size: 7.1pt)
  txt(ox + 70, oy + 34, "22", size: 6.5pt)
  txt(ox + 125, oy + 34, "32", size: 6.5pt)
  txt(ox + 175, oy + 34, "42", size: 6.5pt)
  txt(ox + 220, oy + 34, "52", size: 6.5pt)
  txt(220, 355, "PATERNAL AGE", size: 7.1pt)
  txt(52, 150, "6.0", size: 6pt)
  txt(52, 205, "4.0", size: 6pt)
  txt(52, 250, "2.0", size: 6pt)
  txt(60, 285, "0", size: 6pt)
  // 折线：步进线与平滑线
  pl(((ox, oy), (ox + 60, oy - 4), (ox + 75, oy - 0), (ox + 140, oy - 18), (ox + 148, oy - 55), (ox + 165, oy - 55), (ox + 180, oy - 96), (ox + 200, oy - 96), (ox + 230, oy - 155)), stroke: st(ink, 1.4pt))
  curve(((ox, oy), (ox + 70, oy - 10), (ox + 140, oy - 24), (ox + 175, oy - 84), (ox + 200, oy - 100), (ox + 225, oy - 145), (ox + 280, oy - 150)), stroke: st(ink, 1.2pt))
  curve(((ox + 60, oy - 8), (ox + 85, oy + 2)), stroke: st(ink, 1.2pt))
})
