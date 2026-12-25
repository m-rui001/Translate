// =====================================================================
// 图 6.16 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-6-16.png（680×275）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 680
#let H = 275
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 长期观测：地震前后井水位变化与同震阶变（两面板）
rect(55, 20, 650, 130, stroke: st(ink,0.5pt))
rect(55, 155, 650, 255, stroke: st(ink,0.5pt))
curve(((65,110),(180,105),(240,95),(260,55),(280,90),(340,100),(450,104),(560,105),(640,106)), stroke: st(dblue,0.9pt))
curve(((65,220),(180,212),(240,208),(260,215),(280,200),(340,205),(450,210),(560,212),(640,214)), stroke: st(dred,0.9pt))
txt(350, 12, [(a) 震前水位], size: fs)
txt(350, 272, [时间], size: fs)

})
