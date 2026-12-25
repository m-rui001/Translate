// =====================================================================
// 图 7.9 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-7-9.png（680×534）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 680
#let H = 534
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 两幅时间序列：(a) 地震与降雨触发的水位变化 (b) 气压校正前后对比
rect(55,20,660,245, stroke: st(ink,0.5pt)); rect(55,285,660,505, stroke: st(ink,0.5pt))
curve(((65,200),(100,190),(150,170),(200,120),(230,80),(250,150),(280,190),(340,205),(420,215),(520,220),(650,222)), stroke: st(dblue,0.9pt))
curve(((65,460),(100,450),(150,440),(200,410),(230,380),(250,420),(280,450),(340,465),(420,472),(520,477),(650,480)), stroke: st(dred,0.9pt))
txt(35,130,[(a)],size:fs); txt(35,395,[(b)],size:fs)
txt(350,10,[水位/应变],size:fs)

})
