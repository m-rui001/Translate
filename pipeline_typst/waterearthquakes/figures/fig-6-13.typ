// =====================================================================
// 图 6.13 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-6-13.png（532×746）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 532
#let H = 746
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 触发地震的震中距—震级分布，对比不同孔隙压扩散模型
rect(55, 20, 510, 700, stroke: st(ink,0.6pt))
for k in range(5) {
  ln((55, 180+k*110),(510, 80+k*110), stroke: st(lgray,0.8pt))
}
for i in range(24) {
  let x = 80 + calc.rem(i*89, 400); let y = 90 + calc.rem(i*67, 580)
  pl(((x, y - 6),(x + 5, y + 5), (x - 5, y + 5)), stroke: st(dred,0.5pt), fill: dred, close: true)
}
for i in range(35) {
  let x = 80 + calc.rem(i*71, 400); let y = 90 + calc.rem(i*83, 580)
  circle(x, y, 2.2, fill: white, stroke: st(dred,0.5pt))
}
txt(280, 12, [震级], size: fs)
txt(280, 735, [距离（km）], size: fs)

})
