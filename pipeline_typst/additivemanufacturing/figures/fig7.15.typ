// =====================================================================
// 图 7.15 —— 四种典型粉末颗粒形状（球形、不规则、针状、圆角）
// 原图：figures/fig7.15.jpg（677×253）
// 结构：四个蓝色颗粒示意图自左向右排列；球形被红框标出并以箭头
//       指出“AM 最佳粉末形状”；底部有结论文字。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 677
#let H = 253
#let kit = kit(W, H, wcm: 12.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let blue = rgb("#4a7fb5")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ---- 1) 球形：红框 + 三颗圆 ---- 
  rect(70, 8, 200, 124, fill: none, stroke: 1.6pt + rgb("#d63a2a"))
  circle(103, 46, 12, fill: blue, stroke: none)
  circle(150, 46, 12, fill: blue, stroke: none)
  circle(126, 83, 12, fill: blue, stroke: none)
  txt(135, 116, [球形], size: 10pt, fill: rgb("#222222"))
  // 红色向下箭头
  pl(((135, 130), (129, 130), (129, 154), (121, 154), (135, 170), (149, 154), (141, 154), (141, 130)), close: true, fill: blue, stroke: 0.5pt + blue)
  txt(6, 200, [增材制造最佳粉末形状], size: 11.5pt, fill: rgb("#222222"), weight: "bold", anchor: "west")

  // ---- 2) 不规则颗粒 ----
  pl(((330, 20), (355, 12), (370, 28), (362, 45), (345, 42), (335, 55), (318, 42)), close: true, fill: blue, stroke: none)
  pl(((360, 62), (385, 52), (398, 72), (385, 95), (368, 90), (355, 80)), close: true, fill: blue, stroke: none)
  pl(((292, 64), (310, 60), (318, 78), (305, 92), (292, 86), (285, 76)), close: true, fill: blue, stroke: none)
  txt(365, 116, [不规则], size: 10pt, fill: rgb("#222222"))

  // ---- 3) 针状（三根细长椭圆斜排）----
  ell(450, 52, 7, 42, ang: 28deg, fill: blue, stroke: none)
  ell(488, 50, 6, 36, ang: 30deg, fill: blue, stroke: none)
  ell(522, 68, 7, 40, ang: 30deg, fill: blue, stroke: none)
  txt(497, 116, [针状], size: 10pt, fill: rgb("#222222"))

  // ---- 4) 圆角颗粒 ----
  pl(((600, 30), (620, 22), (636, 34), (634, 54), (620, 68), (604, 62), (594, 60), (592, 44)), close: true, fill: blue, stroke: none)
  pl(((628, 66), (644, 60), (658, 72), (660, 92), (646, 102), (630, 98)), close: true, fill: blue, stroke: none)
  txt(628, 116, [圆整], size: 10pt, fill: rgb("#222222"))
})
