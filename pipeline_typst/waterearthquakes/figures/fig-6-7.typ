// =====================================================================
// 图 6.7 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-6-7.png（444×252）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 444
#let H = 252
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 井—含水层系统对地震波的响应：水位震荡频谱
rect(55,20,425,225, stroke: st(ink,0.5pt))
curve(((60,200),(90,195),(120,160),(150,90),(175,80),(200,130),(230,190),(280,205),(350,210),(420,212)), stroke: st(dblue,1pt))
txt(240,12,[谱振幅],size:fs)
txt(240,245,[频率（Hz）],size:fs)

})
