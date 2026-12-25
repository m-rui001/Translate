// =====================================================================
// 图 5.27 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-5-27.png（680×366）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 680
#let H = 366
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// (a) 相位差与 (b) 振幅比随地下水位埋深的变化：实测散点 + 理论曲线
rect(55,15,660,170, stroke: st(ink,0.5pt)); rect(55,195,660,345, stroke: st(ink,0.5pt))
for i in range(35) {
  let x = 65 + calc.rem(i*37, 590)
  let y = 160 - 100*calc.exp(-(x - 65)/70) + (calc.rem(i*13, 9) - 4)
  circle(x, y, 1.6, fill: dred)
}
for i in range(35) {
  let x = 65 + calc.rem(i*43, 590)
  let y = 210 + 25*calc.exp(-(x - 65)/90) + (calc.rem(i*7, 7) - 3)
  circle(x, y, 1.6, fill: mblue)
}
for (x,y) in ((70,35),(110,55),(220,72),(365,80),(490,80),(640,80),(115,55),(180,55),(410,55),(585,55)) {
  circle(x,y,9, fill: white, stroke: st(ink,0.7pt))
  ln((x - 6, y + 6), (x + 6, y - 6)); ln((x - 6, y - 6), (x + 6, y + 6))
}
txt(35,90,[(a) 相移（度）],size:(fs - 1pt), angle:90deg)
txt(35,270,[(b) 振幅比],size:(fs - 1pt), angle:90deg)
txt(355,360,[地下水位埋深（m）],size:fs)
for i in range(4) { txt(55+i*200, 378, str(i*5), size: (fs - 1pt)) }
txt(45,182,[0],size:(fs - 1pt)); txt(45,20,[1],size:(fs - 1pt))

})
