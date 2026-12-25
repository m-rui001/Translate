// =====================================================================
// 图 11.10 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-11-10.png（443×898）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 443
#let H = 898
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 四联时间序列：不同台站记录的地震/水位变化
let names = ([台站 1], [台站 2], [台站 3], [台站 4])
for k in range(4) {
  let y0 = 20 + k*220
  rect(45, y0, 425, y0+190, stroke: st(ink,0.5pt))
  txt(235, y0 - 8, names.at(k), size: fs - 1pt)
  curve(((55,y0+140),(90,y0+130),(120,y0+80),(150,y0+100),(180,y0+45),(210,y0+90),(250,y0+120),(320,y0+135),(415,y0+140)), stroke: st(dblue,0.6pt))
}
txt(235, 893, [时间], size: fs)

})
