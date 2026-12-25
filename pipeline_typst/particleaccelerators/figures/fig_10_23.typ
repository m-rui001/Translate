// 图 10.24  径向与轴向调谐 νR、νZ 随相对动量的变化（左：间隙高度…；右：…），压实惩罚值（右轴对数，橙色方块）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 5.06cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt)
#let W = 1358
#let H = 458
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#let purp = rgb("#5a3a9a")
#let green = rgb("#1f9a7a")
#let blue = rgb("#3a8fc8")
#let orange = rgb("#e8a020")
// 单幅面板
#let panel(x0, x1, y0, y1, ym_lo: 1.0, ym_hi: 4.5, pl_lo: -12, pl_hi: -5, title: "") = {
  let X(p) = x0 + (p - 0.2) / 0.8 * (x1 - x0)
  let Y(v) = y1 - (v - ym_lo) / (ym_hi - ym_lo) * (y1 - y0)
  // 左轴 νR, νZ：1..4.5（步长 0.5）
  for k in range(0, 8) {
    let v = 1 + k * 0.5
    draw.line(P(x0, Y(v)), P(x0 - 7, Y(v)), stroke: 0.6pt)
    draw.line(P(x1, Y(v)), P(x1 + 7, Y(v)), stroke: 0.5pt)
    draw.content(P(x0 - 10, Y(v)), anchor: "east", text(7pt)[#(if k == 0 { "1" } else if k == 7 { "4.5" } else { str(calc.round(v, digits: 1)) })])
  }
  // 右轴 penalty 对数：10^pl_lo .. 10^pl_hi
  for k in range(pl_lo, pl_hi + 1) {
    let yy = y1 - (k - pl_lo) / (pl_hi - pl_lo) * (y1 - y0)
    draw.line(P(x1, yy), P(x1 + 7, yy), stroke: 0.5pt)
    draw.content(P(x1 + 10, yy), anchor: "west", text(6pt)[1×10$#(k)$])
  }
  // x 轴 0.2..1.0（步长 0.1）
  for k in range(0, 9) {
    let p = 0.2 + k * 0.1
    draw.line(P(X(p), y1), P(X(p), y1 - 7), stroke: 0.6pt)
    draw.line(P(X(p), y0), P(X(p), y0 + 7), stroke: 0.6pt)
    draw.content(P(X(p), y1 + 15), anchor: "center", text(7pt)[#(if k == 0 { "0.2" } else if k == 8 { "1" } else { "0." + str(k) })])
  }
  draw.content(P((x0 + x1) / 2, y1 + 34), anchor: "center", text(8pt)[$p \/ p_"ref"$])
  draw.content(P(x0 - 32, (y0 + y1) / 2), anchor: "center", text(8pt, rotate(-90deg)[$ν_R, ν_Z$]))
  draw.content(P(x1 + 50, (y0 + y1) / 2), anchor: "center", text(8pt, rotate(90deg)[罚值]))
  // 图例（左上）
  draw.content(P(x0 + 44, y0 + 10), anchor: "center", text(7pt)[$ν_R$])
  draw.circle(P(x0 + 62, y0 + 10), radius: 2.2 * u, fill: white, stroke: (paint: purp, thickness: 1pt))
  draw.content(P(x0 + 6, y0 + 28), anchor: "center", text(7pt)[$ν_Z$])
  draw.circle(P(x0 + 24, y0 + 28), radius: 2.0 * u, fill: green, stroke: none)
  draw.content(P(x0 + 108, y0 + 10), anchor: "center", text(7pt)[sqrt(1+k)])
  draw.line(P(x0 + 96, y0 + 20), P(x0 + 136, y0 + 20), stroke: (paint: blue, thickness: 1pt))
  draw.content(P(x0 + 78, y0 + 30), anchor: "center", text(7pt)["grep.out" u :5])
  draw.rect(P(x0 + 118, y0 + 24), P(x0 + 128, y0 + 32), fill: white, stroke: (paint: orange, thickness: 1pt))
  return (X: X, Y: Y)
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ================= 左面板（间隙高度…） =================
  let x0 = 66
  let x1 = 648
  let y0 = 14
  let y1 = 396
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 0.9pt), fill: none)
  let X(p) = x0 + (p - 0.2) / 0.8 * (x1 - x0)
  let Y(v) = y1 - (v - 1) / 3.5 * (y1 - y0)
  for k in range(0, 8) {
    let v = 1 + k * 0.5
    draw.line(P(x0, Y(v)), P(x0 - 7, Y(v)), stroke: 0.6pt)
    draw.line(P(x1, Y(v)), P(x1 + 7, Y(v)), stroke: 0.5pt)
    draw.content(P(x0 - 10, Y(v)), anchor: "east", text(7pt)[#(if k == 0 { "1" } else if k == 7 { "4.5" } else { str(calc.round(v, digits: 1)) })])
  }
  for k in range(-12, -4) {
    let yy = y1 - (k + 12) / 7 * (y1 - y0)
    draw.line(P(x1, yy), P(x1 + 7, yy), stroke: 0.5pt)
    draw.content(P(x1 + 10, yy), anchor: "west", text(5.5pt)[1×10$#(k)$])
  }
  for k in range(0, 9) {
    let p = 0.2 + k * 0.1
    draw.line(P(X(p), y1), P(X(p), y1 - 7), stroke: 0.6pt)
    draw.line(P(X(p), y0), P(X(p), y0 + 7), stroke: 0.6pt)
    draw.content(P(X(p), y1 + 15), anchor: "center", text(7pt)[#(if k == 0 { "0.2" } else if k == 8 { "1" } else { "0." + str(k) })])
  }
  draw.content(P((x0 + x1) / 2, y1 + 34), anchor: "center", text(8pt)[$p \/ p_"ref"$])
  draw.content(P(x0 - 32, (y0 + y1) / 2), anchor: "center", text(8pt, rotate(-90deg)[$ν_R, ν_Z$]))
  draw.content(P(x1 + 50, (y0 + y1) / 2), anchor: "center", text(8pt, rotate(90deg)[罚值]))
  // 图例
  draw.content(P(x0 + 74, y0 + 14), anchor: "center", text(7pt)[$ν_R$])
  draw.circle(P(x0 + 92, y0 + 14), radius: 2.2 * u, fill: white, stroke: (paint: purp, thickness: 1pt))
  draw.content(P(x0 + 66, y0 + 34), anchor: "center", text(7pt)[$ν_Z$])
  draw.circle(P(x0 + 84, y0 + 34), radius: 2.0 * u, fill: green, stroke: none)
  draw.content(P(x0 + 178, y0 + 14), anchor: "center", text(7pt)[sqrt(1+k)])
  draw.line(P(x0 + 158, y0 + 26), P(x0 + 198, y0 + 26), stroke: (paint: blue, thickness: 1pt))
  draw.content(P(x0 + 142, y0 + 38), anchor: "center", text(7pt)["grep.out" u :5])
  draw.rect(P(x0 + 188, y0 + 32), P(x0 + 198, y0 + 40), fill: white, stroke: (paint: orange, thickness: 1pt))
  // 曲线：νR 约 3.76 平；νZ 1.22→1.42；sqrt(1+k) ≈ 2.94 水平线
  draw.line(P(X(0.28), Y(2.94)), P(X(0.95), Y(2.94)), stroke: (paint: blue, thickness: 1pt))
  for k in range(0, 15) {
    let p = 0.28 + k * 0.048
    draw.circle(P(X(p), Y(3.76 + 0.006 * calc.sin(k))), radius: 2.4 * u, fill: white, stroke: (paint: purp, thickness: 1.1pt))
    draw.circle(P(X(p), Y(1.22 + (p - 0.28) * 0.30 + 0.012 * calc.sin(k))), radius: 2.0 * u, fill: green, stroke: none)
  }
  // penalty 方块（右轴对数：左轴 y 与右轴 log 映射一致：y_left段 1..4.5 ↔ log 1e-12..1e-5）
  let p2y(logv) = y1 - (logv + 12) / 7 * (y1 - y0)
  for (k, lg) in ((0, -9.4), (1, -8.6), (2, -9.6), (3, -10.2), (4, -9.3), (5, -9.2), (6, -8.7), (7, -8.4),
      (8, -8.7), (9, -7.6), (10, -7.3), (11, -8.0), (12, -7.1), (13, -10.6), (14, -7.4), (15, -7.0), (16, -6.7), (17, -5.6), (18, -5.4)) {
    let p = 0.28 + k * 0.040
    let yy = p2y(lg)
    draw.rect(P(X(p) - 4, yy - 4), P(X(p) + 4, yy + 4), fill: white, stroke: (paint: orange, thickness: 1.1pt))
  }

  // ================= 右面板 =================
  let rx0 = 750
  let rx1 = 1326
  let ry0 = 14
  let ry1 = 396
  draw.rect(P(rx0, ry0), P(rx1, ry1), stroke: (paint: black, thickness: 0.9pt), fill: none)
  let RXX(p) = rx0 + (p - 0.2) / 0.8 * (rx1 - rx0)
  let RYY(v) = ry1 - (v - 1) / 4.0 * (ry1 - ry0)
  for k in range(0, 9) {
    let v = 1 + k * 0.5
    draw.line(P(rx0, RYY(v)), P(rx0 - 7, RYY(v)), stroke: 0.6pt)
    draw.line(P(rx1, RYY(v)), P(rx1 + 7, RYY(v)), stroke: 0.5pt)
    draw.content(P(rx0 - 10, RYY(v)), anchor: "east", text(7pt)[#(if k == 0 { "1" } else if k == 8 { "5" } else { str(calc.round(v, digits: 1)) })])
  }
  for k in range(-12, -2) {
    let yy = ry1 - (k + 12) / 10 * (ry1 - ry0)
    draw.line(P(rx1, yy), P(rx1 + 7, yy), stroke: 0.5pt)
    draw.content(P(rx1 + 10, yy), anchor: "west", text(5.5pt)[1×10$#(k)$])
  }
  for k in range(0, 9) {
    let p = 0.2 + k * 0.1
    draw.line(P(RXX(p), ry1), P(RXX(p), ry1 - 7), stroke: 0.6pt)
    draw.line(P(RXX(p), ry0), P(RXX(p), ry0 + 7), stroke: 0.6pt)
    draw.content(P(RXX(p), ry1 + 15), anchor: "center", text(7pt)[#(if k == 0 { "0.2" } else if k == 8 { "1" } else { "0." + str(k) })])
  }
  draw.content(P((rx0 + rx1) / 2, ry1 + 34), anchor: "center", text(8pt)[$p \/ p_"ref"$])
  draw.content(P(rx0 - 32, (ry0 + ry1) / 2), anchor: "center", text(8pt, rotate(-90deg)[$ν_R, ν_Z$]))
  draw.content(P(rx1 + 50, (ry0 + ry1) / 2), anchor: "center", text(8pt, rotate(90deg)[罚值]))
  // 图例
  draw.content(P(rx0 + 74, ry0 + 14), anchor: "center", text(7pt)[$ν_R$])
  draw.circle(P(rx0 + 92, ry0 + 14), radius: 2.2 * u, fill: white, stroke: (paint: purp, thickness: 1pt))
  draw.content(P(rx0 + 66, ry0 + 34), anchor: "center", text(7pt)[$ν_Z$])
  draw.circle(P(rx0 + 84, ry0 + 34), radius: 2.0 * u, fill: green, stroke: none)
  draw.content(P(rx0 + 178, ry0 + 14), anchor: "center", text(7pt)[sqrt(1+k)])
  draw.line(P(rx0 + 158, ry0 + 26), P(rx0 + 198, ry0 + 26), stroke: (paint: blue, thickness: 1pt))
  draw.content(P(rx0 + 142, ry0 + 38), anchor: "center", text(7pt)["grep.out" u :5])
  draw.rect(P(rx0 + 188, ry0 + 32), P(rx0 + 198, ry0 + 40), fill: white, stroke: (paint: orange, thickness: 1pt))
  // 曲线：νR 从 3.77 缓降至 3.68；νZ 1.43 平；sqrt(1+k) 2.94
  draw.line(P(RXX(0.28), RYY(2.94)), P(RXX(0.95), RYY(2.94)), stroke: (paint: blue, thickness: 1pt))
  for k in range(0, 15) {
    let p = 0.28 + k * 0.048
    draw.circle(P(RXX(p), RYY(3.78 - (p - 0.28) * 0.17)), radius: 2.4 * u, fill: white, stroke: (paint: purp, thickness: 1.1pt))
    draw.circle(P(RXX(p), RYY(1.43 + 0.01 * calc.sin(k))), radius: 2.0 * u, fill: green, stroke: none)
  }
  let p2y2(logv) = ry1 - (logv + 12) / 10 * (ry1 - ry0)
  for (k, lg) in ((0, -5.6), (1, -5.5), (2, -3.2), (3, -5.3), (4, -3.8), (5, -5.1), (6, -4.5), (7, -3.5), (8, -3.4),
      (9, -4.8), (10, -4.6), (11, -3.8), (12, -5.0), (13, -4.4), (14, -4.2), (15, -5.6), (16, -5.7), (17, -5.9), (18, -6.1), (19, -5.0)) {
    let p = 0.28 + k * 0.036
    let yy = p2y2(lg)
    draw.rect(P(RXX(p) - 4, yy - 4), P(RXX(p) + 4, yy + 4), fill: white, stroke: (paint: orange, thickness: 1.1pt))
  }
})
