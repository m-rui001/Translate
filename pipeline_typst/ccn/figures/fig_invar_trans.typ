// 不变性转换层级：V1 → V2 → V4 → IT 的逐层汇聚示意
#set page(width: 12cm, height: 12.60cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(483, 507, wcm: 12.0)
#let (P, txt, ln, circle, arr) = (K.P, K.txt, K.ln, K.circle, K.arr)
#let layer(y, label) = {
  draw.line(P(70, y), P(430, y), P(500, y + 56), P(140, y + 56), close: true, stroke: st(ink, 1.2pt), fill: rgb("#f5f5f5"))
  txt(478, y + 28, label, size: 11pt)
}
#context canvas({
  draw.rect(P(0,0), P(483,507), fill: white, stroke: none)
  layer(18, [IT]); layer(140, [V4]); layer(258, [V2]); layer(376, [V1])
  draw.circle(P(270, 58), radius: 42 * K.u, fill: white, stroke: st(ink, 1.0pt))
  for x in (200, 330) { draw.circle(P(x, 180), radius: 34 * K.u, fill: white, stroke: st(ink, 1.0pt)) }
  for x in (170, 280, 380) { draw.circle(P(x, 298), radius: 26 * K.u, fill: white, stroke: st(ink, 1.0pt)) }
  for x in (150, 260, 360) { draw.circle(P(x, 404), radius: 22 * K.u, fill: white, stroke: st(ink, 1.0pt)) }
  for (x1, x2) in ((200, 240), (330, 300)) { ln((x1, 154), (x2, 100), stroke: st(ink, 0.8pt)) }
  for (x1, x2) in ((170, 180), (280, 260), (380, 350)) { ln((x1, 272), (x2, 214), stroke: st(ink, 0.8pt)) }
  for (x1, x2) in ((150, 160), (260, 250), (360, 350)) { ln((x1, 390), (x2, 324), stroke: st(ink, 0.8pt)) }
  arr((30, 466), (30, 30), t: 1.0pt, scale: 0.4)
  for x in (130, 235, 335) {
    ln((x, 424), (x + 22, 424), stroke: st(ink, 0.8pt)); ln((x + 11, 414), (x + 11, 434), stroke: st(ink, 0.8pt))
  }
})
