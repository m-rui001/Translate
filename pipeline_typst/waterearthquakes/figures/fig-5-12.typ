// =====================================================================
// 图 5.12 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-5-12.png（680×663）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 680
#let H = 663
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 震级—震中距空间中的触发阈值与案例分布
rect(65, 20, 655, 610, stroke: st(ink,0.6pt))
for k in range(1,6) { ln((65, 20+k*98),(655, 20+k*98), stroke: st(lgray,0.4pt, dash:(2pt,2pt))) }
for k in range(4) { ln((65 + k*160, 20),(65 + k*160, 610), stroke: st(lgray,0.4pt, dash:(2pt,2pt))) }
for i in range(18) {
  let x = 80 + calc.rem(i*97, 560)
  let y = 80 + calc.rem(i*53, 480)
  circle(x, y, 2, fill: dred)
}
for i in range(40) {
  let x = 80 + calc.rem(i*79, 560)
  let y = 80 + calc.rem(i*61, 480)
  pl(((x, y - 5),(x + 4, y + 4), (x - 4, y + 4)), stroke: st(dblue,0.5pt), fill: dblue, close: true)
}
ln((65, 580), (650, 60), stroke: st(green,0.7pt, dash:(5pt,3pt)))
txt(360, 12, [震级], size: fs)
txt(360, 650, [距离（km）], size: fs)

})
