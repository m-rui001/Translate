// =====================================================================
// 图 5.24 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-5-24.png（681×427）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 681
#let H = 427
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// (a) 相位差/振幅随时间变化；(b) 随水位埋深变化
rect(55, 20, 650, 195, stroke: st(ink,0.5pt))
rect(55, 235, 650, 395, stroke: st(ink,0.5pt))
for i in range(60) {
  let x = 65 + i*9.7
  circle(x, 135 + 35*calc.sin(i*0.7) + calc.rem(i*3,7), 1.2, fill: dblue)
  circle(x, 175 + 18*calc.sin(i*0.35) + calc.rem(i*5,9), 1.2, fill: dred)
}
for i in range(60) {
  let x = 65 + i*9.7
  let t = i/59
  circle(x, 300 + 55*t + calc.rem(i*11,58), 1.2, fill: dblue)
  circle(x, 360 - 35*t + calc.rem(i*7,42), 1.2, fill: dred)
}
txt(35, 105, [相移（度）], size: fs - 1pt, angle: 90deg)
txt(35, 315, [相移（度）], size: fs - 1pt, angle: 90deg)
txt(350, 15, [(a)], size: fs - 1pt)
txt(350, 420, [水位（m）], size: fs)
txt(350, 225, [(b)], size: fs - 1pt)

})
