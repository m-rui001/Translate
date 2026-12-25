// 马氏距离等距椭圆与样本点（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 10cm, height: 10cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 10.0 / 720
#context canvas({
  bg(u, 720, 720)
  arw(u, 70, 360, 710, 360, stroke: 1.8pt + black, fill: black, scale: 0.7)
  arw(u, 360, 700, 360, 30, stroke: 1.8pt + black, fill: black, scale: 0.7)
  // 倾斜同心椭圆（中心稍偏）
  for (rx, ry, cx, cy) in ((150, 90, 360, 350), (240, 145, 360, 350), (330, 200, 360, 350)) {
    let pts = ()
    for k in range(0, 121) {
      let a = 2 * calc.pi * k / 120
      let ex = rx * calc.cos(a); let ey = ry * calc.sin(a); let ang = -25deg
      pts.push((cx + ex * calc.cos(ang) - ey * calc.sin(ang), cy + ex * calc.sin(ang) + ey * calc.cos(ang)))
    }
    pl(u, pts, stroke: 1.6pt + rgb("#777777"))
  }
  dot(u, 360, 350, r: 6, fill: black)
  // 一个离群的红色点及其椭圆切线方向
  dot(u, 560, 240, r: 7, fill: rgb("#E41A1C"))
  txt(u, 580, 230, "A", size: 14pt)
})
