// =====================================================================
// 图 3.12 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-3-12.png（444×442）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 444
#let H = 442
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 颗粒间力链与接触力分布示意
rect(15, 15, 430, 425, stroke: st(ink,0.6pt))
let cx = 220; let cy = 220
for i in range(18) {
  let a = i*20*calc.pi/180
  let r = 150
  let x = cx + r*calc.cos(a); let y = cy + r*calc.sin(a)
  ln((cx,cy),(x,y), stroke: st(if calc.rem(i,3)==0 {dred} else {ink}, 0.7pt))
  circle(x, y, 20, fill: white, stroke: st(ink,0.7pt))
}
circle(cx, cy, 22, fill: rockc, stroke: st(ink,0.8pt))
txt(220, 8, [力链], size: fs)
txt(220, 438, [接触网络], size: fs)

})
