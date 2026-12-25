// =====================================================================
// 图 4.11 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-4-11.png（355×334）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 355
#let H = 334
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#let fs = 9pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 三角形刻画：井水位对体应变的灵敏度随频率的分布
pl(((40,285),(325,285),(180,45)), stroke: st(ink,0.7pt), fill: sand, close: true)
txt(40, 305, [0], size: fs)
txt(180, 25, [频率], size: fs)
txt(18, 160, [灵敏度], size: fs, angle: 90deg)
for i in range(4) { txt(80+i*55, 270, str(i+1), size: fs - 1pt) }

})
