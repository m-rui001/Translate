// =====================================================================
// 图 11.21  最大稳定垂直振幅（10、13、15、17、20 MeV 从内到外不变）
// 原图：fig_11_21.png（887×618 px），zpop：Z' (rad) vs. Z (m)
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(887, 618, wcm: 13)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 887, 618, fill: white, stroke: none)
  let x0 = 69
  let x1 = 885
  let y0 = 42
  let y1 = 591
  let X(x) = x0 + (x + 0.03) / 0.06 * (x1 - x0)
  let Y(y) = y1 - (y + 0.09) / 0.18 * (y1 - y0)

  // 嵌套不变曲线（正向倾斜椭圆，外层呈香蕉形）
  let ang = 0.62
  for j in range(0, 5) {
    let rx = 0.0075 + j * 0.0042
    let ry = 0.024 + j * 0.013
    let pts = ()
    for i in range(0, 97) {
      let a = i / 96 * 2 * calc.pi
      let u0 = rx * calc.cos(a)
      let v0 = ry * calc.sin(a)
      let u1 = u0 * (1 - 0.55 * v0 * v0 / (ry * ry))
      let x = u1 * calc.cos(ang) - v0 * calc.sin(ang)
      let y = u1 * calc.sin(ang) + v0 * calc.cos(ang)
      pts.push((X(x), Y(y)))
    }
    curve(pts, stroke: st(rgb("#111111"), 0.8pt), close: true)
    for i in range(0, 70) {
      let a = i * 2.399963
      let u0 = rx * calc.cos(a) * 1.02
      let v0 = ry * calc.sin(a) * 1.02
      let x = u0 * calc.cos(ang) - v0 * calc.sin(ang)
      let y = u0 * calc.sin(ang) + v0 * calc.cos(ang)
      circle(X(x), Y(y), 1.1, fill: rgb("#222222"), stroke: none)
    }
  }
  rect(x0, y0, x1, y1, fill: none, stroke: 1pt)
  ln((X(0), y0), (X(0), y1), stroke: 0.6pt)
  ln((x0, Y(0)), (x1, Y(0)), stroke: 0.6pt)

  for i in range(0, 5) {
    let x = -0.02 + 0.01 * i
    ln((X(x), y1), (X(x), y1 - 9), stroke: 0.8pt)
    txt(X(x), y1 + 22, calc.round(x, digits: 2), size: 12pt)
  }
  for i in range(0, 9) {
    let y = -0.08 + 0.02 * i
    ln((x0, Y(y)), (x0 + 8, Y(y)), stroke: 0.8pt)
    txt(x0 - 10, Y(y), calc.round(y, digits: 2), size: 12pt, anchor: "right")
  }
  txt(72, 18, [Zgoubi | zpop   Z' (rad) 随 Z (m) 变化], size: 12pt, anchor: "left")
  txt(72, 36, [20-10-2022], size: 8.5pt, anchor: "left")
  txt(450, 20, [Z' (rad)], size: 12pt)
  txt(640, 595, [Z (m)], size: 12pt)
})
