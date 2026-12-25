// =====================================================================
// 图 3.10 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-3-10.png（679×639）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 679
#let H = 639
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 三轴试验的应力—应变—孔压响应（三块纵向面板）
let names = ([偏应力], [孔隙压力], [体应变])
for k in range(3) {
  let y0 = 20 + k*205
  rect(55, y0, 650, y0+175, stroke: st(ink,0.5pt))
  txt(350, y0 - 8, names.at(k), size: fs)
  let pts = ()
  for i in range(30) {
    let t = i/29
    let v = if k == 0 { 1 - calc.exp(-4*t) } else if k == 1 { 0.8*t + 0.1*calc.sin(6*t) } else { 0.25*t }
    pts.push((65 + t*575, y0 + 160 - v*140))
  }
  curve(pts, stroke: st(dblue,0.8pt))
}
txt(350, 635, [轴向应变], size: fs)

})
