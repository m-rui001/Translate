// =====================================================================
// 图 2.1 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-2-1.png（679×230）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 679
#let H = 230
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 不同类型含水介质的水位/含水量对深度的响应曲线（三面板）
let names = ([砂], [粉砂], [黏土])
for k in range(3) {
  let x0 = 15 + k*225
  rect(x0, 25, x0+200, 205, stroke: st(ink,0.5pt))
  txt(x0+100, 12, names.at(k), size: fs)
  let pts = ()
  for i in range(20) {
    let d = i/19
    let v = 0.9 - 0.65*(1 - calc.exp(-k*2.5*d))
    pts.push((x0+15+d*170, 180 - v*130))
  }
  curve(pts, stroke: st(dblue,0.9pt))
}
txt(12, 120, [深度], size: fs, angle: 90deg)
txt(345, 225, [含水率], size: fs)

})
