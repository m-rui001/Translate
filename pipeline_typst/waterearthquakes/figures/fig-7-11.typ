// =====================================================================
// 图 7.11 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-7-11.png（532×534）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 532
#let H = 534
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 泉流量与降雨的线性水库模型：流量衰减的指数关系
rect(60, 20, 510, 505, stroke: st(ink,0.6pt))
for i in range(30) {
  let x = 75 + calc.rem(i*53, 410)
  let y = 450 - calc.rem(i*37, 380)
  circle(x, y, 3.5, fill: white, stroke: st(dblue,0.6pt))
}
ln((65, 475),(500, 45), stroke: st(dred,0.8pt))
txt(285, 12, [泉流量], size: fs)
txt(285, 528, [消退时间], size: fs)

})
