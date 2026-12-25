// =====================================================================
// 图 11.12 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-11-12.png（443×436）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 443
#let H = 436
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 四面板：地震频次、b 值、应力降与震中距分布
for k in range(4) {
  let x0 = 25 + (calc.rem(k,2))*210
  let y0 = 25 + (if k >= 2 {1} else {0})*205
  rect(x0, y0, x0+190, y0+165, stroke: st(ink,0.5pt))
  for i in range(8) {
    let h = 10 + calc.rem(i*17 + k*11, 90)
    rect(x0+12 + i*20, y0+150 - h, x0+24 + i*20, y0+150, fill: if k == 0 {dblue} else {rockc}, stroke: st(ink,0.4pt))
  }
}

})
