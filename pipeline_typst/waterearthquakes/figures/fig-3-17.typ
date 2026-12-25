// =====================================================================
// 图 3.17 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-3-17.png（532×376）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 532
#let H = 376
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 孔隙介质中波速与饱和度/压力的关系
rect(55, 20, 510, 350, stroke: st(ink,0.6pt))
for k in range(2) {
  let pts = ()
  for i in range(25) {
    let t = i/24
    let v = 0.15 + 0.75*t/(0.25 + t) - k*0.1
    pts.push((65 + t*435, 330 - v*280))
  }
  curve(pts, stroke: st(if k == 0 {dblue} else {dred}, 0.9pt))
}
txt(280, 12, [速度], size: fs)
txt(280, 370, [饱和度/压力], size: fs)

})
