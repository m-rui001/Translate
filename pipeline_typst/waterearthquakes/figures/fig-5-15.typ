// =====================================================================
// 图 5.15 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-5-15.png（444×496）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 444
#let H = 496
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 三层介质模型：上覆弱透水层、含水层、下伏隔水层与井孔
rect(15, 20, 430, 470, stroke: st(ink,0.6pt))
rect(15, 60, 430, 130, fill: sand, stroke: st(ink,0.5pt))
rect(15, 130, 430, 290, fill: waterc, stroke: st(ink,0.5pt))
rect(15, 290, 430, 465, fill: rockc, stroke: st(ink,0.5pt))
rect(205, 30, 225, 450, fill: white, stroke: st(ink,0.8pt))
txt(100, 100, [上弱透水层], size: fs)
txt(100, 215, [承压含水层], size: fs)
txt(100, 380, [下弱透水层], size: fs)
txt(240, 30, [井], size: fs)
txt(20, 20, [地表], size: fs - 1pt)

})
