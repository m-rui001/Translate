// =====================================================================
// 图 5.20 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-5-20.png（532×588）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 532
#let H = 588
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 潮汐响应参数（振幅比、相位）随导水系数与储水系数变化（四面板）
let labs = ([振幅比], [相移], [振幅比], [相移])
for k in range(4) {
  let x0 = 60 + (calc.rem(k,2))*240
  let y0 = 30 + (if k >= 2 {1} else {0})*280
  rect(x0, y0, x0+200, y0+220, stroke: st(ink,0.5pt))
  let pts = ()
  for i in range(20) {
    let t = i/19
    let v = if calc.rem(k,2)==0 { 0.2 + 0.7*calc.exp(-3*t) } else { 0.1 + 0.8*calc.sin(t*2.4) }
    pts.push((x0 + 12 + t*176, y0 + 205 - v*180))
  }
  curve(pts, stroke: st(dblue,0.8pt))
  txt(x0+100, y0 - 8, labs.at(k), size: fs - 1pt)
}
txt(280, 580, [导水系数/储水系数], size: fs)

})
