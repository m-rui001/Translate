// Stroop 刺激：四个颜色词（字体颜色与词义不一致）
#set page(width: 8cm, height: 12.08cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans"), size: 20pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(208, 314, wcm: 8.0)
#let (P, txt) = (K.P, K.txt)
#context canvas({
  draw.rect(P(0,0), P(208,314), fill: white, stroke: none)
  txt(108, 50, [紫], size: 22pt, fill: rgb("#8e24aa"), weight: "bold")
  txt(108, 130, [橙], size: 22pt, fill: rgb("#f0a000"), weight: "bold")
  txt(108, 210, [绿], size: 22pt, fill: rgb("#e02020"), weight: "bold")
  txt(108, 286, [红], size: 22pt, fill: rgb("#2ec02e"), weight: "bold")
})
