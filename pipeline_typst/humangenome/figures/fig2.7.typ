// 图 2.7 —— 从起始频率 0.55 开始的遗传漂变模拟（下方 2N=100 与 2N=1000 标签）
// 原图 833×276（正文 + 面板标签截图）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 833
#let H = 276
#let wcm = 10.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.7pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let body = "遗传漂变在较大群体中同样发生，但由于二项随机波动更小，\n其速率更慢。下面展示该过程在不同大小群体中的模拟。\n每条折线代表一次独立的随机结果："
  txt(2, 28, body, size: 8.2pt, anchor: "north-west")
  txt(232, 236, "2N = 100", size: 6.9pt, weight: "bold")
  txt(680, 236, "2N = 1000", size: 6.9pt, weight: "bold")
})
