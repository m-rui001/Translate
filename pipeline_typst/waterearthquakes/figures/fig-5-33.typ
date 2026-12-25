// =====================================================================
// 图 5.33 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-5-33.png（681×319）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 681
#let H = 319
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 潮汐响应参数（振幅比、相位差）与含水层参数的对应曲线
rect(55,20,655,290, stroke: st(ink,0.5pt))
curve(((65,250),(120,180),(190,110),(260,65),(350,40),(470,30),(640,28)), stroke: st(dblue,1pt))
curve(((65,60),(130,100),(210,160),(300,215),(410,250),(540,265),(640,270)), stroke: st(dred,0.9pt, dash:(3pt,2pt)))
txt(350,12,[振幅比/相移],size:fs)
txt(350,310,[$log T$],size:fs)

})
