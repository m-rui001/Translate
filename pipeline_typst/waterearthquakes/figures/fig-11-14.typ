// =====================================================================
// 图 11.14 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-11-14.png（680×284）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 680
#let H = 284
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 两幅区域地图：地震震中与水位观测井
rect(20, 20, 330, 265, stroke: st(ink,0.5pt))
rect(350, 20, 660, 265, stroke: st(ink,0.5pt))
pl(((30,220),(100,160),(170,190),(240,130),(320,180),(320,255),(30,255)), stroke: st(dblue,0.7pt), fill: waterc, close: true)
pl(((360,230),(430,150),(500,190),(570,140),(650,180),(650,255),(360,255)), stroke: st(dblue,0.7pt), fill: waterc, close: true)
for i in range(10) {
  circle(60 + calc.rem(i*47, 240), 60 + calc.rem(i*31, 120), 4, fill: if calc.rem(i,2)==0 {dred} else {dblue})
  circle(400 + calc.rem(i*47, 230), 60 + calc.rem(i*31, 120), 4, fill: if calc.rem(i,2)==0 {dred} else {dblue})
}
txt(175, 12, [(a)], size: fs); txt(505, 12, [(b)], size: fs)

})
