// =====================================================================
// 图 13.5 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-13-5.png（443×721）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 443
#let H = 721
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 重点井水位与地球化学指标的多面板时间序列
let names = ([水位], [温度], [电导率], [pH])
for k in range(4) {
  let y0 = 20 + k*175
  rect(50, y0, 425, y0+150, stroke: st(ink,0.5pt))
  txt(237, y0 - 8, names.at(k), size: fs - 1pt)
  curve(((60,y0+110),(100,y0+100),(140,y0+80),(170,y0+50),(195,y0+95),(230,y0+115),(300,y0+125),(415,y0+128)), stroke: st(dblue,0.6pt))
}
txt(237, 715, [时间], size: fs)

})
