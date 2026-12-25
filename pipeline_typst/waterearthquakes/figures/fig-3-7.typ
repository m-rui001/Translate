// =====================================================================
// 图 3.7 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-3-7.png（532×428）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 532
#let H = 428
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 地下水位对气压/固体潮响应：归一化振幅随深度衰减
rect(60,20,510,390, stroke: st(ink,0.6pt))
let pts = ()
for i in range(31) {
  let z = i/30
  let a = 1/(1+calc.exp(-( (z - 0.45)*10 )))
  pts.push((60 + z*440, 390 - a*340))
}
curve(pts, stroke: st(dblue,1pt))
txt(280, 12, [归一化振幅], size: fs)
txt(280, 418, [深度/m], size: fs)
for i in range(6) { txt(60+i*88, 405, str(i*10), size: (fs - 1pt)) }

})
