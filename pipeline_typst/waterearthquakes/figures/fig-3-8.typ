// =====================================================================
// 图 3.8 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-3-8.png（443×661）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 443
#let H = 661
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 四联剖面：应变、孔压、水位、降雨随时间的响应过程
let names = ([体应变], [孔隙压力], [水位], [降雨])
for k in range(4) {
  let y0 = 25 + k*155
  let y1 = y0 + 125
  rect(55, y0, 425, y1, stroke: st(ink,0.5pt))
  txt(240, y0 - 8, names.at(k), size: fs)
  if k == 3 {
    for i in range(14) {
      let h = 15 + 35*(calc.rem(i*7 + 3, 11))/11
      rect(65+i*25, y1 - h, 80+i*25, y1, fill: mblue, stroke: none)
    }
  } else {
    curve(((65,y0+55),(100,y0+45),(140,y0+75),(180,y0+50),(205,y0+25),(225,y0+62),(260,y0+80),(320,y0+70),(380,y0+78),(420,y0+76)), stroke: st(dblue,0.8pt))
  }
}
txt(20, 330, [观测], size: fs, angle: 90deg)
txt(240, 652, [时间（天）], size: fs)

})
