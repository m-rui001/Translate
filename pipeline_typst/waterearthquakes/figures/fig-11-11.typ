// =====================================================================
// 图 11.11 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-11-11.png（443×475）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 443
#let H = 475
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 四面板统计图：应变率与地震活动性参数
for k in range(4) {
  let x0 = 25 + (calc.rem(k,2))*210
  let y0 = 25 + (if k >= 2 {1} else {0})*225
  rect(x0, y0, x0+190, y0+185, stroke: st(ink,0.5pt))
  curve(((x0+8,y0+160),(x0+50,y0+140),(x0+100,y0+80),(x0+160,y0+40),(x0+182,y0+35)), stroke: st(if calc.rem(k,2)==0 {dblue} else {dred}, 0.7pt))
  txt(x0+95, y0 - 8, [(#str(k + 1))], size: fs - 1pt)
}

})
