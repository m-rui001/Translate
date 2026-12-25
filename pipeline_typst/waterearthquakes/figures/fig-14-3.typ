// =====================================================================
// 图 14.3 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-14-3.png（443×472）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 443
#let H = 472
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 渗透率随深度的包络线： geothermal–metamorphic 与 perturbed crust 两分支
rect(55, 20, 425, 440, stroke: st(ink,0.6pt))
curve(((65,60),(90,140),(120,230),(160,300),(220,350),(300,390),(410,410)), stroke: st(dblue,0.9pt))
curve(((160,430),(180,350),(210,290),(250,250),(320,220),(410,210)), stroke: st(ink,0.7pt, dash:(4pt,2pt)))
for i in range(12) {
  let x = 80 + calc.rem(i*47, 320)
  let y = 80 + calc.rem(i*37, 320)
  circle(x, y, 4, fill: white, stroke: st(dblue,0.6pt))
}
for i in range(8) {
  let x = 170 + calc.rem(i*41, 220)
  let y = 250 + calc.rem(i*31, 170)
  circle(x, y, 4, fill: ink)
}
txt(240, 12, [log10 渗透率 k（m²）], size: fs)
txt(240, 465, [深度 z（km）], size: fs)

})
