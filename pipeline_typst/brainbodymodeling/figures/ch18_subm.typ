// =============================================================
// 图 ch18_subm —— 组织厚度/半径/线圈距离的三种渐近近似
// 原图：ch18_subm（473×599）
// 说明：几何坐标按原图像素量取，CeTZ 画布先铺满幅白底固定包围盒。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 473
#let H = 599
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  txt(265, 22, "t≪d, t≪R", size: 26pt)
  rect(10, 167, 24, 435, fill: rgb("#5cc45c"), stroke: rgb("#2e8b2e"), radius: 8pt)
  txt(215, 95, "发射线圈", size: 21pt)
  rect(339, 66, 406, 531, fill: rgb("#d62728"), stroke: none)
  txt(260, 80, "组织", size: 21pt)
  // d 尺寸线
  arr((24, 463), (339, 463), scale: 0.9, both: true); txt(180, 444, "d", size: 22pt)
  arr((339, 550), (406, 550), scale: 0.9, both: true); txt(372, 578, "t", size: 21pt)
  // R 尺寸线
  ln((410, 70), (447, 70), stroke: st(ink, 0.9pt)); ln((410, 300), (447, 300), stroke: st(ink, 0.9pt))
  arr((435, 70), (435, 300), scale: 0.9, both: true); txt(450, 185, "R", size: 21pt)
})
