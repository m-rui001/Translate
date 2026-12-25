// 表 1.7 第 1 部分 —— 红细胞（erythrocyte）：双凹圆盘状，无细胞核
// 原图：table-1.7-part-1.png（76×77）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 76
#let H = 77
#let k = kit(W, H, wcm: 2.6)
#let (P, circle) = (k.P, k.circle)
#set page(width: 2.6cm, height: H * k.u * 1cm, margin: 0pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 外层红细胞膜（偏暗橙红）
  circle(38, 39, 35, fill: rgb("#c4523a"), stroke: rgb("#a8402a") + 1.2pt)
  // 边缘高光环
  circle(38, 39, 30, fill: rgb("#d2694c"), stroke: none)
  // 中央凹陷区（颜色更深）
  circle(38, 39, 24, fill: rgb("#c04f36"), stroke: none)
  circle(36, 36, 14, fill: rgb("#d0694e"), stroke: none)
  // 左上高光
  circle(24, 24, 5, fill: rgb("#e8a08a"), stroke: none)
})
