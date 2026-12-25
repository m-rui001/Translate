// =====================================================================
// 图 9.12 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-9-12.png（586×392）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 586
#let H = 392
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 海岸含水层地质剖面：含水层 I—III 与监测井
rect(15, 15, 570, 375, stroke: st(ink,0.6pt))
pl(((55,80),(100,60),(200,70),(340,55),(500,65),(560,75),(560,330),(240,330),(190,250),(150,120)), stroke: st(ink,0.6pt), fill: rockc, close: true)
pl(((160,170),(340,150),(500,160),(560,170),(560,285),(250,295),(190,250)), stroke: st(ink,0.5pt), fill: waterc, close: true)
pl(((180,220),(350,205),(500,215),(560,225),(560,265),(260,275),(200,250)), stroke: st(ink,0.5pt), fill: sand, close: true)
for k in range(4) {
  let x = 250 + k*70
  rect(x, 140, x+8, 310, fill: white, stroke: st(ink,0.6pt))
  if k == 0 { txt(x+4, 330, [−8.3], size: fs - 1pt) }
}
txt(280, 8, [西海岸], size: fs); txt(510, 8, [东], size: fs)
txt(30, 190, [高程], size: fs - 1pt, angle: 90deg)
for (y,lab) in ((170,[含水层 I]),(230,[含水层 II]),(290,[含水层 III])) { txt(70, y, lab, size: fs - 1pt) }

})
