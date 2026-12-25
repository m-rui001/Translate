// =============================================================
// 图 ch18_subn —— 组织厚度/半径/线圈距离的三种渐近近似
// 原图：ch18_subn（651×622）
// 说明：几何坐标按原图像素量取，CeTZ 画布先铺满幅白底固定包围盒。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 651
#let H = 622
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  txt(372, 22, "d≪t, d≪R", size: 26pt)
  rect(5, 90, 26, 240, fill: rgb("#5cc45c"), stroke: rgb("#2e8b2e"), radius: 8pt)
  txt(115, 92, "发射线圈", size: 21pt)
  rect(192, 52, 579, 551, fill: rgb("#d62728"), stroke: none)
  txt(385, 90, "组织", size: 21pt)
  arr((26, 250), (192, 250), scale: 0.9, both: true); txt(110, 230, "d", size: 23pt)
  arr((192, 575), (579, 575), scale: 0.9, both: true); txt(385, 603, "t", size: 21pt)
  ln((594, 56), (620, 56), stroke: st(ink, 0.9pt)); ln((594, 278), (620, 278), stroke: st(ink, 0.9pt))
  arr((608, 56), (608, 278), scale: 0.9, both: true); txt(623, 165, "R", size: 21pt)
})
