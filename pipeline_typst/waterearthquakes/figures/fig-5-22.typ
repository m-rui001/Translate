// =====================================================================
// 图 5.22 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-5-22.png（532×889）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 532
#let H = 889
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 潮汐应变与井水位、气压的多参数同步记录（三个面板）
let names = ([潮汐应变], [水位], [大气压])
for k in range(3) {
  let y0 = 20 + k*285
  rect(55, y0, 515, y0+250, stroke: st(ink,0.5pt))
  txt(285, y0 - 8, names.at(k), size: fs)
  let pts = ()
  for i in range(50) {
    let t = i/49
    let v = 0.5 + 0.3*calc.sin(t*30) + 0.05*calc.sin(t*120) - k*0.15
    pts.push((65 + t*440, y0 + 230 - v*200))
  }
  curve(pts, stroke: st(dblue,0.7pt))
}
txt(285, 882, [时间], size: fs)

})
