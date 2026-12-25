// =====================================================================
// 图 8.15 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-8-15.png（443×552）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 443
#let H = 552
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 井水温、气压与水位三参数同步观测（三个纵向面板）
let names = ([温度], [压力], [水位])
for k in range(3) {
  let y0 = 20 + k*175
  rect(55, y0, 425, y0+145, stroke: st(ink,0.5pt))
  txt(240, y0 - 8, names.at(k), size: fs)
  if k == 0 {
    curve(((65,y0+100),(120,y0+95),(180,y0+70),(230,y0+35),(260,y0+30),(300,y0+70),(360,y0+110),(420,y0+120)), stroke: st(dblue,0.8pt))
  } else if k == 1 {
    curve(((65,y0+75),(120,y0+70),(160,y0+55),(210,y0+40),(250,y0+38),(300,y0+55),(350,y0+70),(420,y0+80)), stroke: st(dred,0.8pt))
  } else {
    curve(((65,y0+90),(110,y0+85),(150,y0+65),(190,y0+45),(220,y0+35),(250,y0+50),(300,y0+95),(360,y0+115),(420,y0+120)), stroke: st(dblue,0.8pt))
  }
}
txt(240, 545, [时间], size: fs)

})
