// =====================================================================
// 图 3.14 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-3-14.png（591×260）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 591
#let H = 260
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 三种土的粒径级配曲线（半对数坐标）
rect(55, 20, 570, 220, stroke: st(ink,0.6pt))
for k in range(3) {
  let pts = ()
  for i in range(20) {
    let t = i/19
    let v = 1/(1 + calc.exp(-(t*12 - 4 - k*2)))
    pts.push((65 + t*495, 210 - v*170))
  }
  curve(pts, stroke: st(if k == 0 {dblue} else if k == 1 {dred} else {green}, 0.8pt))
}
txt(300, 12, [按重量计小于某粒径百分数（%）], size: fs)
txt(300, 255, [粒径（mm）], size: fs)
txt(470, 60, [砂], size: fs - 1pt)
txt(300, 100, [粉砂], size: fs - 1pt)
txt(150, 160, [黏土], size: fs - 1pt)

})
