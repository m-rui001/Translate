// 图 1.44 —— 插画：灰猫与橙色小生物（作者手绘）
// 原图 750×812
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 750
#let H = 812
#let wcm = 10.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Comic Sans MS", "Segoe Print"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#141414")
  let grey = rgb("#c9c9c9")
  let pink = rgb("#f0b8c8")
  // 猫头
  pl(((55, 505), (35, 470), (45, 445), (85, 462), (240, 478), (300, 460), (320, 448), (305, 490), (300, 570), (270, 600), (220, 610), (110, 600), (55, 565)), fill: grey, stroke: st(o, 9pt), close: true)
  // 耳内纹
  ln((60, 470), (85, 480), stroke: st(o, 6pt)); ln((290, 472), (275, 492), stroke: st(o, 6pt))
  // 头顶条纹
  for x in (115, 150, 185) { ln((x, 500), (x, 518), stroke: st(o, 9pt)) }
  // 眼睛
  circle(95, 560, 12, fill: o, stroke: none); circle(245, 560, 12, fill: o, stroke: none)
  // 腮红
  circle(85, 572, 14, fill: pink.transparentize(40%), stroke: none); circle(255, 572, 14, fill: pink.transparentize(40%), stroke: none)
  // 鼻与嘴
  pl(((155, 578), (183, 578), (169, 592)), fill: pink, stroke: st(o, 4pt), close: true)
  curve(((140, 598), (155, 610), (170, 600), (185, 610), (200, 598)), stroke: st(o, 5pt))
  // 胡须
  for (y1, y2) in ((555, 548), (568, 572), (580, 595)) {
    ln((35, y1), (8, y2), stroke: st(o, 5pt)); ln((295, y1), (330, y2), stroke: st(o, 5pt))
  }
  // 身体
  pl(((100, 630), (100, 700), (80, 720), (100, 745), (220, 745), (215, 720), (200, 700), (200, 630)), fill: grey, stroke: st(o, 13pt), close: true)
  // 尾巴
  curve(((55, 745), (20, 735), (25, 690), (65, 685), (90, 700), (85, 730)), stroke: st(o, 16pt), fill: none)
  rect(60, 725, 110, 760, fill: o, stroke: none)
  // 橙色小生物
  let org = rgb("#f7a02e")
  pl(((390, 630), (410, 585), (470, 565), (560, 560), (630, 590), (675, 650), (650, 700), (560, 720), (470, 715), (400, 690)), fill: org, stroke: st(o, 12pt), close: true)
  circle(475, 580, 8, fill: rgb("#f0a0a0").transparentize(20%), stroke: none)
  circle(470, 598, 10, fill: o, stroke: none); circle(545, 632, 10, fill: o, stroke: none)
  circle(525, 608, 5, fill: o, stroke: none)
  pl(((370, 620), (385, 610), (395, 625), (385, 645), (370, 640)), fill: rgb("#c06020"), stroke: st(o, 8pt), close: true)
  // 签名
  txt(710, 790, "LP", size: 9.1pt, anchor: "east")
})
