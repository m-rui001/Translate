// =====================================================================
// 图 4.7 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-4-7.png（680×429）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 680
#let H = 429
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 1977—1991 年每月地震次数柱状图
rect(55, 35, 650, 405, stroke: st(ink,0.5pt))
for i in range(74) {
  let h = 8 + calc.rem(i*23, 30)
  if i == 3 { h = 90 } else if i == 7 { h = 160 } else if i == 12 { h = 210 } else if i == 20 { h = 55 }
  rect(60 + i*7.9, 400 - h, 65 + i*7.9, 400, fill: ink, stroke: none)
}
txt(350, 12, [每月地震次数], size: fs, angle: 0deg)
txt(350, 425, [年], size: fs)
for i in range(6) { txt(55+i*119, 25, str(150*(5-i)), size: fs - 1pt) }

})
