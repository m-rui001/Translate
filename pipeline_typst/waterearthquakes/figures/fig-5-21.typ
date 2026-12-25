// =====================================================================
// 图 5.21 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-5-21.png（680×416）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 680
#let H = 416
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 实侧（上）与数值模拟（下）的潮汐响应对比
rect(55, 20, 650, 190, stroke: st(ink,0.5pt))
rect(55, 225, 650, 395, stroke: st(ink,0.5pt))
curve(((65,120),(140,115),(220,105),(300,75),(360,50),(410,80),(480,105),(560,112),(640,114)), stroke: st(dblue,0.9pt))
curve(((65,330),(140,325),(220,315),(300,285),(360,260),(410,290),(480,315),(560,322),(640,324)), stroke: st(dred,0.9pt))
txt(350, 12, [(a) 观测], size: fs)
txt(350, 220, [(b) 模型], size: fs)
txt(350, 410, [时间], size: fs)

})
