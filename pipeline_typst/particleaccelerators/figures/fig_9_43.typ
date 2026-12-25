// 图 9.31  去极化共振交叉：Sz 随 aγ 的演化（aγ = 21 − Qy 附近共振，4.5 GeV）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13.5cm, height: 9.48cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt)
#let W = 887
#let H = 623
#let u = 13.5 / W
#let P(x, y) = (x * u, -y * u)
#let lcg(seed) = calc.rem(seed * 1103515245 + 12345, 2147483648)
#let rnd(seed) = lcg(seed) / 2147483648
#let gauss(seed) = rnd(seed * 2 + 3) + rnd(seed * 2 + 7) - 1
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 图题
  draw.content(P(56, 4), anchor: "north-west", text(12pt)[Zgoubi | Zpop])
  draw.content(P(56, 22), anchor: "north-west", text(9pt)[14-05-2017])
  draw.content(P(290, 10), anchor: "north", text(12pt)[SZ 随 aγ 变化])
  // 绘图区
  let x0 = 62
  let x1 = 878
  let y0 = 32
  let y1 = 608
  let X(v) = x0 + (v - 1) / 16.2 * (x1 - x0)
  let Y(v) = y1 - (v - 0.18) / 0.84 * (y1 - y0)
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 0.9pt), fill: none)
  // 横轴：aγ 刻度 2..16（步长 2），顶部同刻度
  for k in (2, 4, 6, 8, 10, 12, 14, 16) {
    draw.line(P(X(k), y1), P(X(k), y1 - 8), stroke: 0.6pt)
    draw.line(P(X(k), y0), P(X(k), y0 + 8), stroke: 0.6pt)
    draw.content(P(X(k), y1 + 20), anchor: "center", text(10pt)[#k])
  }
  // 纵轴：Sz 0.2..1.0（步长 0.1），左右两侧
  for i in range(9) {
    let v = 0.2 + i * 0.1
    draw.line(P(x0, Y(v)), P(x0 + 8, Y(v)), stroke: 0.6pt)
    draw.line(P(x1, Y(v)), P(x1 - 8, Y(v)), stroke: 0.6pt)
    draw.content(P(x0 - 8, Y(v)), anchor: "east", text(10pt)[#(if i == 8 { "1." } else { str(calc.round(v, digits: 1)) })])
  }
  // 纵向蓝线 aγ ≈ 10.15
  draw.line(P(X(10.15), y0), P(X(10.15), y1), stroke: (paint: rgb("#2b55c8"), thickness: 1.6pt))
  // 蓝色注释文字
  draw.content(P(X(6.4), Y(0.54)), anchor: "center", text(20pt, fill: rgb("#1c3fb5"))[aγ=21−Qy])
  draw.content(P(X(6.4), Y(0.44)), anchor: "center", text(20pt, fill: rgb("#1c3fb5"))[(4.5 GeV)])
  // 粒子轨迹点云
  for i in range(1500) {
    let ag = 1.0 + rnd(101 + i * 3) * 16.0
    let sz = 0.0
    if ag <= 10.1 {
      // 水平线 Sz = 1（共振前）
      sz = 1.0 - 0.004 * rnd(201 + i * 5)
      if ag > 9.7 { sz -= 0.06 * (ag - 9.7) / 0.4 * (0.3 + 0.7 * rnd(i)) }
    } else if ag < 10.9 {
      // 共振跃迁区
      let k = (ag - 10.1) / 0.8
      sz = 1.0 - k * (0.55 + 0.25 * rnd(251 + i * 3)) + 0.02 * gauss(301 + i * 3)
    } else {
      // 共振后：0.2–0.6 的振荡带（阶梯状）
      let band = 0.44 + 0.03 * calc.sin(ag * 2.4 + 0.4)
      if ag > 14.0 and ag < 15.1 { band = 0.50 + 0.04 * calc.sin(ag * 3.1) }
      if ag > 16.1 { band = 0.52 + 0.12 * (ag - 16.1) }
      sz = band + 0.07 * gauss(401 + i * 5) * (0.5 + 0.5 * calc.sin(ag * 1.7 + i))
      // 上下包络（0.2..0.6）
      sz = calc.max(0.19, calc.min(0.63, sz))
    }
    draw.circle(P(X(ag), Y(sz)), radius: 0.8 * u, fill: black, stroke: none)
  }
})
