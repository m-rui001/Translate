// =============================================================
// 图 ch18_fig1 —— 发射线圈、接收线圈与生物组织及病变组织采样
// 原图：ch18_fig1.jpg（1200×648）
// 说明：曲线/散点按原图位置手工量取；对数轴以 log10 坐标映射。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 1200
#let H = 648
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  let pink = rgb("#f4b6c2"); let green = rgb("#98d98e")
  // (a)
  txt(30, 315, "发射", size: 16pt, anchor: "west"); txt(30, 350, "线圈", size: 16pt, anchor: "west")
  txt(560, 315, "接收", size: 16pt, anchor: "west"); txt(560, 350, "线圈", size: 16pt, anchor: "west")
  ell(k, 300, 300, 100, 55, fill: none, stroke: st(ink, 3pt))
  ell(k, 300, 385, 100, 55, fill: none, stroke: st(ink, 3pt))
  rect(165, 250, 435, 330, fill: pink, stroke: st(rgb("#b06a7a"), 0.9pt))
  rect(240, 325, 360, 385, fill: green, stroke: st(rgb("#4a8a4a"), 0.9pt))
  txt(70, 600, "(a)", size: 14pt)
  // (b)
  txt(820, 55, "样本", size: 15pt, anchor: "west")
  ell(k, 850, 115, 20, 45, fill: green, stroke: st(rgb("#4a8a4a"), 1pt))
  arr((820, 115), (900, 115), scale: 0.8, both: true); txt(870, 145, "15 mm", size: 11pt)
  // 下侧倾斜接收线圈
  ell(k, 900, 430, 70, 40, fill: none, stroke: st(ink, 3pt), )
  txt(980, 445, "接收", size: 14pt, anchor: "west"); txt(980, 478, "线圈", size: 14pt, anchor: "west")
  txt(70, 620, "(b)", size: 14pt)
})
