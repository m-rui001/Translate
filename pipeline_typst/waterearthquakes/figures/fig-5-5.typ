// =====================================================================
// 图 5.5 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-5-5.png（679×915）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 679
#let H = 915
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 六个潮汐分量的水位响应时程（O1、K1、M2、S2、N2、M4）
let names = ([O1], [K1], [M2], [S2], [N2], [M4])
for k in range(6) {
  let y0 = 15 + k*148
  rect(55, y0, 650, y0+122, stroke: st(ink,0.5pt))
  txt(30, y0 + 60, names.at(k), size: fs)
  let pts = ()
  for i in range(60) {
    let t = i/59
    let v = 0.55*calc.sin(t*(8 + k*2)*calc.pi) + 0.1*calc.sin(t*40)
    pts.push((65 + t*575, y0 + 62 - v*45))
  }
  curve(pts, stroke: st(dblue,0.6pt))
}
txt(350, 910, [时间（天）], size: fs)

})
