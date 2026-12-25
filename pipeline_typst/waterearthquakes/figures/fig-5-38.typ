// =====================================================================
// 图 5.38 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-5-38.png（443×687）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 443
#let H = 687
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 研究区地质图与井位（上、下两面板）
rect(20, 20, 425, 330, stroke: st(ink,0.5pt))
pl(((30,270),(110,210),(190,240),(280,180),(360,220),(418,200),(418,320),(30,320)), stroke: st(dblue,0.7pt), fill: waterc, close: true)
for i in range(8) { circle(70 + i*40, 100 + calc.rem(i*31, 70), 4, fill: dblue) }
rect(20, 360, 425, 670, stroke: st(ink,0.5pt))
for i in range(10) { ln((40 + i*38, 380),(60 + i*38, 650), stroke: st(rockc, 1pt)) }
curve(((40,620),(120,560),(200,580),(280,520),(360,540),(410,500)), stroke: st(dred,0.8pt))
txt(222, 350, [(b)], size: fs)

})
