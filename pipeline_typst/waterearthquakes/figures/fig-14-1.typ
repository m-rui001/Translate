// =====================================================================
// 图 14.1 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-14-1.png（591×204）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 591
#let H = 204
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 地震触发流体流动的因果链框图：静态/动态应变 → 孔压/渗透率 → 流动
let boxes = (
  (15, 68, 100, 112, [地震]),
  (125, 35, 205, 78, [静态应变]),
  (125, 110, 205, 155, [动态应变]),
  (235, 72, 350, 120, [固结、液化]),
  (235, 128, 350, 158, [微裂隙]),
  (225, 165, 335, 195, [疏通裂隙]),
  (385, 25, 485, 62, [孔隙压力变化]),
  (385, 105, 485, 145, [渗透率增加]),
  (520, 45, 570, 85, [流动]),
)
for b in boxes {
  rect(b.at(0), b.at(1), b.at(2), b.at(3), fill: white, stroke: st(ink,0.7pt))
  txt((b.at(0)+b.at(2))/2, (b.at(1)+b.at(3))/2, b.at(4), size: fs - 2pt)
}
arr((100,88),(125,58), col: ink, t:0.6pt, scale:0.35)
arr((100,96),(125,130), col: ink, t:0.6pt, scale:0.35)
arr((205,56),(385,42), col: ink, t:0.6pt, scale:0.35)
arr((205,132),(235,140), col: ink, t:0.6pt, scale:0.35)
arr((350,100),(385,115), col: ink, t:0.6pt, scale:0.35)
arr((335,178),(385,130), col: ink, t:0.6pt, scale:0.35)
arr((485,45),(520,60), col: ink, t:0.6pt, scale:0.35)
arr((485,125),(520,78), col: ink, t:0.6pt, scale:0.35)
pl(((545,45),(545,20),(100,20),(70,68)), stroke: st(ink,0.6pt))
txt(100, 28, [反馈], size: fs - 2pt, fill: gray)

})
