// =====================================================================
// 图 13.8 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-13-8.png（532×740）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 532
#let H = 740
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 地震前后水化学异常的四联观测（a—d），含同震跳跃
let titles = ([(a)], [(b)], [(c)], [(d)])
for k in range(4) {
  let x0 = 45 + (calc.rem(k,2))*250
  let y0 = 25 + (if k >= 2 {1} else {0})*345
  rect(x0, y0, x0+220, y0+305, stroke: st(ink,0.5pt))
  ln((x0+8, y0+150),(x0+212, y0+150), stroke: st(lgray,0.5pt))
  curve(((x0+8,y0+160),(x0+70,y0+155),(x0+105,y0+145),(x0+110,y0+60),(x0+115,y0+140),(x0+160,y0+165),(x0+212,y0+170)), stroke: st(dblue,0.7pt))
  txt(x0+110, y0 - 8, titles.at(k), size: fs - 1pt)
}
txt(265, 738, [时间（天）], size: fs)

})
