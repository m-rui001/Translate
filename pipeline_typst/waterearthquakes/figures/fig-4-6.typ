// =====================================================================
// 图 4.6 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-4-6.png（680×246）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 680
#let H = 246
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 湖水位年际变化与地震频次（1936—1944）
rect(55, 20, 650, 220, stroke: st(ink,0.5pt))
curve(((65,150),(110,130),(160,110),(210,100),(250,98),(300,95),(360,80),(420,85),(470,70),(520,82),(590,68),(640,80)), stroke: st(ink,0.9pt))
for i in range(44) {
  let h = 4 + calc.rem(i*17, 65)
  if calc.rem(i, 7) == 3 { h = 45 + calc.rem(i*11, 60) }
  rect(65 + i*13, 215 - h, 70 + i*13, 215, fill: ink, stroke: none)
}
txt(350, 12, [湖面高程（英尺）], size: fs)
txt(350, 243, [时间（年）], size: fs)
for (x,l) in ((85,[1936]),(200,[1938]),(310,[1940]),(420,[1941]),(530,[1943]),(630,[1944])) { txt(x, 230, l, size: fs - 1pt) }

})
