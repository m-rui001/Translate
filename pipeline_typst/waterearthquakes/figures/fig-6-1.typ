// =====================================================================
// 图 6.1 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-6-1.png（680×301）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 680
#let H = 301
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 地震引起的井水位阶变（a、b）与长期持续变化（c、d）四面板
rect(45, 20, 325, 135, stroke: st(ink,0.5pt))
rect(45, 160, 325, 280, stroke: st(ink,0.5pt))
rect(355, 20, 660, 135, stroke: st(ink,0.5pt))
rect(355, 160, 660, 280, stroke: st(ink,0.5pt))
curve(((55,100),(110,98),(165,95),(180,40),(195,80),(250,90),(315,92)), stroke: st(dblue,0.8pt))
curve(((55,225),(110,222),(165,220),(180,180),(195,235),(250,248),(315,255)), stroke: st(dred,0.8pt))
curve(((365,100),(420,102),(470,100),(490,60),(510,65),(560,62),(650,65)), stroke: st(dblue,0.8pt))
curve(((365,230),(420,228),(470,228),(490,190),(510,195),(560,200),(650,196)), stroke: st(dred,0.8pt))
txt(35, 80, [(a)], size: fs - 1pt); txt(35, 220, [(b)], size: fs - 1pt)
txt(345, 80, [(c)], size: fs - 1pt); txt(345, 220, [(d)], size: fs - 1pt)
txt(350, 295, [时间（震后天数）], size: fs)

})
