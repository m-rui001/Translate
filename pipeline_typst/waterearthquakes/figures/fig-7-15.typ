// =====================================================================
// 图 7.15 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-7-15.png（355×232）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 355
#let H = 232
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#let fs = 9pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 降水入渗引起的潜水水位抬升与退水模型
rect(45,20,340,205, stroke: st(ink,0.5pt))
curve(((50,170),(80,165),(110,150),(140,120),(160,90),(175,75),(190,95),(220,130),(260,155),(310,170),(335,175)), stroke: st(dblue,1pt))
txt(190,12,[水位],size:fs)
txt(190,225,[时间],size:fs)

})
