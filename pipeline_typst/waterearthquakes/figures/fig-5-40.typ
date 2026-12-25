// =====================================================================
// 图 5.40 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-5-40.png（444×407）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 444
#let H = 407
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 井—含水层系统剖面与潮汐响应系数分布
rect(20, 20, 425, 390, stroke: st(ink,0.5pt))
rect(20, 100, 425, 160, fill: sand, stroke: st(ink,0.5pt))
rect(20, 160, 425, 330, fill: waterc, stroke: st(ink,0.5pt))
rect(200, 50, 220, 370, fill: white, stroke: st(ink,0.7pt))
for i in range(8) {
  for j in range(3) {
    txt(80 + i*40, 200 + j*45, str(calc.rem(i + j, 3)), size: fs - 2pt, fill: gray)
  }
}
arr((260, 240),(340, 240), col: dblue, t:0.7pt, scale:0.4)
txt(330, 40, [井], size: fs)
txt(100, 200, [含水层], size: fs)
txt(100, 345, [基底], size: fs - 1pt)

})
