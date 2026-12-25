// =====================================================================
// 图 5.29 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-5-29.png（680×500）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 680
#let H = 500
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 不同周期潮汐分量在承压含水层中的振幅与相位响应
rect(60,20,655,460, stroke: st(ink,0.5pt))
for i in range(1,8) { ln((60,20+i*55),(655,20+i*55), stroke: st(lgray,0.4pt, dash:(2pt,2pt))) }
let cols = (dblue, dred, green, orange)
for k in range(4) {
  let pts = ()
  for i in range(25) {
    let z = i/24*6
    let y = 0.8*calc.exp(-k * 0.25 * z) + 0.05
    pts.push((60+z/6*590, 460-y*420))
  }
  curve(pts, stroke: st(cols.at(k),0.9pt))
}
txt(350,12,[振幅比],size:fs)
txt(350,490,[周期/h],size:fs)

})
