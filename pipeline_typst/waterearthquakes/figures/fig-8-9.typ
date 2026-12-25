// =====================================================================
// 图 8.9 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-8-9.png（681×361）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 681
#let H = 361
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 气温与降水量的月度变化（柱状+折线双轴图）
rect(55,20,660,330, stroke: st(ink,0.5pt))
for i in range(12) {
  let h = 30 + 70*(calc.rem(i*5 + 3, 12))/12
  rect(70+i * 48, 310 - h, 70+i * 48+26, 310, fill: mblue, stroke: none)
}
let pts = ()
for i in range(12) { pts.push((83+i * 48, 150 + 60*calc.cos(i/12*2 * calc.pi))) }
curve(pts, stroke: st(dred,1pt))
txt(350,12,[温度与降水],size:fs)
txt(350,352,[月],size:fs)

})
