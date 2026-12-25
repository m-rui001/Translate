// =====================================================================
// 图 13.3 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-13-3.png（679×395）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 679
#let H = 395
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 温泉水化学类型三角图/区域分布
rect(20, 20, 660, 375, stroke: st(ink,0.5pt))
pl(((330,50),(620,330),(60,330)), stroke: st(ink,0.7pt), close: true)
for i in range(12) {
  let x = 80 + calc.rem(i*57, 500)
  let y = 80 + calc.rem(i*41, 230)
  circle(x, y, 4, fill: if calc.rem(i,2)==0 {dblue} else {dred})
}
txt(330, 12, [样品来源], size: fs)
txt(330, 390, [水化学类型], size: fs)

})
