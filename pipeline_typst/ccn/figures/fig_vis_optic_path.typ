// 视觉通路：视野、鼻侧/颞侧视网膜、视交叉、LGN 与 V1/V2/V4
#set page(width: 15cm, height: 6.88cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(604, 277, wcm: 15.0)
#let (P, txt, ln, curve, circle, arr) = (K.P, K.txt, K.ln, K.curve, K.circle, K.arr)
#context canvas({
  draw.rect(P(0,0), P(604,277), fill: white, stroke: none)
  // 视野弧
  curve(((70, 30), (32, 130), (70, 230)), stroke: st(ink, 2.0pt))
  txt(30, 80, [右视野], size: 9pt, angle: 70deg, fill: rgb("#b02020"))
  txt(16, 150, [左视野], size: 9pt, angle: 70deg, fill: rgb("#1a3fd0"))
  // 两只眼
  for (cy, lbl) in ((80, [颞侧]), (210, [颞侧])) {
    circle(200, cy, 36, fill: rgb("#f5e08a"), stroke: st(ink, 1.2pt))
  }
  circle(250, 80, 36, fill: rgb("#f5e08a"), stroke: st(ink, 1.2pt))
  circle(250, 210, 36, fill: rgb("#f5e08a"), stroke: st(ink, 1.2pt))
  txt(200, 40, [颞侧], size: 8pt)
  txt(200, 256, [颞侧], size: 8pt)
  txt(212, 120, [鼻侧], size: 8pt)
  txt(212, 180, [鼻侧], size: 8pt)
  txt(150, 100, [视网膜], size: 8pt); txt(150, 190, [视网膜], size: 8pt)
  // 视交叉
  txt(340, 110, [视], size: 9pt); txt(350, 124, [交叉], size: 9pt)
  ln((260, 80), (400, 140), stroke: st(rgb("#b02020"), 1.4pt))
  ln((260, 210), (400, 150), stroke: st(rgb("#1a3fd0"), 1.4pt))
  circle(380, 145, 10, fill: white, stroke: st(ink, 1.4pt))
  // LGN
  curve(((420, 130), (450, 120), (470, 140), (460, 170), (430, 180)), stroke: st(ink, 1.4pt))
  txt(440, 190, [LGN], size: 9pt)
  // 视放射到 V1/V2/V4
  ln((400, 140), (440, 140), stroke: st(rgb("#b02020"), 1.4pt))
  curve(((470, 160), (500, 120), (540, 110), (570, 140)), stroke: st(rgb("#1a3fd0"), 1.4pt, dash: (4pt, 3pt)))
  curve(((470, 160), (500, 200), (540, 190), (570, 160)), stroke: st(rgb("#b02020"), 1.4pt))
  txt(540, 100, [V2, V4...], size: 9pt)
  txt(540, 195, [V2, V4...], size: 9pt)
  txt(550, 165, [V1], size: 9pt)
  circle(555, 150, 12, fill: rgb("#f0d070"), stroke: st(ink, 1.2pt))
})
