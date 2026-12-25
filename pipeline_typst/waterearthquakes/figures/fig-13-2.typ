// =====================================================================
// 图 13.2 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-13-2.png（679×362）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 679
#let H = 362
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 流域水系与采样点分布
rect(20, 20, 660, 345, stroke: st(ink,0.5pt))
pl(((40,60),(160,100),(270,80),(390,130),(520,100),(640,140),(600,280),(430,310),(260,290),(100,220)), stroke: st(dblue,0.7pt), fill: waterc, close: true)
for i in range(4) {
  curve(((80, 100 + i*40),(200, 130 + i*38),(340, 110 + i*42),(560, 150 + i*35)), stroke: st(dblue,0.6pt))
}
for i in range(8) { circle(120 + calc.rem(i*71, 440), 120 + calc.rem(i*43, 140), 5, fill: dred) }
txt(340, 355, [流域], size: fs)

})
