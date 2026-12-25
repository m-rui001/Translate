// =====================================================================
// 图 11.6 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-11-6.png（679×158）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 679
#let H = 158
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 三种颗粒排列：立方体、六方体与任意排列示意
for k in range(3) {
  let x0 = 10 + k*225
  rect(x0, 20, x0+210, 150, stroke: st(ink,0.7pt))
  if k == 0 { txt(x0+10, 12, [(a)], size: fs) }
  if k == 1 { txt(x0+10, 12, [(b)], size: fs) }
  if k == 2 { txt(x0+10, 12, [(c)], size: fs) }
  for i in range(5) {
    for j in range(3) {
      let cx = x0 + 30 + i*36 + (if k == 1 and calc.rem(j,2)==0 {18} else {0})
      let cy = 55 + j*42 + (if k == 2 {calc.rem(i*13,12)} else {0})
      circle(cx, cy, 17, fill: white, stroke: st(ink,0.8pt))
    }
  }
}

})
