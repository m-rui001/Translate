// =====================================================================
// 图 5.17 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-5-17.png（535×905）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 535
#let H = 905
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 潮汐应变与井水位响应的多分量对比（四个纵向面板）
let names = ([观测值], [理论值], [残差], [谱])
for k in range(4) {
  let y0 = 20 + k*220
  rect(55, y0, 520, y0+190, stroke: st(ink,0.5pt))
  txt(287, y0 - 8, names.at(k), size: fs)
  let pts = ()
  for i in range(60) {
    let t = i/59
    let v = if k == 3 { 0.15 + 0.6*calc.exp(-1*((t - 0.3)/0.12)*((t - 0.3)/0.12)) } else { 0.5 + 0.3*calc.sin(t*30 + k) }
    pts.push((65 + t*445, y0 + 170 - v*150))
  }
  curve(pts, stroke: st(dblue,0.6pt))
}
txt(287, 900, [时间/周期], size: fs)

})
