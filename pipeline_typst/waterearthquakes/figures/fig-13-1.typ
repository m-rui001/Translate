// =====================================================================
// 图 13.1 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-13-1.png（680×424）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 680
#let H = 424
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 两幅区域水文地球化学采样图
rect(20, 20, 330, 400, stroke: st(ink,0.5pt))
rect(350, 20, 660, 400, stroke: st(ink,0.5pt))
pl(((30,350),(110,280),(190,310),(270,250),(320,300),(320,390),(30,390)), stroke: st(dblue,0.7pt), fill: waterc, close: true)
pl(((360,350),(430,260),(510,300),(580,240),(650,290),(650,390),(360,390)), stroke: st(dblue,0.7pt), fill: waterc, close: true)
for i in range(9) {
  circle(60 + calc.rem(i*43, 240), 70 + calc.rem(i*37, 200), 4, fill: if calc.rem(i,2)==0 {green} else {dred})
  circle(390 + calc.rem(i*43, 230), 70 + calc.rem(i*37, 200), 4, fill: if calc.rem(i,2)==0 {green} else {dred})
}
txt(175, 12, [(a)], size: fs); txt(505, 12, [(b)], size: fs)

})
