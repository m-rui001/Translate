// =====================================================================
// 图 3.15 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-3-15.png（680×287）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 680
#let H = 287
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 三轴压缩试验：偏应力—轴向应变—体应变（密砂/松砂对比）
rect(55, 20, 655, 260, stroke: st(ink,0.6pt))
curve(((65,230),(150,170),(250,110),(330,80),(420,72),(520,80),(640,95)), stroke: st(dblue,0.9pt))
curve(((65,240),(160,210),(260,190),(360,180),(480,178),(640,180)), stroke: st(dred,0.9pt, dash:(3pt,2pt)))
txt(350, 12, [偏应力/体应变], size: fs)
txt(350, 282, [轴向应变], size: fs)

})
