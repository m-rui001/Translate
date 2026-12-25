// =====================================================================
// 图 5.31 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-5-31.png（680×314）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 680
#let H = 314
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 两个观测井的潮汐因子空间分布（a、b）
rect(20, 20, 330, 295, stroke: st(ink,0.5pt))
rect(350, 20, 660, 295, stroke: st(ink,0.5pt))
pl(((30,240),(90,190),(160,210),(230,160),(320,200),(320,285),(30,285)), stroke: st(dblue,0.7pt), fill: waterc, close: true)
pl(((360,250),(420,180),(500,200),(580,160),(650,190),(650,285),(360,285)), stroke: st(dblue,0.7pt), fill: waterc, close: true)
for i in range(12) {
  let x = 50 + calc.rem(i*43, 250); let y = 50 + calc.rem(i*31, 130)
  circle(x, y, 4, fill: if calc.rem(i,2)==0 {dred} else {dblue})
  circle(x + 340, y, 4, fill: if calc.rem(i,2)==0 {dred} else {dblue})
}
txt(175, 12, [(a)], size: fs)
txt(505, 12, [(b)], size: fs)

})
