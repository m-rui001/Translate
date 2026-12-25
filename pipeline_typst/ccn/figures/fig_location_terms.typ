// 脑空间方位术语：三个互相垂直的平面与 superior/inferior 等标注
#set page(width: 11cm, height: 10.05cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(348, 318, wcm: 11.0)
#let (P, txt, ln) = (K.P, K.txt, K.ln)
#context canvas({
  draw.rect(P(0,0), P(348,318), fill: white, stroke: none)
  // 三个相交平面（菱形）
  draw.line(P(20, 120), P(160, 40), P(330, 110), P(190, 190), close: true, stroke: st(ink, 1.6pt), fill: rgb("#f2f2f2"))
  draw.line(P(80, 40), P(220, 20), P(300, 90), P(160, 120), close: true, stroke: st(ink, 1.6pt), fill: rgb("#e8e8e8aa"))
  draw.line(P(170, 100), P(280, 160), P(250, 280), P(150, 220), close: true, stroke: st(ink, 1.6pt), fill: rgb("#dddddd88"))
  // 文字（每组同义术语竖排对齐）
  txt(255, 20, [上], size: 10pt); txt(255, 40, [背侧], size: 10pt); txt(255, 60, [顶], size: 10pt)
  txt(118, 86, [前], size: 10pt); txt(118, 108, [吻侧], size: 10pt); txt(118, 130, [前部], size: 10pt)
  txt(80, 156, [外侧], size: 10pt)
  txt(222, 150, [内侧], size: 10pt)
  txt(292, 92, [外侧], size: 10pt, angle: 48deg)
  txt(280, 190, [后], size: 10pt); txt(280, 212, [尾侧], size: 10pt); txt(280, 234, [后部], size: 10pt)
  txt(88, 188, [下], size: 10pt); txt(88, 210, [腹侧], size: 10pt); txt(88, 232, [底部], size: 10pt)
})
