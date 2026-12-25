// 图 9.39  通过 Gγ = 7 − νZ 自旋共振加速：动能（MeV）随圈数（0–6000），含自旋共振水平线 836 MeV
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13.5cm, height: 9.05cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt)
#let W = 886
#let H = 594
#let u = 13.5 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(58, 2), anchor: "north-west", text(12pt)[Zgoubi | Zpop])
  draw.content(P(58, 22), anchor: "north-west", text(9pt)[25-08-2023])
  draw.content(P(390, 8), anchor: "north", text(13pt)[动能   (MeV) 随 圈数 变化])
  let x0 = 60
  let x1 = 872
  let y0 = 34
  let y1 = 580
  let X(t) = x0 + (t + 100) / 6100 * (x1 - x0)
  let Y(v) = y1 - (v - 832) / 10.6 * (y1 - y0)
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 0.9pt), fill: none)
  // 横轴 turn 0..6000（上下刻度）
  for k in range(0, 7) {
    let t = k * 1000
    draw.line(P(X(t), y1), P(X(t), y1 - 8), stroke: 0.6pt)
    draw.line(P(X(t), y0), P(X(t), y0 + 8), stroke: 0.6pt)
    if k > 0 { draw.content(P(X(t), y1 + 18), anchor: "center", text(10pt)[#t]) }
  }
  // 纵轴能量 832..842（步长 2；左右两侧）
  for v in (832, 834, 836, 838, 840, 842) {
    draw.line(P(x0, Y(v)), P(x0 + 8, Y(v)), stroke: 0.6pt)
    draw.line(P(x1, Y(v)), P(x1 - 8, Y(v)), stroke: 0.6pt)
    draw.content(P(x0 - 8, Y(v)), anchor: "east", text(10pt)[#v])
  }
  // 自旋共振水平线 836 MeV
  draw.line(P(x0, Y(836)), P(x1, Y(836)), stroke: (paint: black, thickness: 1pt))
  // 4 条能量振荡曲线（围绕线性爬升）+ 1 条平直斜线
  let base(t) = 833.05 + 9.0 * t / 6000
  // 平直斜线（无振荡，略低）
  draw.line(P(X(0), Y(base(0) - 0.35)), P(X(5600), Y(base(5600) - 0.28)), stroke: (paint: black, thickness: 0.9pt))
  // 四条振荡曲线：振幅、周期、相位各不同
  for (amp, per, ph, off) in ((0.72, 1050, 0.45, 0.0), (0.62, 1000, 1.8, 0.12), (0.52, 1120, 3.1, 0.05), (0.44, 1180, 4.4, -0.05)) {
    let pts = ()
    for k in range(0, 301) {
      let t = k / 300 * 5900
      let env = 0.72 + 0.28 * (t / 5900)
      let v = base(t) + off + amp * env * calc.sin(2 * calc.pi * t / per + ph)
      pts.push(P(X(t), Y(v)))
    }
    draw.line(..pts, stroke: (paint: black, thickness: 0.9pt))
  }
})
