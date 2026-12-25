// =====================================================================
// 图 14.2 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-14-2.png（532×462）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 532
#let H = 462
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 地热系统：流体运移、热传输与可采热储的温度—深度窗口
rect(55, 20, 510, 440, stroke: st(ink,0.6pt))
for k in range(5) { ln((55, 20+k*84),(510, 20+k*84), stroke: st(lgray,0.4pt, dash:(2pt,2pt))) }
curve(((65,90),(120,110),(200,150),(280,210),(350,280),(420,340),(500,370)), stroke: st(dblue,0.9pt))
curve(((65,60),(140,100),(230,170),(330,260),(430,330),(500,360)), stroke: st(dred,0.9pt, dash:(4pt,2pt)))
rect(150, 210, 330, 235, fill: dred, stroke: none)
rect(160, 250, 300, 272, fill: dred, stroke: none)
txt(100, 60, [地质驱动], size: fs - 1pt)
txt(400, 40, [对流热传输], size: fs - 1pt)
txt(400, 150, [对流传质], size: fs - 1pt)
txt(450, 180, [可利用地热储层], size: fs - 1pt)
txt(240, 35, [EGS], size: fs - 1pt, fill: white)
txt(110, 320, [地热–变质], size: fs - 1pt, fill: dblue)
txt(430, 400, [扰动地壳], size: fs - 1pt)
txt(280, 455, [log10 渗透率 k（m²）], size: fs)
txt(22, 230, [深度 z（km）], size: fs, angle: 90deg)

})
