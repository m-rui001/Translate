// =====================================================================
// 图 12.3 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-12-3.png（443×439）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 443
#let H = 439
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 地震—火山对的时间关系散点图（1800—2016）
rect(55, 20, 425, 410, stroke: st(ink,0.5pt))
ln((240, 30),(240, 400), stroke: st(lgray,0.6pt, dash:(3pt,2pt)))
for i in range(60) {
  let x = 240 + (calc.rem(i*97, 340) - 170)
  let y = 50 + calc.rem(i*53, 340)
  circle(x, y, 1.6, fill: ink)
}
txt(240, 12, [喷发距地震时间（天）], size: fs - 1pt)
txt(240, 432, [时间（天）], size: fs)

})
