// =====================================================================
// 图 3.13 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-3-13.png（679×572）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 679
#let H = 572
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 不同有效围压下剪应力—剪应变关系及剪胀
rect(60, 20, 655, 540, stroke: st(ink,0.6pt))
for k in range(4) {
  let p = ()
  for i in range(25) {
    let t = i/24
    p.push((75 + t*560, 510 - (0.85 - k*0.12)*t*430/(1 + 0.7*t)))
  }
  curve(p, stroke: st(dblue, 0.8pt))
}
txt(350, 12, [剪应力（kPa）], size: fs)
txt(350, 565, [剪应变], size: fs)
txt(30, 300, [剪应力], size: fs - 1pt, angle: 90deg)

})
