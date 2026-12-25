// =====================================================================
// 图 10.4 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-10-4.png（531×751）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 531
#let H = 751
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#let fs = 9pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 间歇泉/热泉系统剖面：补给、加热与喷发通道
rect(15, 15, 515, 735, stroke: st(ink,0.6pt))
pl(((15,120),(240,120),(280,220),(300,320),(400,300),(515,240),(515,735),(15,735)), stroke: st(ink,0.6pt), fill: rockc, close: true)
pl(((60,735),(120,420),(190,300),(235,320),(200,500),(150,735)), stroke: st(dblue,0.7pt), fill: waterc, close: true)
// 喷发柱
curve(((250,320),(235,250),(255,170),(230,90)), stroke: st(dblue,0.8pt))
for i in range(9) {
  circle(245 + calc.rem(i*17,30), 80 + i*25, 6 + i*1.5, fill: white, stroke: st(dblue,0.5pt))
}
arr((260,600),(260,460), col: dred, t:0.9pt, scale:0.4)
txt(330, 360, [间歇泉], size: fs)
txt(330, 390, [储层], size: fs)
txt(120, 180, [补给], size: fs)
txt(280, 670, [热源], size: fs - 1pt)

})
