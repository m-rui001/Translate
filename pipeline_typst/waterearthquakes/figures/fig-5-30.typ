// =====================================================================
// 图 5.30 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-5-30.png（680×266）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 680
#let H = 266
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 相位差与振幅比随无量纲参数的理论曲线（双面板）
rect(55, 20, 330, 240, stroke: st(ink,0.5pt))
rect(350, 20, 660, 240, stroke: st(ink,0.5pt))
curve(((65,190),(110,185),(160,170),(210,110),(260,50),(320,35)), stroke: st(dblue,0.9pt))
curve(((360,200),(400,180),(450,120),(500,65),(560,40),(650,35)), stroke: st(dred,0.9pt))
txt(192, 12, [(a) 相移], size: fs - 1pt)
txt(505, 12, [(b) 振幅比], size: fs - 1pt)

})
