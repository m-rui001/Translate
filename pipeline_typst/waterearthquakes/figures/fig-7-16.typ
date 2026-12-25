// =====================================================================
// 图 7.16 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-7-16.png（532×208）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 532
#let H = 208
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 降雨—水位响应：降雨脉冲与水位滞后抬升
rect(50,15,515,185, stroke: st(ink,0.5pt))
for i in range(24) {
  let x = 60 + i*18
  let h = 8 + 25*(calc.rem(i*5 + 2, 9))/9
  rect(x, 90 - h, x + 12, 90, fill: mblue, stroke: none)
}
curve(((60,165),(110,160),(160,140),(210,110),(250,80),(280,75),(320,95),(380,130),(450,155),(510,165)), stroke: st(dred,1pt))
txt(280,10,[降雨与水位],size:fs)
txt(280,200,[时间（天）],size:fs)

})
