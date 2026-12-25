// =====================================================================
// 图 12.7 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-12-7.png（324×450）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 324
#let H = 450
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 两幅直方图：地震—火山对时间差分布（1800—1900 与 1900—2016）
rect(45, 20, 315, 215, stroke: st(ink,0.5pt))
rect(45, 245, 315, 430, stroke: st(ink,0.5pt))
for i in range(32) {
  let h = 6 + calc.rem(i*7, 40)
  rect(50 + i*8, 210 - h, 56 + i*8, 210, fill: ink, stroke: none)
  let h2 = 6 + calc.rem(i*11, 60)
  rect(50 + i*8, 425 - h2, 56 + i*8, 425, fill: ink, stroke: none)
}
txt(180, 10, [1800—1900], size: fs)
txt(180, 235, [1900—2016], size: fs)
txt(180, 448, [喷发距地震时间（天）], size: fs - 1pt)

})
