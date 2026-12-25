// 图 9.32  电子轨迹穿过一对符号相反的偶极子：Y(mm) 随 s(m) 的偏转
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13.5cm, height: 9.12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt)
#let W = 887
#let H = 599
#let u = 13.5 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(96, 4), anchor: "north-west", text(13pt)[Zgoubi | Zpop])
  draw.content(P(96, 24), anchor: "north-west", text(9pt)[29-11-2023])
  draw.content(P(300, 8), anchor: "north", text(12pt)[Y  (mm) 随 s  (m) 变化])
  let x0 = 96
  let x1 = 878
  let y0 = 38
  let y1 = 590
  let X(s) = x0 + (s + 0.16) / 1.56 * (x1 - x0)
  let Y(v) = y1 - (v + 0.055) / 0.11 * (y1 - y0)
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 0.9pt), fill: none)
  let yz = Y(0)
  draw.line(P(x0, yz), P(x1, yz), stroke: (paint: black, thickness: 0.8pt))
  // 横轴 s：0..1.2（步长 0.2），上下两侧
  for k in range(0, 7) {
    let s = k * 0.2
    draw.line(P(X(s), y1), P(X(s), y1 - 8), stroke: 0.6pt)
    draw.line(P(X(s), y0), P(X(s), y0 + 8), stroke: 0.6pt)
    draw.content(P(X(s), y1 + 22), anchor: "center", text(10pt)[#(if k == 0 { "0.0" } else if k == 1 { "0.2" } else { str(calc.round(s, digits: 2)) })])
  }
  // 纵轴：−0.14 .. 0.4E−1 形式（实际 mm 值：−0.014..0.04）
  let ys = ((0.04, "0.4\nE−1"), (0.02, "0.2\nE−1"), (0.0, "0.0"), (-0.02, "−0.2\nE−1"), (-0.04, "−0.4\nE−1"), (-0.05, [−0.5]), (-0.06, "−0.6\nE−1"), (-0.08, "−0.8\nE−1"), (-0.10, "−0.1"), (-0.12, "−0.12"), (-0.14, "−0.14"))
  for (v, lab) in ys {
    draw.line(P(x0, Y(v)), P(x0 + 8, Y(v)), stroke: 0.6pt)
    draw.line(P(x1, Y(v)), P(x1 - 8, Y(v)), stroke: 0.6pt)
    draw.content(P(x0 - 8, Y(v)), anchor: "east", text(10pt)[#lab])
  }
  // 轨迹曲线：正半周窄（峰 0.053 mm @ s=0.25），负半周宽（谷 −0.054 mm @ s=0.96）
  let pts = ()
  for k in range(0, 261) {
    let s = -0.16 + k / 260 * 1.52
    let v = if s < 0.03 { 0.053 * calc.sin(calc.pi * (s - 0.03) / 0.44) }
      else if s <= 0.47 { 0.053 * calc.sin(calc.pi * (s - 0.03) / 0.44) }
      else { -0.054 * calc.sin(calc.pi * (s - 0.47) / 0.96) }
    pts.push(P(X(s), Y(v * 0.001)))
  }
  draw.line(..pts, stroke: (paint: black, thickness: 1pt))
})
