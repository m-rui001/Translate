// =====================================================================
// 图 11.2 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-11-2.png（444×510）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 444
#let H = 510
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 井水位变化与地震震级：两面板时间序列
rect(45, 20, 425, 235, stroke: st(ink,0.5pt))
rect(45, 275, 425, 495, stroke: st(ink,0.5pt))
curve(((55,180),(100,170),(150,140),(190,60),(220,140),(260,165),(330,175),(415,178)), stroke: st(dblue,0.7pt))
for i in range(12) {
  let x = 70 + i*28
  let h = 15 + calc.rem(i*13, 80)
  rect(x, 480 - h, x+10, 480, fill: ink, stroke: none)
}
txt(235, 10, [(a) 水位], size: fs - 1pt)
txt(235, 265, [(b) 地震活动性], size: fs - 1pt)

})
