// =====================================================================
// 图 6.12 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-6-12.png（444×358）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 444
#let H = 358
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 井水位同震变化与地震动峰值速度（PGV）的统计关系
rect(55, 20, 425, 330, stroke: st(ink,0.6pt))
ln((65, 300),(415, 45), stroke: st(dblue,0.8pt))
for i in range(30) {
  let x = 75 + calc.rem(i*37, 320)
  let y = 310 - calc.rem(i*29, 240)
  circle(x, y, 3, fill: white, stroke: st(dred,0.6pt))
}
txt(240, 12, [Δh (m)], size: fs)
txt(240, 352, [PGV（cm/s）], size: fs)

})
