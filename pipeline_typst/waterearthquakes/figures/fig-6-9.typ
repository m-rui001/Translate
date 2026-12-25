// =====================================================================
// 图 6.9 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-6-9.png（680×598）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 680
#let H = 598
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// (a) 室内振荡井实验装置；(b) 井水位对谐波压力的响应曲线
rect(20, 20, 300, 570, stroke: st(ink,0.5pt))
rect(70, 120, 150, 500, fill: waterc, stroke: st(ink,0.7pt))
rect(70, 120, 150, 190, fill: sand, stroke: st(ink,0.5pt))
rect(190, 100, 270, 500, fill: waterc, stroke: st(ink,0.7pt))
arr((150, 220), (190, 200), col: dblue, t:0.8pt, scale:0.4)
txt(160, 30, [(a) 实验装置], size: fs)
txt(160, 565, [含水层/井], size: fs)
rect(330, 20, 660, 570, stroke: st(ink,0.5pt))
let pts = ()
for i in range(50) {
  let x = 345 + i*6
  pts.push((x, 330 - 100*calc.sin(i*0.28) - 20*calc.sin(i*0.13)))
}
curve(pts, stroke: st(dblue,0.9pt))
txt(495, 560, [时间], size: fs)
txt(495, 12, [(b) 响应], size: fs)
txt(320, 290, [水位], size: fs - 1pt, angle: 90deg)

})
