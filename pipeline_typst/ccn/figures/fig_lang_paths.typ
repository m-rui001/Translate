// 语言双通路模型：Semantics 与 正字法–语音之间的 S-O / S-P / O-P 隐藏层与眼/耳图标
#set page(width: 13cm, height: 8.96cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(633, 436, wcm: 13.0)
#let (P, txt, rect, ln, curve, circle) = (K.P, K.txt, K.rect, K.ln, K.curve, K.circle)
#context canvas({
  draw.rect(P(0,0), P(633,436), fill: white, stroke: none)
  rect(240, 30, 390, 76, fill: rgb("#c8e6c0"), stroke: st(rgb("#2e7d32"), 1.4pt)); txt(315, 54, [语义], size: 11pt)
  rect(160, 140, 296, 190, fill: rgb("#c8f0e8"), stroke: st(rgb("#00796b"), 1.4pt)); txt(228, 166, [S-O 隐藏层], size: 10pt)
  rect(345, 140, 480, 190, fill: rgb("#f0f0a8"), stroke: st(rgb("#827717"), 1.4pt)); txt(412, 166, [S-P 隐藏层], size: 10pt)
  rect(60, 250, 190, 302, fill: rgb("#9fa8f0"), stroke: st(rgb("#283593"), 1.4pt)); txt(125, 278, [正字法], size: 10pt)
  rect(230, 250, 360, 302, fill: rgb("#f0a0e8"), stroke: st(rgb("#ad1457"), 1.4pt)); txt(295, 278, [O-P 隐藏层], size: 10pt)
  rect(390, 250, 520, 302, fill: rgb("#f09090"), stroke: st(rgb("#b71c1c"), 1.4pt)); txt(455, 278, [音系], size: 10pt)
  ln((300, 76), (225, 140), stroke: st(ink, 1.0pt)); ln((345, 76), (420, 140), stroke: st(ink, 1.0pt))
  ln((125, 250), (200, 190), stroke: st(ink, 1.0pt)); ln((140, 250), (420, 190), stroke: st(ink, 1.0pt))
  ln((455, 250), (240, 190), stroke: st(ink, 1.0pt)); ln((440, 250), (430, 190), stroke: st(ink, 1.0pt))
  curve(((100, 360), (140, 340), (180, 360), (140, 380)), stroke: st(ink, 1.6pt), close: true)
  circle(140, 360, 8, fill: white, stroke: st(ink, 1.4pt)); circle(140, 360, 3, fill: ink)
  ln((100, 380), (110, 400), stroke: st(ink, 1.4pt))
  curve(((470, 340), (450, 345), (445, 365), (455, 385), (470, 380), (465, 365)), stroke: st(ink, 1.6pt))
  curve(((470, 350), (485, 355), (488, 372), (478, 382)), stroke: st(ink, 1.2pt))
})
