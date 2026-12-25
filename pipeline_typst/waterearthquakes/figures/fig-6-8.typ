// =====================================================================
// 图 6.8 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-6-8.png（443×492）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 443
#let H = 492
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 三次地震的震中与观测井空间分布（a—c）
let titles = ([(a)], [(b)], [(c)])
for k in range(3) {
  let y0 = 20 + k*150
  rect(25, y0, 420, y0+125, stroke: st(ink,0.5pt))
  pl(((35,y0+100),(110,y0+60),(190,y0+80),(280,y0+45),(360,y0+75),(410,y0+65),(410,y0+118),(35,y0+118)), stroke: st(dblue,0.6pt), fill: waterc, close: true)
  circle(120 + k*70, y0+50, 5, fill: dred)
  circle(220 - k*40, y0+70, 3, fill: dblue)
  circle(320 + k*20, y0+55, 3, fill: dblue)
  txt(35, y0+12, titles.at(k), size: fs - 1pt)
}
txt(220, 485, [距震中距离（km）], size: fs)

})
