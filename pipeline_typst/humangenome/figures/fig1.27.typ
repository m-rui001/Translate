// 图 1.27 —— 哈迪 1908 年论文页面局部：DISCUSSION AND CORRESPONDENCE 栏目
// 原图 830×529
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 830
#let H = 529
#let wcm = 9.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(415, 30, "DISCUSSION  AND  CORRESPONDENCE", size: 7pt, style: "italic", weight: "bold")
  txt(415, 75, "MENDELIAN PROPORTIONS IN A MIXED POPULATION", size: 6.2pt, weight: "bold")
  let t = "To the Editor of Science: I am reluctant\nto intrude in a discussion concerning matters\nof which I have no expert knowledge, and I\nshould have expected the very simple point\nwhich I wish to make to have been familiar\nto biologists.  However, some remarks of Mr.\nUdny Yule, to which Mr. R. C. Punnett has\ncalled my attention, suggest that it may still\nbe worth making."
  txt(25, 100, t, size: 6.4pt, anchor: "north-west")
})
