// =====================================================================
// 图 4.10 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-4-10.png（677×561）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 677
#let H = 561
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 两种地震波（P 波与 S 波）在井—含水层系统中的波形记录
let names = ([(a) P 波], [(b) S 波])
for k in range(2) {
  let y0 = 20 + k*270
  rect(55, y0, 650, y0+225, stroke: st(ink,0.5pt))
  txt(350, y0 - 8, names.at(k), size: fs)
  ln((55, y0+112), (650, y0+112), stroke: st(lgray,0.4pt))
  curve(((65,y0+110),(90,y0+70),(105,y0+145),(125,y0+80),(145,y0+135),(170,y0+95),(200,y0+118),(260,y0+108),(340,y0+112),(480,y0+110),(640,y0+111)), stroke: st(dblue,0.8pt))
}
txt(350, 552, [时间（s）], size: fs)
txt(20, 280, [振幅], size: fs, angle: 90deg)

})
