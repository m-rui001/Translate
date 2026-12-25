// =====================================================================
// 图 5.7 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-5-7.png（443×367）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 443
#let H = 367
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 潜水含水层与承压含水层中井水位对潮汐的响应差异
rect(15, 15, 430, 350, stroke: st(ink,0.5pt))
rect(15, 90, 430, 120, fill: waterc, stroke: none)
rect(15, 230, 430, 300, fill: rockc, stroke: none)
ln((15,90),(430,90), stroke: st(dblue,0.7pt)); ln((15,120),(430,120), stroke: st(dblue,0.5pt, dash:(4pt,2pt)))
rect(130, 45, 145, 300, fill: white, stroke: st(ink,0.7pt))
rect(300, 45, 315, 300, fill: white, stroke: st(ink,0.7pt))
txt(137, 35, [测压管], size: fs - 1pt)
txt(308, 35, [井], size: fs - 1pt)
txt(60, 80, [地下水位], size: fs - 1pt)
txt(60, 315, [承压含水层], size: fs - 1pt)
txt(220, 130, [弱透水层], size: fs - 1pt)

})
