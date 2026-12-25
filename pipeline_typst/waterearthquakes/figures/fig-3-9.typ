// =====================================================================
// 图 3.9 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-3-9.png（531×359）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 531
#let H = 359
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// (a) 体应变与 (b) 井水位对同一次地震的动态响应
rect(45,20,510,165, stroke: st(ink,0.5pt)); rect(45,195,510,340, stroke: st(ink,0.5pt))
curve(((55,120),(90,115),(130,105),(160,80),(175,55),(185,75),(200,110),(240,130),(300,140),(380,145),(500,148)), stroke: st(dblue,0.9pt))
curve(((55,300),(90,300),(130,295),(160,285),(175,260),(185,270),(200,290),(240,305),(300,312),(380,318),(500,320)), stroke: st(dblue,0.9pt))
txt(35,90,[(a)],size:fs); txt(35,265,[(b)],size:fs)
txt(270,10,[应变与水位],size:fs)

})
