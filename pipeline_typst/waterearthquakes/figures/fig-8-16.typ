// =====================================================================
// 图 8.16 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-8-16.png（681×510）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 681
#let H = 510
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 11 口观测井水温异常的时间序列（小面板阵列）
for k in range(11) {
  let col = calc.rem(k, 4)
  let row = (k - col)/4
  let x0 = 30 + col*160
  let y0 = 25 + row*160
  rect(x0, y0, x0+145, y0+125, stroke: st(ink,0.5pt))
  txt(x0+72, y0+12, [井 #str(k + 1)], size: fs - 2pt)
  curve(((x0+6,y0+95),(x0+35,y0+90),(x0+55,y0+80),(x0+65,y0+40),(x0+70,y0+75),(x0+100,y0+95),(x0+138,y0+100)), stroke: st(if k == 3 {dred} else {dblue}, 0.6pt))
}
txt(340, 505, [时间], size: fs)

})
