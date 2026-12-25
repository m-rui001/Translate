// =====================================================================
// 图 13.9 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-13-9.png（444×614）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 444
#let H = 614
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// (a) 采样点分布图；(b) 主要离子随时间变化
rect(20, 20, 425, 320, stroke: st(ink,0.5pt))
pl(((30,270),(100,200),(180,230),(260,170),(350,210),(415,180),(415,310),(30,310)), stroke: st(dblue,0.7pt), fill: waterc, close: true)
for i in range(9) { circle(60 + calc.rem(i*47, 320), 70 + calc.rem(i*31, 160), 4, fill: dred) }
txt(222, 12, [(a)], size: fs - 1pt)
rect(20, 345, 425, 600, stroke: st(ink,0.5pt))
for k in range(3) { curve(((30,560 - k*35),(100,550 - k*35),(170,520 - k*30),(220,480 - k*35),(280,510 - k*30),(350,540 - k*35),(415,550 - k*35)), stroke: st(if k == 0 {dblue} else if k == 1 {dred} else {green}, 0.7pt)) }
txt(222, 338, [(b)], size: fs - 1pt)
txt(222, 612, [时间], size: fs)

})
