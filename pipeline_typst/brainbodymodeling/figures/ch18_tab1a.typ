// =============================================================
// 图 ch18_tab1a —— 组织电导率分布云图（COMSOL 导出）
// 原图：ch18_tab1a.png（160×138）
// 说明：几何按原图像素坐标量取；CeTZ 先铺白色满幅底板。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 160
#let H = 138
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  // 彩条
  let cols = (rgb("#313695"), rgb("#4575b4"), rgb("#74add1"), rgb("#abd9e9"), rgb("#fee090"), rgb("#fdae61"), rgb("#f46d43"), rgb("#d73027"))
  for i in range(8) { rect(112, 12 + i*13, 124, 12 + (i+1)*13, fill: cols.at(i), stroke: none) }
  txt(118, 118, "S/m", size: 5pt)
  // 云图主体：同心等值区
  rect(30, 18, 100, 110, fill: rgb("#74add1"), stroke: st(ink, 0.6pt))
  for (cx, cy, r, c) in ((70,55,28,rgb("#fee090")),(70,60,20,rgb("#fdae61")),(70,64,12,rgb("#f46d43")),(70,66,5,rgb("#d73027"))) {
    circle(cx, cy, r, fill: c, stroke: none)
  }
  txt(65, 130, "1.2", size: 5pt); txt(8, 65, "0.5", size: 5pt)
  txt(55, 8, "电极", size: 5pt)
})
