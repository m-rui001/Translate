// =====================================================================
// 图 6.20 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-6-20.png（680×318）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 680
#let H = 318
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 地震波引起的井水位阶变与同震滑动示意
rect(55, 20, 650, 220, stroke: st(ink,0.5pt))
curve(((65,110),(180,108),(230,100),(245,80),(255,150),(270,120),(320,112),(420,114),(520,115),(640,116)), stroke: st(dblue,0.9pt))
txt(350, 12, [水位], size: fs)
txt(350, 315, [时间], size: fs)
for k in range(3) {
  let y = 250
  ln((100+k*190,y),(210+k*190,y), stroke: st(ink,0.7pt))
  arr((120+k*190,y - 15),(190+k*190,y - 15), col: dred, t:0.6pt, scale:0.35)
  txt(155+k*190, y+25, [#str(k+1)], size: fs - 1pt)
}

})
