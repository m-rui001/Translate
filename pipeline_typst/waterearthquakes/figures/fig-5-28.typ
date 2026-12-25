// =====================================================================
// 图 5.28 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-5-28.png（676×500）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 676
#let H = 500
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 井水位对气压的线性响应：校正前后时间序列与回归
rect(55, 20, 650, 235, stroke: st(ink,0.5pt))
rect(55, 265, 650, 480, stroke: st(ink,0.5pt))
curve(((65,150),(130,145),(200,155),(270,110),(330,70),(390,105),(460,140),(540,150),(640,152)), stroke: st(dblue,0.9pt))
curve(((65,390),(130,385),(200,395),(270,350),(330,310),(390,345),(460,380),(540,390),(640,392)), stroke: st(dred,0.9pt))
txt(350, 12, [校正前水位], size: fs)
txt(350, 258, [校正后水位], size: fs)
txt(350, 495, [时间], size: fs)

})
