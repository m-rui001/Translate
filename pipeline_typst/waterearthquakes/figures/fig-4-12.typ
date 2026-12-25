// =====================================================================
// 图 4.12 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-4-12.png（680×429）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 680
#let H = 429
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 震中距与震级关系：理论能量线及地震案例
rect(65, 25, 655, 380, stroke: st(ink,0.6pt))
for k in range(5) {
  let off = 380 - k*65
  ln((65, off), (655, off - 300), stroke: st(lgray,0.8pt))
}
let pts = ((0.12,0.10),(0.22,0.42),(0.27,0.20),(0.33,0.55),(0.40,0.32),(0.47,0.68),(0.52,0.38),(0.58,0.62),(0.63,0.48),(0.70,0.78),(0.75,0.55),(0.82,0.72),(0.88,0.60),(0.94,0.85))
for p in pts {
  let x = 65 + p.at(0)*590; let y = 380 - p.at(1)*350
  circle(x, y, 5.5, fill: white, stroke: st(dblue,0.8pt))
  ln((x - 4, y - 9), (x + 4, y + 9), stroke: st(dblue,0.5pt))
}
txt(360, 12, [$10^{-3}$ J/m³], size: fs)
txt(360, 420, [地震震级], size: fs)
txt(20, 200, [震中距（km）], size: fs, angle: 90deg)
txt(250, 330, [一个断层长度], size: fs - 1pt, fill: dred)
ln((70, 340), (520, 100), stroke: st(dred,0.8pt, dash:(4pt,3pt)))

})
