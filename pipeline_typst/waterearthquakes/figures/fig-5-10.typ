// =====================================================================
// 图 5.10 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-5-10.png（355×560）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 355
#let H = 560
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 周期图：水位与气压在周期域中的相干性（三个纵向面板）
let names = ([相干性], [相位], [导纳])
for k in range(3) {
  let y0 = 20 + k*180
  rect(45, y0, 340, y0+155, stroke: st(ink,0.5pt))
  txt(195, y0 - 8, names.at(k), size: fs - 1pt)
  let pts = ()
  for i in range(40) {
    let t = i/39
    let v = 0.15 + 0.65*calc.exp(-1*((t - 0.3)/0.25)*((t - 0.3)/0.25)) + k*0.04
    pts.push((55 + t*275, y0 + 145 - v*130))
  }
  curve(pts, stroke: st(dblue,0.7pt))
}
txt(195, 554, [周期（h）], size: fs)

})
