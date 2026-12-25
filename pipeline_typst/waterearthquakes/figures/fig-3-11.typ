// =====================================================================
// 图 3.11 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-3-11.png（532×479）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 532
#let H = 479
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 饱和土样在循环荷载下的孔压累积与有效应力路径
rect(55, 20, 510, 450, stroke: st(ink,0.6pt))
for k in range(1,6) { ln((55, 20+k*72),(510, 20+k*72), stroke: st(lgray,0.4pt, dash:(2pt,2pt))) }
curve(((65,420),(100,390),(135,320),(170,280),(205,300),(240,340),(275,330),(310,300),(345,320),(380,350),(420,340),(460,360),(500,370)), stroke: st(dblue,0.9pt))
curve(((65,400),(110,360),(155,280),(200,220),(250,190),(320,170),(400,160),(500,155)), stroke: st(dred,0.9pt, dash:(4pt,2pt)))
txt(280, 12, [孔隙压力/应力路径], size: fs)
txt(280, 470, [循环次数], size: fs)

})
