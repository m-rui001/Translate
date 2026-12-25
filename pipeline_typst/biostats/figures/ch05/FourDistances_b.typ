// 马氏距离的等距线：倾斜同心椭圆（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 10cm, height: 9.72cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 10.0 / 1138
#context canvas({
  bg(u, 1138, 1106)
  arw(u, 110, 572, 1090, 572, stroke: 2.2pt + black, fill: black, scale: 0.9)
  arw(u, 552, 1030, 552, 42, stroke: 2.2pt + black, fill: black, scale: 0.9)
  // 旋转 -40° 的同心椭圆
  for (rx, ry) in ((345, 275), (440, 350), (545, 435)) {
    let pts = ()
    for k in range(0, 121) {
      let a = 2 * calc.pi * k / 120
      let ex = rx * calc.cos(a); let ey = ry * calc.sin(a)
      let ang = -40deg
      pts.push((552 + ex * calc.cos(ang) - ey * calc.sin(ang), 542 + ex * calc.sin(ang) + ey * calc.cos(ang)))
    }
    pl(u, pts, stroke: 4.5pt + black)
  }
  dot(u, 552, 542, r: 17, fill: black)
})
