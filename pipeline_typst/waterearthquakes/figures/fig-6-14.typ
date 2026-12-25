// =====================================================================
// 图 6.14 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-6-14.png（680×314）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 680
#let H = 314
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 一维含水层模型：x=0 处水头扰动及沿程扩散
rect(45, 55, 645, 155, stroke: st(ink,0.6pt))
arr((100,105),(420,105), col: ink, t:0.8pt, scale:0.4)
arr((250,105),(590,105), col: ink, t:0.8pt, scale:0.4)
txt(350, 105, [含水层], size: fs)
txt(55, 35, [$x = 0$], size: fs)
txt(625, 35, [$x = L$], size: fs)
txt(55, 175, [局部地下水分水岭], size: fs - 1pt)
txt(625, 175, [局部排泄], size: fs - 1pt)
txt(350, 300, [距洋中脊距离], size: fs)

})
