// =====================================================================
// 图 9.17 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-9-17.png（591×653）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 591
#let H = 653
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 泉点温度、流量、$\delta^{18}$O 与 $\delta$D 的长期变化（2014—2020）
rect(55, 30, 570, 625, stroke: st(ink,0.6pt))
for k in range(8) { ln((55, 30 + k*85),(570, 30 + k*85), stroke: st(lgray,0.4pt)) }
for (base, col) in ((90, dred),(230, dblue),(360, green),(520, rgb("#7b4ea3"))) {
  for i in range(30) {
    let x = 75 + calc.rem(i*29, 450)
    let y = base + calc.rem(i*13, 28) - 14
    circle(x, y, 4, fill: col, stroke: none)
  }
}
txt(310, 20, [温度/流量/同位素], size: fs)
txt(310, 645, [时间（年）], size: fs)
for (x,l) in ((80,[2014]),(170,[2015]),(260,[2016]),(350,[2017]),(440,[2018]),(530,[2020])) { txt(x, 640, l, size: fs - 1pt) }

})
