// =====================================================================
// 图 11.9 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-11-9.png（679×465）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 679
#let H = 465
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 区域地图：断裂、地震与河流观测点
rect(20, 20, 660, 450, stroke: st(ink,0.5pt))
pl(((30,350),(140,280),(240,310),(350,240),(480,290),(650,230),(650,440),(30,440)), stroke: st(dblue,0.7pt), fill: waterc, close: true)
ln((60,120),(620,300), stroke: st(dred,0.8pt))
ln((150,60),(500,380), stroke: st(ink,0.6pt, dash:(5pt,3pt)))
for i in range(14) { circle(70 + calc.rem(i*59, 540), 60 + calc.rem(i*43, 300), 4, fill: if calc.rem(i,3)==0 {dred} else {dblue}) }
txt(340, 460, [经度], size: fs)

})
