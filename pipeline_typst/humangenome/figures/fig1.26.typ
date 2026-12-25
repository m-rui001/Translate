// 图 1.26 —— 哈迪 1908 年关于混合群体中孟德尔比例的论文来信首页（排印文字重排）
// 原图 416×243
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 416
#let H = 243
#let wcm = 8.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  rect(4, 4, 412, 239, stroke: st(ink, 0.8pt))
  txt(208, 22, "MENDELIAN PROPORTIONS IN A MIXED POPULATION", size: 4.2pt, weight: "bold")
  let t = "To the Editor of Science: I am reluctant\nto intrude in a discussion concerning matters\nof which I have no expert knowledge, and I\nshould have expected the very simple point\nwhich I wish to make to have been familiar\nto biologists.  However, some remarks of Mr.\nUdny Yule, to which Mr. R. C. Punnett has\ncalled my attention, suggest that it may still\nbe worth making."
  txt(46, 40, t, size: 4.7pt, anchor: "north-west")
})
