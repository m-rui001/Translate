// =====================================================================
// 图 5.8 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-5-8.png（533×839）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 533
#let H = 839
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 两种含水层模型下的潮汐响应：振幅比与相位差随频率变化（四面板）
let titles = ([(a) 相移], [(b) 振幅比], [(c) 相移], [(d) 振幅比])
for k in range(4) {
  let x0 = 45 + (calc.rem(k,2))*260
  let y0 = 25 + (if k >= 2 {1} else {0})*400
  rect(x0, y0, x0+225, y0+320, stroke: st(ink,0.5pt))
  let pts = ()
  for i in range(30) {
    let t = i/29
    let v = if calc.rem(k,2)==0 { 0.1 + 0.75/(1 + calc.exp(-8*(t - 0.45))) } else { 0.9*calc.exp(-2*t) + 0.08 }
    pts.push((x0 + 12 + t*200, y0 + 305 - v*280))
  }
  curve(pts, stroke: st(dblue,0.8pt))
  txt(x0+112, y0 - 8, titles.at(k), size: fs - 1pt)
}
txt(280, 832, [频率], size: fs)

})
