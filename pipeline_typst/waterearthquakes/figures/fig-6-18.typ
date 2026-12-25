// =====================================================================
// 图 6.18 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-6-18.png（680×751）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 680
#let H = 751
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 震区地质剖面与观测井分布
rect(15, 15, 665, 735, stroke: st(ink,0.6pt))
pl(((40,300),(240,240),(450,290),(640,210),(640,700),(40,700)), stroke: st(ink,0.6pt), fill: rockc, close: true)
pl(((40,450),(220,390),(420,450),(640,380),(640,700),(40,700)), stroke: st(ink,0.6pt), fill: waterc, close: true)
ln((150,250),(150,650), stroke: st(dred,0.8pt, dash:(4pt,3pt)))
ln((420,200),(420,680), stroke: st(dred,0.8pt, dash:(4pt,3pt)))
for (x,y,lab) in ((100,150,[井 1]),(230,120,[井 2]),(330,140,[井 3]),(500,100,[井 4]),(590,130,[井 5])) {
  rect(x, 180, x+8, 480, fill: white, stroke: st(ink,0.6pt))
  txt(x, y, lab, size: fs - 1pt)
}
txt(300, 20, [西], size: fs); txt(600, 20, [东], size: fs)
txt(20, 400, [高程], size: fs - 1pt, angle: 90deg)

})
