// =====================================================================
// 图 13.7 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-13-7.png（532×407）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 532
#let H = 407
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 泉水地球化学指标在2015年地震前后的四联时间序列
let names = ([Cl], [SO4], [Na], [TDS])
for k in range(4) {
  let x0 = 45 + (calc.rem(k,2))*250
  let y0 = 25 + (if k >= 2 {1} else {0})*195
  rect(x0, y0, x0+220, y0+160, stroke: st(ink,0.5pt))
  txt(x0+110, y0 - 8, names.at(k), size: fs - 1pt)
  curve(((x0+8,y0+140),(x0+60,y0+130),(x0+100,y0+120),(x0+120,y0+70),(x0+140,y0+85),(x0+180,y0+110),(x0+212,y0+112)), stroke: st(if k==0 {dblue} else if k==1 {dred} else if k==2 {green} else {orange}, 0.7pt))
}
txt(265, 405, [日期], size: fs)

})
