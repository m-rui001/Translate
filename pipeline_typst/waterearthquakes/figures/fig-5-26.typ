// =====================================================================
// 图 5.26 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-5-26.png（677×514）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 677
#let H = 514
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 井水位潮汐响应参数沿深度/距离的剖面（四面板）
let titles = ([振幅], [相位], [振幅], [相位])
for k in range(4) {
  let x0 = 45 + (calc.rem(k,2))*310
  let y0 = 20 + (if k >= 2 {1} else {0})*245
  rect(x0, y0, x0+285, y0+200, stroke: st(ink,0.5pt))
  for i in range(12) {
    let px = x0 + 15 + i*22
    let py = y0 + 160 - (0.3 + 0.5*calc.sin(i*0.5 + k))*130
    circle(px, py, 3, fill: white, stroke: st(dred,0.6pt))
  }
  txt(x0+142, y0 - 8, titles.at(k), size: fs - 1pt)
}
txt(340, 508, [深度（m）], size: fs)

})
