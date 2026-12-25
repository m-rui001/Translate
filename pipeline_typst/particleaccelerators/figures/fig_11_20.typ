// =====================================================================
// 图 11.20  最大稳定水平振幅（10、13、15、17、20 MeV 从内到外不变）
// 原图：fig_11_20.png（887×618 px），zpop：Y' (rad) vs. Y (m)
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
  let X(x) = x0 + (x + 0.05) / 0.10 * (x1 - x0)
  let Y(y) = y1 - (y + 0.22) / 0.44 * (y1 - y0)

  // 5 条嵌套不变曲线（倾斜椭圆，随振幅增大略微弯曲成月牙形）
  let cx = 0.0
  let cy = 0.0
  let ang = -0.72
  for j in range(0, 5) {
    let rx = 0.014 + j * 0.0075
    let ry = 0.036 + j * 0.020
    let pts = ()
    for i in range(0, 97) {
      let a = i / 96 * 2 * calc.pi
      let u0 = rx * calc.cos(a)
      let v0 = ry * calc.sin(a)
      // 二次项使远端点内收（月牙）
      let u1 = u0 * (1 - 0.35 * v0 * v0 / (ry * ry))
      let x = cx + u1 * calc.cos(ang) - v0 * calc.sin(ang)
      let y = cy + u1 * calc.sin(ang) + v0 * calc.cos(ang)
      pts.push((X(x), Y(y)))
    }
    curve(pts, stroke: st(rgb("#111111"), 0.8pt), close: true)
    // 在曲线附近撒少量斑点（原图为逐点描迹）
    for i in range(0, 60) {
      let a = i * 2.399963
      let u0 = rx * calc.cos(a) * 1.02
      let v0 = ry * calc.sin(a) * 1.02
      let x = cx + u0 * calc.cos(ang) - v0 * calc.sin(ang)
      let y = cy + u0 * calc.sin(ang) + v0 * calc.cos(ang)
      circle(X(x), Y(y), 1.1, fill: rgb("#222222"), stroke: none)
    }
  }
  // 中心竖直线（x=0）
  ln((x0, y0), (x0, y1), stroke: 1pt)
  ln((x0, y0), (x1, y0), stroke: 1pt)
  ln((x1, y0), (x1, y1), stroke: 1pt)
  ln((x0, y1), (x1, y1), stroke: 1pt)
  ln((X(0), y0), (X(0), y1), stroke: 0.6pt)

  for i in range(0, 5) {
    let x = -0.04 + 0.02 * i
    ln((X(x), y1), (X(x), y1 - 9), stroke: 0.8pt)
    txt(X(x), y1 + 22, calc.round(x, digits: 2), size: 12pt)
  }
  for i in range(0, 9) {
    let y = -0.2 + 0.05 * i
    ln((x0, Y(y)), (x0 + 8, Y(y)), stroke: 0.8pt)
    txt(x0 - 10, Y(y), calc.round(y, digits: 1), size: 12pt, anchor: "right")
  }
  txt(72, 18, [Zgoubi | zpop   Y' (rad) 随 Y (m) 变化], size: 12pt, anchor: "left")
  txt(72, 36, [20-10-2022], size: 8.5pt, anchor: "left")
  txt(450, 20, [Y' (rad)], size: 12pt)
  txt(640, 595, [Y (m)], size: 12pt)
})
