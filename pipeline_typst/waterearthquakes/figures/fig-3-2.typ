// =====================================================================
// 图 3.2 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-3-2.png（531×359）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 531
#let H = 359
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 双纵轴时间序列：左轴体应变量，右轴孔压
rect(40, 20, 500, 320, stroke: st(ink, 0.6pt))
axis((40,320),(40,30)); axis((40,320),(510,320))
ln((40,235),(500,235), stroke: st(lgray, 0.4pt, dash: (3pt,2pt)))
ln((40,150),(500,150), stroke: st(lgray, 0.4pt, dash: (3pt,2pt)))
curve(((50,300),(90,290),(130,270),(170,255),(210,235),(240,180),(250,120),(255,70),(260,60),(270,120),(280,180),(320,230),(380,250),(450,260),(495,265)), stroke: st(dblue,1pt))
curve(((50,285),(100,275),(150,260),(200,245),(235,225),(255,180),(262,120),(268,80),(272,75),(278,135),(290,190),(330,235),(400,252),(460,260),(495,262)), stroke: st(dred,0.9pt, dash:(3pt,2pt)))
txt(265, 20, [体应变/孔隙压力], size: fs)
txt(20, 175, [体应变（10⁻⁶）], size: fs, angle: 90deg)
txt(515, 175, [孔隙压力（kPa）], size: fs, angle: 90deg)
for i in range(6) { txt(40+i*92, 335, str(i*10), size: (fs - 1pt)); ln((40+i*92,320),(40+i*92,325)) }

})
