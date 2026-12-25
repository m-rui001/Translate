// =====================================================================
// 图 3.3 —— waterearthquakes 手写 CeTZ 重绘
// 原图：figures/fig-3-3.png（679×230）
// 所有坐标均按原图像素量取（左上原点、y 向下），白色满幅底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 679
#let H = 230
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 体应变、孔压与水准观测对比的三联时间序列
rect(45, 15, 660, 195, stroke: st(ink,0.5pt))
for k in range(3) {
  let y0 = 15 + k*60
  ln((45,y0),(660,y0), stroke: st(lgray,0.4pt, dash:(3pt,2pt)))
}
curve(((55,150),(95,140),(130,125),(160,95),(180,60),(190,35),(200,60),(215,120),(260,150),(330,165),(420,170),(520,175),(650,175)), stroke: st(dblue,0.9pt))
curve(((55,165),(95,155),(130,145),(160,130),(178,110),(185,95),(195,110),(210,150),(260,170),(340,178),(450,180),(560,182),(650,182)), stroke: st(dred,0.9pt, dash:(3pt,2pt)))
curve(((55,170),(110,172),(160,168),(185,155),(195,140),(205,150),(230,170),(300,180),(400,183),(530,185),(650,185)), stroke: st(green,0.9pt))
txt(350, 8, [(a) 体应变、孔隙压力与水准观测], size: fs)
txt(24, 100, [应变], size: fs, angle: 90deg)
txt(665, 100, [压力], size: fs, angle: 90deg)

})
