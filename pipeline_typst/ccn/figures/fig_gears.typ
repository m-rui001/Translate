// 齿轮示意：a) 大齿轮与小齿轮分离；b) 两齿轮啮合
#set page(width: 15cm, height: 5.20cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 742
#let H = 257
#let K = kit(W, H, wcm: 15.0)
#let (P, txt, ln, circle) = (K.P, K.txt, K.ln, K.circle)
// 齿轮轮廓：圆 + 周围梯形齿
#let gear(cx, cy, r, teeth, tooth) = {
  circle(cx, cy, r, fill: white, stroke: st(ink, 1.2pt))
  for i in range(teeth) {
    let a = 2 * calc.pi * i / teeth
    let p1 = (cx + (r - 2) * calc.cos(a - 0.10), cy + (r - 2) * calc.sin(a - 0.10))
    let p2 = (cx + (r + tooth) * calc.cos(a - 0.07), cy + (r + tooth) * calc.sin(a - 0.07))
    let p3 = (cx + (r + tooth) * calc.cos(a + 0.07), cy + (r + tooth) * calc.sin(a + 0.07))
    let p4 = (cx + (r - 2) * calc.cos(a + 0.10), cy + (r - 2) * calc.sin(a + 0.10))
    draw.line(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)), P(p3.at(0), p3.at(1)), P(p4.at(0), p4.at(1)), stroke: st(ink, 1.2pt), fill: white, close: true)
  }
  circle(cx, cy, 5, fill: white, stroke: st(ink, 1.2pt))
}
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  txt(18, 22, [a)], size: 10pt)
  gear(120, 135, 96, 14, 12)
  gear(330, 165, 34, 8, 8)
  txt(470, 22, [b)], size: 10pt)
  gear(560, 130, 96, 14, 12)
  gear(700, 150, 34, 8, 8)
})
