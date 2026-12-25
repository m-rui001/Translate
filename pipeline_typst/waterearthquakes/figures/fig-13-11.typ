// =====================================================================
// 图 13.11 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-13-11.png（680×877）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 680
#let H = 877
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 井水位、水温、气压与降雨的四联观测（震前异常识别）
let names = ([水位], [水温], [压力], [降雨])
for k in range(4) {
  let y0 = 20 + k*215
  rect(55, y0, 655, y0+185, stroke: st(ink,0.5pt))
  txt(355, y0 - 8, names.at(k), size: fs)
  if k == 3 {
    for i in range(30) { let h = 8 + calc.rem(i*11, 60); rect(65 + i*19, y0+175 - h, 77 + i*19, y0+175, fill: mblue, stroke: none) }
  } else {
    curve(((65,y0+120),(130,y0+110),(190,y0+95),(230,y0+40),(255,y0+100),(300,y0+125),(380,y0+135),(500,y0+140),(645,y0+142)), stroke: st(if k == 1 {dred} else {dblue}, 0.7pt))
  }
}
txt(355, 872, [时间], size: fs)

})
