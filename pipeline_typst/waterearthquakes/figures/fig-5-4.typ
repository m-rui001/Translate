// =====================================================================
// 图 5.4 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-5-4.png（680×437）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 680
#let H = 437
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 三条地震波记录：加速度、速度与位移时程
let names = ([加速度], [速度], [位移])
for k in range(3) {
  let y0 = 20 + k*135
  rect(55, y0, 650, y0+115, stroke: st(ink,0.5pt))
  txt(350, y0 - 6, names.at(k), size: fs - 1pt)
  let pts = ()
  for i in range(80) {
    let t = i/79
    let v = (if k == 0 {1} else if k == 1 {0.6} else {0.3}) * calc.exp(-t*3)*calc.sin(t*70 + k)
    pts.push((65 + t*575, y0 + 58 - v*45))
  }
  curve(pts, stroke: st(dblue,0.6pt))
}
txt(350, 432, [时间（s）], size: fs)

})
