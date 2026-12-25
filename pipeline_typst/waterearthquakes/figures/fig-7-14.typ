// =====================================================================
// 图 7.14 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-7-14.png（680×289）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 680
#let H = 289
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 山区—山前盆地地下水系统概念模型（四面板 a—d）
rect(15, 15, 330, 270, stroke: st(ink,0.5pt))
pl(((20,250),(110,150),(190,120),(260,90),(325,60),(325,260),(20,260)), stroke: st(ink,0.6pt), fill: rockc, close: true)
pl(((20,265),(140,205),(240,225),(325,215),(325,265)), stroke: st(dblue,0.7pt), fill: waterc, close: true)
txt(170, 8, [(a) 山–盆系统], size: fs - 1pt)
txt(50, 50, [山地], size: fs - 1pt)
txt(210, 205, [含水层], size: fs - 1pt)
rect(350, 15, 665, 80, stroke: st(ink,0.6pt))
arr((380,48),(470,48), col: ink, t:0.8pt, scale:0.4)
txt(440, 48, [含水层], size: fs)
txt(350, 8, [$x = 0$], size: fs - 1pt); txt(650, 8, [$x = L$], size: fs - 1pt)
rect(350, 95, 665, 180, stroke: st(ink,0.6pt))
curve(((360,120),(420,140),(500,150),(580,165),(650,172)), stroke: st(dblue,0.8pt))
txt(505, 90, [(c) 水头], size: fs - 1pt)
rect(350, 190, 665, 275, stroke: st(ink,0.6pt))
pl(((360,265),(360,215),(470,215),(470,265)), stroke: st(ink,0.6pt), fill: waterc)
arr((380,235),(460,235), col: dblue, t:0.7pt, scale:0.4)
arr((500,235),(560,235), col: dblue, t:0.7pt, scale:0.4)
arr((580,235),(640,235), col: dblue, t:0.7pt, scale:0.4)
txt(505, 185, [(d) 流量], size: fs - 1pt)
txt(505, 285, [距洋中脊距离], size: fs - 1pt)

})
