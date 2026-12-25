// CD3/CD56 二维荧光密度的分组等高线（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 10cm, height: 10cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 10.0 / 800
#let X(v) = 78 + (v + 5) * 72
#let Y(v) = 720 - (v + 3) * 72
// 旋转椭圆等高线
#let ell(cx, cy, rx, ry, ang, fill, stroke) = {
  let pts = ()
  for k in range(0, 61) {
    let a = 2 * calc.pi * k / 60
    let ex = rx * calc.cos(a); let ey = ry * calc.sin(a)
    pts.push((X(cx + ex * calc.cos(ang) - ey * calc.sin(ang)), Y(cy + ex * calc.sin(ang) + ey * calc.cos(ang))))
  }
  draw.line(..pts.map(p => P(u, p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
}
#context canvas({
  bg(u, 800, 800)
  gpanel(u, 66, 18, 760, 750, fill: rgb("#EBEBEB"))
  gaxis(u, 66, 18, 760, 750,
    xticks: ((X(-4), "-4"), (X(-2), "-2"), (X(0), "0"), (X(2), "2"), (X(4), "4"), (X(6), "6"), (X(8), "8")),
    yticks: ((Y(-2), "-2"), (Y(0), "0"), (Y(2), "2"), (Y(4), "4"), (Y(6), "6"), (Y(8), "8")),
    xlab: "CD3all", ylab: "CD56all", xoff: 16, yoff: 8, xlab-off: 42, ylab-off: 46, tick: 12pt, lab: 15pt)
  // 两处密度峰：(-3.4,-1.2) 与 (3.6,-1.4)，由外到内蓝→青→绿→黄→红
  let lv = ((2.7, 2.1, rgb("#3B4CC0")), (2.3, 1.8, rgb("#5B8CE6")), (1.9, 1.5, rgb("#4DB7C9")), (1.5, 1.2, rgb("#46C46A")), (1.1, 0.9, rgb("#E8D53A")), (0.7, 0.55, rgb("#F39A2B")), (0.4, 0.32, rgb("#E8412C")))
  for (rx, ry, col) in lv {
    ell(-3.4, -1.2, rx, ry, 20deg, rgb("#EBEBEB"), 1.2pt + rgb("#333333"))
  }
  for (rx, ry, col) in lv {
    ell(-3.4, -1.2, rx * 0.55, ry * 0.55, 20deg, col, 0.8pt + rgb("#333333"))
  }
  for (rx, ry, col) in lv {
    ell(3.6, -1.4, rx * 0.8, ry * 0.75, -15deg, col, 0.8pt + rgb("#333333"))
  }
  // 少量背景点
  for i in range(0, 90) {
    let x = -4.5 + 12 * rnd(i, seed: 3); let y = -2.2 + 9 * rnd(i, seed: 7)
    dot(u, X(x), Y(y), r: 1.6, fill: rgb("#444444"))
  }
})
