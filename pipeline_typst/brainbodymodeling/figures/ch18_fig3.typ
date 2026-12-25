// =============================================================
// 图 ch18_fig3 —— 高介电常数生物组织对电荷电场的衰减
// 原图：ch18_fig3.jpg（915×353）
// 说明：几何按原图像素坐标量取；CeTZ 先铺白色满幅底板。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 915
#let H = 353
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  rect(270, 10, 650, 260, fill: rgb("#f2b31a"), stroke: st(ink, 1pt))
  txt(85, 45, [$E_"电荷"$], size: 20pt)
  for y in (55, 105, 155, 205, 250) {
    txt(300, y, "−", size: 18pt)
    txt(615, y, "+", size: 18pt)
    arr((440, y), (495, y), scale: 0.8)
  }
  txt(470, 172, "生物", size: 16pt); txt(470, 205, "组织", size: 16pt)
  txt(460, 305, [$epsilon_r >> 1$], size: 18pt)
  circle(160, 300, 36, fill: white, stroke: st(ink, 1.3pt)); txt(160, 300, "+", size: 24pt)
  circle(760, 300, 36, fill: white, stroke: st(ink, 1.3pt)); txt(760, 300, "-", size: 24pt)
  let mk = (end: "stealth", scale: 0.7, fill: ink)
  // 左侧场线
  for (y0, y1) in ((270, 55), (278, 105), (286, 155), (294, 205), (300, 250)) {
    draw.catmull((k.P)(195, y0), (k.P)(100, 200), (k.P)(150, 110), (k.P)(265, y1), stroke: st(ink, 1pt), mark: mk)
  }
  // 右侧场线
  for (y0, y1) in ((55, 270), (105, 278), (155, 286), (205, 294), (250, 300)) {
    draw.catmull((k.P)(655, y0), (k.P)(805, 145), (k.P)(832, 255), (k.P)(725, y1), stroke: st(ink, 1pt), mark: mk)
  }
  txt(2, 270, "正", size: 17pt, anchor: "west"); txt(2, 308, "电荷", size: 17pt, anchor: "west")
  txt(785, 270, "负", size: 17pt, anchor: "west"); txt(785, 308, "电荷", size: 17pt, anchor: "west")
})
