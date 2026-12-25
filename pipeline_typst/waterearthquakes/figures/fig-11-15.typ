// =====================================================================
// 图 11.15 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-11-15.png（532×233）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 532
#let H = 233
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 相位差/振幅比随频率变化的统计显著性（t 值曲线）
rect(55, 20, 510, 210, stroke: st(ink,0.5pt))
curve(((65,150),(100,145),(140,120),(180,95),(230,80),(290,72),(360,68),(450,66),(500,66)), stroke: st(dblue,0.9pt))
curve(((65,180),(100,175),(140,160),(180,138),(230,120),(290,108),(360,102),(450,98),(500,98)), stroke: st(dred,0.9pt, dash:(3pt,2pt)))
txt(280, 12, [t 值], size: fs)
txt(280, 228, [频率], size: fs)

})
