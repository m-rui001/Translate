// =====================================================================
// 图 7.12 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-7-12.png（532×378）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 532
#let H = 378
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 流域水系与泉点分布示意
rect(15, 15, 515, 360, stroke: st(ink,0.6pt))
pl(((40,40),(200,70),(300,110),(420,95),(500,140),(460,250),(320,310),(180,280),(70,190)), stroke: st(dblue,0.7pt), fill: waterc, close: true)
for i in range(5) {
  let y = 110 + i*35
  curve(((90, y),(180, y + 25),(280, y + 15),(410, y + 42)), stroke: st(dblue,0.6pt))
}
for (x,y,lab) in ((120,130,[泉 1]),(250,200,[泉 2]),(350,250,[泉 3]),(180,300,[泉 4]),(430,180,[泉 5])) {
  circle(x, y, 5, fill: dred)
  txt(x + 10, y + 8, lab, size: fs - 1pt, anchor: "west")
}
txt(265, 378, [流域], size: fs)

})
