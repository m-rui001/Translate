// =====================================================================
// 图 3.16 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-3-16.png（534×384）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 534
#let H = 384
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 土的压缩曲线：孔隙比与有效应力关系（半对数）
rect(55, 20, 510, 355, stroke: st(ink,0.6pt))
for k in range(3) {
  let pts = ()
  for i in range(20) {
    let t = i/19
    let v = 0.85 - 0.45*t/(1 + (k+1)*0.8*t)
    pts.push((65 + t*435, 335 - v*290))
  }
  curve(pts, stroke: st(if k == 0 {dblue} else if k == 1 {green} else {dred}, 0.8pt))
}
txt(280, 12, [孔隙比 e], size: fs)
txt(280, 378, [有效应力（对数坐标）], size: fs)

})
