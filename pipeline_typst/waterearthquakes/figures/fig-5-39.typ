// =====================================================================
// 图 5.39 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-5-39.png（680×777）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 680
#let H = 777
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 区域水文地质图：含水层厚度等值线与观测井
rect(20, 20, 660, 755, stroke: st(ink,0.5pt))
pl(((30,620),(150,520),(260,560),(380,470),(520,510),(650,440),(650,740),(30,740)), stroke: st(dblue,0.7pt), fill: waterc, close: true)
for k in range(6) {
  curve(((40, 150 + k*70),(160, 120 + k*75),(300, 180 + k*65),(440, 130 + k*80),(640, 170 + k*60)), stroke: st(ocher,0.7pt))
}
for i in range(10) {
  let x = 70 + calc.rem(i*67, 560); let y = 60 + calc.rem(i*53, 380)
  circle(x, y, 4, fill: dblue)
  txt(x + 8, y, [W#str(i + 1)], size: fs - 2pt)
}
txt(340, 760, [水文地质图], size: fs - 1pt)

})
