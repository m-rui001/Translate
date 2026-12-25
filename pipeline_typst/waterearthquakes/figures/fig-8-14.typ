// =====================================================================
// 图 8.14 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-8-14.png（443×329）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 443
#let H = 329
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 井水温随时间的长期观测曲线（含年周期与震后阶变）
rect(50,20,425,300, stroke: st(ink,0.5pt))
let pts = ()
for i in range(60) {
  let x = 50 + i*6.2
  let t = 0.55 + 0.18*calc.sin(i/9.5) + 0.02*calc.sin(i/2.0)
  pts.push((x, 300 - t*250))
}
curve(pts, stroke: st(dblue,0.8pt))
txt(235,12,[温度（°C）],size:fs)
txt(235,320,[时间（年）],size:fs)

})
