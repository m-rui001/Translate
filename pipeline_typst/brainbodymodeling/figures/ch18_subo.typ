// =============================================================
// 图 ch18_subo —— 组织厚度/半径/线圈距离的三种渐近近似
// 原图：ch18_subo（650×432）
// 说明：几何坐标按原图像素量取，CeTZ 画布先铺满幅白底固定包围盒。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 650
#let H = 432
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  txt(320, 22, "R≪t, R≪d", size: 26pt)
  rect(10, 90, 26, 371, fill: rgb("#5cc45c"), stroke: rgb("#2e8b2e"), radius: 8pt)
  txt(16, 80, "发射线圈", size: 22pt, anchor: "west")
  rect(358, 197, 569, 250, fill: rgb("#d62728"), stroke: none)
  txt(358, 180, "组织", size: 22pt, anchor: "west")
  arr((26, 395), (358, 395), scale: 0.9, both: true); txt(190, 372, "d", size: 22pt)
  arr((358, 270), (569, 270), scale: 0.9, both: true); txt(463, 293, "t", size: 22pt)
  ln((592, 172), (620, 172), stroke: st(ink, 0.9pt)); ln((592, 250), (620, 250), stroke: st(ink, 0.9pt))
  arr((606, 172), (606, 250), scale: 0.9, both: true); txt(623, 210, "R", size: 21pt)
})
