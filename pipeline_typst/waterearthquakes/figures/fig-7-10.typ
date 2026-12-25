// =====================================================================
// 图 7.10 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-7-10.png（532×194）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 532
#let H = 194
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 降雨—泉流量过程线：降雨柱与流量退水曲线
rect(50, 15, 515, 175, stroke: st(ink,0.5pt))
for i in range(20) {
  let h = 8 + 22*calc.rem(i*7 + 3, 11)/11
  rect(60 + i*22, 75 - h, 72 + i*22, 75, fill: mblue, stroke: none)
}
curve(((60,150),(110,140),(160,110),(200,85),(240,78),(280,95),(330,125),(390,150),(450,162),(510,166)), stroke: st(dred,0.9pt))
txt(280, 8, [降雨与泉流量], size: fs)
txt(280, 192, [时间], size: fs)

})
