// Kobatake & Tanaka 1994 形状偏好：V2 / V4 / posterior IT / anterior IT 四列形状示意
#set page(width: 15cm, height: 9.20cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(1306, 801, wcm: 15.0)
#let (P, txt, rect, ln, circle, curve) = (K.P, K.txt, K.rect, K.ln, K.circle, K.curve)
#let icon(kind, cx, cy) = {
  if kind == 0 { curve(((cx - 22, cy + 22), (cx - 22, cy - 22), (cx + 22, cy)), stroke: none, fill: ink, close: true) }
  else if kind == 1 { circle(cx, cy, 22, fill: white, stroke: st(ink, 1.6pt)); circle(cx, cy, 11, fill: white, stroke: st(ink, 1.3pt)); circle(cx, cy, 4, fill: ink) }
  else if kind == 2 { for i in range(10) { let a = 2 * calc.pi * i / 10; ln((cx + 8 * calc.cos(a), cy + 8 * calc.sin(a)), (cx + 24 * calc.cos(a), cy + 24 * calc.sin(a)), stroke: st(ink, 1.4pt)) } }
  else if kind == 3 { circle(cx, cy, 20, fill: white, stroke: st(ink, 1.4pt)); circle(cx - 5, cy - 4, 6, fill: ink) }
  else if kind == 4 { circle(cx, cy - 4, 17, fill: white, stroke: st(ink, 1.4pt)); ln((cx, cy + 13), (cx, cy + 26), stroke: st(ink, 1.4pt)) }
  else if kind == 5 { ln((cx - 20, cy), (cx + 20, cy), stroke: st(ink, 1.8pt)); ln((cx, cy - 20), (cx, cy + 20), stroke: st(ink, 1.8pt)) }
  else if kind == 6 { rect(cx - 20, cy - 16, cx + 20, cy + 16, fill: white, stroke: st(ink, 1.4pt)); ln((cx - 20, cy), (cx + 20, cy), stroke: st(ink, 1.0pt)); ln((cx, cy - 16), (cx, cy + 16), stroke: st(ink, 1.0pt)) }
  else if kind == 7 { curve(((cx - 18, cy), (cx - 10, cy - 18), (cx + 8, cy - 14), (cx + 18, cy), (cx + 8, cy + 18), (cx - 10, cy + 14)), stroke: none, fill: ink, close: true) }
  else if kind == 8 { circle(cx, cy, 20, fill: white, stroke: st(ink, 1.4pt)); circle(cx, cy, 4, fill: ink); for i in range(6) { let a = 2 * calc.pi * i / 6; circle(cx + 12 * calc.cos(a), cy + 12 * calc.sin(a), 2, fill: ink) } }
  else if kind == 9 { rect(cx - 18, cy - 18, cx + 18, cy + 18, fill: white, stroke: st(ink, 1.4pt)); for i in range(4) { ln((cx - 16 + i * 8, cy + 16), (cx - 4 + i * 8, cy - 16), stroke: st(ink, 1.0pt)) } }
  else if kind == 10 { circle(cx, cy, 18, fill: white, stroke: st(ink, 1.4pt)); circle(cx, cy, 7, fill: ink) }
  else if kind == 11 { curve(((cx - 18, cy - 16), (cx - 2, cy - 10), (cx + 6, cy), (cx - 2, cy + 10), (cx - 18, cy + 16), (cx - 10, cy)), stroke: st(ink, 1.6pt), close: false) }
  else { circle(cx, cy, 17, fill: white, stroke: st(ink, 1.4pt)) }
}
#context canvas({
  draw.rect(P(0,0), P(1306,801), fill: white, stroke: none)
  let heads = ("V2", "V4", "IT 后部", "IT 前部")
  let cw = 310.0
  for c in range(4) {
    let x0 = 20 + c * cw
    txt(x0 + cw / 2 - 10, 46, heads.at(c), size: 11pt)
    rect(x0, 62, x0 + cw - 12, 68, stroke: st(ink, 0.8pt))
    ln((x0 + cw - 12, 30), (x0 + cw - 12, 780), stroke: st(ink, 0.8pt))
  }
  ln((20, 780), (20 + 4 * cw - 12, 780), stroke: st(ink, 0.8pt))
  let grids = (
    (0,1,2,3,4,5,6,7,8,9,10,11),
    (3,4,2,5,8,9,12,6,10,11,4,0),
    (5,6,7,12,9,2,4,8,3,11,10,1),
    (10,11,6,8,1,3,12,0,9,4,2,5),
  )
  for c in range(4) {
    for k in range(12) {
      let col = calc.rem(k, 3)
      let row = calc.floor(k / 3)
      icon(grids.at(c).at(k), 20 + c * cw + 60 + col * 85, 150 + row * 130)
    }
  }
})
