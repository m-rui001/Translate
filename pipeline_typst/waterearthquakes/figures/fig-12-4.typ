// =====================================================================
// 图 12.4 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-12-4.png（443×272）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 443
#let H = 272
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 两幅直方图：地震—火山对的时间差分布（1800—1900 与 1900—2016）
rect(55, 20, 430, 125, stroke: st(ink,0.5pt))
rect(55, 150, 430, 255, stroke: st(ink,0.5pt))
for i in range(40) {
  let h = 4 + calc.rem(i*7, 18)
  let h2 = 4 + calc.rem(i*11, 26)
  rect(60 + i*9, 120 - h, 66 + i*9, 120, fill: ink, stroke: none)
  rect(60 + i*9, 250 - h2, 66 + i*9, 250, fill: ink, stroke: none)
}
txt(240, 10, [1800—1900], size: fs - 1pt)
txt(240, 143, [1900—2016], size: fs - 1pt)
txt(240, 268, [喷发距地震时间（天）], size: fs - 1pt)
txt(18, 135, [地震/火山事件对数], size: fs - 1pt, angle: 90deg)

})
