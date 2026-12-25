// =============================================================
// 图 ch22_fig1 —— 椭球体与仿真所用坐标系
// 原图：ch22_fig1.jpg（685×342）
// 说明：几何按原图像素坐标量取；CeTZ 先铺白色满幅底板。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 685
#let H = 342
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  // 椭球
  ell(k, 340, 185, 250, 98, stroke: st(ink, 1.2pt), fill: rgb("#f2f2f2"))
  // 坐标轴
  arr((340, 185), (640, 185), scale: 0.9)
  arr((340, 185), (340, 35), scale: 0.9)
  arr((340, 185), (150, 275), scale: 0.9)
  txt(655, 188, "x", size: 18pt)
  txt(342, 24, "z", size: 18pt)
  txt(135, 290, "y", size: 18pt)
  arr((340, 185), (440, 120), col: dred, scale: 0.9)
  txt(440, 105, [$E$], size: 18pt)
  // 辅助虚线
  ln((340, 185), (340, 283), stroke: st(gray, 0.8pt, dash: "dashed"))
  ln((340, 283), (150, 275), stroke: st(gray, 0.8pt, dash: "dashed"))
})
