// =====================================================================
// 图 11.8 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-11-8.png（443×315）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 443
#let H = 315
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 水位与地震频次的交叉相关曲线
rect(55, 20, 425, 290, stroke: st(ink,0.5pt))
for k in range(1,5) { ln((55, 20+k*54),(425, 20+k*54), stroke: st(lgray,0.4pt, dash:(2pt,2pt))) }
curve(((65,250),(120,230),(170,190),(220,110),(250,55),(280,80),(320,170),(370,230),(415,250)), stroke: st(dblue,0.9pt))
txt(240, 12, [相关系数], size: fs)
txt(240, 310, [滞后时间（天）], size: fs)

})
