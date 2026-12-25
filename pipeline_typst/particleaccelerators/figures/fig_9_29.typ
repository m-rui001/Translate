// 图 9.23  BEND 中平面（y=0）与离中平面 5 cm 处磁场 BZ(s) 分布（zpop 输出）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13.5cm, height: 9.42cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt)
#let W = 887
#let H = 619
#let u = 13.5 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 图题
  draw.content(P(320, 16), anchor: "center", text(11.5pt)[Zgoubi | Zpop])
  draw.content(P(52, 38), anchor: "west", text(10pt)[23-08-2023])
  draw.content(P(300, 38), anchor: "west", text(11.5pt)[BZ  (T) 随 s  (m) 变化])
  // 绘图区
  let x0 = 68
  let x1 = 884
  let y0 = 44
  let y1 = 600
  let X(s) = x0 + s / 3.2 * (x1 - x0)
  let Y(b) = y1 - b / 0.17 * (y1 - y0)
  // 边框与内外刻度
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 0.9pt), fill: none)
  // 横轴：0..3.0 主刻度 0.5，次刻度 0.1（上下两侧）
  for k in range(0, 33) {
    let s = k * 0.1
    let len = if calc.rem(k, 5) == 0 { 9 } else { 4 }
    draw.line(P(X(s), y1), P(X(s), y1 - len), stroke: 0.6pt)
    draw.line(P(X(s), y0), P(X(s), y0 + len), stroke: 0.6pt)
    if calc.rem(k, 5) == 0 and s <= 3.0 { draw.content(P(X(s), y1 + 16), anchor: "center", text(10pt)[#(if s == 0 { "0.0" } else { str(s) })]) }
  }
  // 纵轴：0..0.16 主刻度 0.02，次刻度 0.004（左右两侧）
  for k in range(0, 43) {
    let b = k * 0.004
    let len = if calc.rem(k, 5) == 0 { 9 } else { 4 }
    draw.line(P(x0, Y(b)), P(x0 + len, Y(b)), stroke: 0.6pt)
    draw.line(P(x1, Y(b)), P(x1 - len, Y(b)), stroke: 0.6pt)
    if calc.rem(k, 5) == 0 and k <= 40 {
      let lab = if k == 0 { "0.0" } else if k == 25 { "0.1" } else if k == 40 { "0.16" } else { str(calc.round(b, digits: 2)) }
      draw.content(P(x0 - 8, Y(b)), anchor: "east", text(10pt)[#lab])
    }
  }
  // 曲线 1（灰色：离中平面 5 cm 处，渐变上升/下降）
  let gray = rgb("#8a8a8a")
  draw.line(..(
    (0.0, 0.0), (0.03, 0.012), (0.06, 0.045), (0.09, 0.085), (0.12, 0.12), (0.16, 0.145), (0.22, 0.155),
    (0.30, 0.158), (2.45, 0.158), (2.55, 0.155), (2.62, 0.14), (2.70, 0.10), (2.78, 0.055),
    (2.86, 0.015), (2.93, 0.0),
  ).map(p => P(X(p.at(0)), Y(p.at(1)))), stroke: (paint: gray, thickness: 0.9pt))
  // 曲线 2（黑色：中平面，平顶带边缘过冲）
  draw.line(..(
    (0.0, 0.0), (0.02, 0.008), (0.04, 0.035), (0.06, 0.08), (0.08, 0.13), (0.095, 0.165), (0.11, 0.169),
    (0.135, 0.168), (0.16, 0.162), (0.19, 0.159), (0.24, 0.158), (2.60, 0.158), (2.68, 0.16),
    (2.74, 0.169), (2.78, 0.167), (2.83, 0.14), (2.88, 0.09), (2.93, 0.04), (2.98, 0.01), (3.02, 0.0),
  ).map(p => P(X(p.at(0)), Y(p.at(1)))), stroke: (paint: black, thickness: 0.9pt))
})
