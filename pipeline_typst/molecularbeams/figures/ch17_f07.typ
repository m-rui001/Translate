// 图 17.7：Cl–Ar 碰撞中 ΔE 随核间距 R 的变化（含 Br Kα 参考线与不同入射能量数据）
// 原图 1145×1350 px；上横轴 t = R(t) [attosec]，下横轴 R (a.u.)，纵轴 ΔE (keV)。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1145
#let H = 1350
#let w-cm = 13
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

#let rv(k) = calc.rem(calc.abs(k * 1103515245 + 12345), 2147483648) / 2147483648

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标框：x 0.005…0.155，y 3.5…12.5
  let bx0 = 178
  let bx1 = 1118
  let by0 = 200
  let by1 = 1218
  let X(r) = bx0 + (r - 0.005) / 0.15 * (bx1 - bx0)
  let Y(v) = by1 - (v - 3.5) / 9.0 * (by1 - by0)

  // ---- 坐标框与刻度 ----
  draw.rect(P(bx0, by0), P(bx1, by1), stroke: 1.4pt + black)
  // 下横轴刻度 0.02, 0.06, 0.10, 0.14
  for r in (0.02, 0.06, 0.10, 0.14) {
    draw.line(P(X(r), by1), P(X(r), by1 - 16), stroke: 1.3pt + black)
    draw.line(P(X(r), by0), P(X(r), by0 + 12), stroke: 1.0pt + black)
    draw.content(P(X(r), by1 + 50), text(size: 12pt)[#r])
  }
  // 上横轴 t=R(t) [attosec]：0 在左，0.5 中，1 右
  for (t, r) in ((0, 0.005), (0.5, 0.08), (1, 0.15)) {
    draw.line(P(X(r), by0), P(X(r), by0 + 22), stroke: 2.2pt + black)
    draw.content(P(X(r), by0 - 42), text(size: 13pt)[#if t == 0 [0] else [#t]])
  }
  // 纵轴刻度 4…12
  for v in range(4, 13, step: 2) {
    draw.line(P(bx0, Y(v)), P(bx0 + 16, Y(v)), stroke: 1.3pt + black)
    draw.line(P(bx1, Y(v)), P(bx1 - 12, Y(v)), stroke: 1.0pt + black)
    draw.content(P(bx0 - 34, Y(v) - 8), text(size: 12pt)[#v])
  }
  // 中间小刻度
  for v in (5, 7, 9, 11) {
    draw.line(P(bx0, Y(v)), P(bx0 + 8, Y(v)), stroke: 0.9pt + black)
  }

  // ---- 三条理论曲线 ----
  // 实线：ΔE ≈ 8.9 * exp(-R/0.085) + 3.6 之类下降曲线
  let solid = ()
  let dashed = ()
  let dotdash = ()
  for k in range(0, 121) {
    let r = 0.006 + k * 0.00124
    let y1 = 3.55 + 9.0 * calc.exp(-(r - 0.005) / 0.062)
    let y2 = 5.35 + 7.4 * calc.exp(-(r - 0.005) / 0.085)
    let y3 = 4.95 + 7.2 * calc.exp(-(r - 0.005) / 0.042)
    solid.push(P(X(r), Y(y1)))
    dashed.push(P(X(r), Y(y2)))
    dotdash.push(P(X(r), Y(y3)))
  }
  draw.line(..solid, stroke: 1.6pt + black)
  draw.line(..dashed, stroke: (paint: black, thickness: 1.4pt, dash: "dashed"))
  draw.line(..dotdash, stroke: (paint: black, thickness: 1.4pt, dash: "dash-dotted"))

  // ---- 数据点（按 4 种能量分符号）及水平/垂直误差棒 ----
  // 基准趋势：y ≈ 3.55 + 9 exp(-(r-0.005)/0.062)
  let trend(r) = 4.2 + 9.3 * calc.exp(-(r - 0.005) / 0.062)
  // 20 MeV 实心菱形（低 R 区）
  let d20 = ((0.012, 10.55), (0.014, 11.0), (0.017, 10.1), (0.019, 10.0), (0.021, 9.0),
             (0.024, 9.05), (0.028, 8.55), (0.031, 8.45), (0.035, 8.2), (0.039, 7.85),
             (0.043, 7.9), (0.048, 7.3), (0.052, 7.15), (0.060, 7.0), (0.068, 6.55))
  for (r, v) in d20 {
    let xx = X(r)
    let yy = Y(v)
    // 水平误差棒
    let hw = 0.006 * r + 0.002
    draw.line(P(X(r - hw), yy), P(X(r + hw), yy), stroke: 1.0pt + black)
    let d = 8 * u
    let poly = ((xx, yy - d * 100), (xx + d * 100, yy), (xx, yy + d * 100), (xx - d * 100, yy))
    draw.line(..poly, close: true, fill: black, stroke: none)
  }
  // 10 MeV 实心圆
  let d10 = ((0.030, 8.3), (0.036, 8.05), (0.040, 7.7), (0.044, 7.45), (0.049, 7.15),
             (0.054, 7.1), (0.059, 7.0), (0.063, 6.65))
  for (r, v) in d10 {
    draw.line(P(X(r - 0.004), Y(v)), P(X(r + 0.004), Y(v)), stroke: 1.0pt + black)
    draw.circle(P(X(r), Y(v)), radius: 5 * u, fill: black, stroke: none)
  }
  // 5 MeV 实心/空心倒三角
  let d5 = ((0.045, 8.1), (0.050, 7.65), (0.056, 7.2), (0.060, 6.95), (0.065, 6.6), (0.070, 6.45), (0.075, 6.2))
  for (r, v) in d5 {
    let xx = X(r)
    let yy = Y(v)
    draw.line(P(X(r - 0.005), yy), P(X(r + 0.005), yy), stroke: 1.0pt + black)
    let s = 6
    draw.line(P(xx - s * u * 100, yy - s * u * 100), P(xx + s * u * 100, yy - s * u * 100), P(xx, yy + s * u * 130), close: true, fill: black, stroke: none)
  }
  // 2.5 MeV 空心方块 / 空心圆（高 R 区）
  let d25 = ((0.060, 6.95), (0.068, 6.55), (0.072, 6.75), (0.080, 6.1), (0.085, 6.2),
             (0.091, 5.85), (0.095, 5.65), (0.100, 5.85), (0.106, 5.45), (0.112, 5.5),
             (0.120, 5.2), (0.132, 5.05))
  for (r, v) in d25 {
    let xx = X(r)
    let yy = Y(v)
    draw.line(P(X(r - 0.008), yy), P(X(r + 0.008), yy), stroke: 1.0pt + black)
    let s = 6
    draw.line(P(xx - s * u * 100, yy - s * u * 100), P(xx + s * u * 100, yy - s * u * 100),
      P(xx + s * u * 100, yy + s * u * 100), P(xx - s * u * 100, yy + s * u * 100), close: true, fill: white, stroke: 1.2pt + black)
  }
  // 若干空心圆与带上下误差棒的散点
  let dopen = ((0.055, 7.45), (0.062, 6.85), (0.068, 6.5), (0.076, 6.15), (0.084, 5.85), (0.092, 5.75), (0.100, 5.7), (0.115, 5.4))
  for (r, v) in dopen {
    draw.circle(P(X(r), Y(v)), radius: 5.5 * u, fill: white, stroke: 1.2pt + black)
  }

  // ---- Br Kα 参考线与标注 ----
  draw.line(P(bx0, Y(11.9)), P(bx0 + 60, Y(11.9)), stroke: 1.2pt + black)
  draw.content(P(bx0 + 28, Y(11.9) - 26), text(size: 11pt)[Br K#sub[α]])
  // 左上角虚线外推
  draw.line(P(bx0, Y(12.35)), P(X(0.03), Y(11.3)), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))

  // ---- 标题与标注 ----
  draw.content(P(600, 222), text(size: 16pt)[Cl - Ar])
  // 图例（右上）
  let lx = 880
  let ly = 330
  let items = (("2.5 MeV", "square"), ("5 MeV", "tri"), ("10 MeV", "dot"), ("20 MeV", "diamond"))
  for (i, (lab, kind)) in items.enumerate() {
    let yy = ly + i * 46
    let xx = lx
    if kind == "square" {
      let s = 6
      draw.line(P(xx - s * u * 100, yy - s * u * 100), P(xx + s * u * 100, yy - s * u * 100),
        P(xx + s * u * 100, yy + s * u * 100), P(xx - s * u * 100, yy + s * u * 100), close: true, fill: black, stroke: none)
      draw.line(P(xx + 38 - s * u * 100, yy - s * u * 100), P(xx + 38 + s * u * 100, yy - s * u * 100),
        P(xx + 38 + s * u * 100, yy + s * u * 100), P(xx + 38 - s * u * 100, yy + s * u * 100), close: true, fill: white, stroke: 1.2pt + black)
    } else if kind == "tri" {
      let s = 7
      draw.line(P(xx - s * u * 100, yy - s * u * 100), P(xx + s * u * 100, yy - s * u * 100), P(xx, yy + s * u * 100), close: true, fill: black, stroke: none)
      draw.line(P(xx + 38 - s * u * 100, yy - s * u * 100), P(xx + 38 + s * u * 100, yy - s * u * 100), P(xx + 38, yy + s * u * 100), close: true, fill: white, stroke: 1.2pt + black)
    } else if kind == "dot" {
      draw.circle(P(xx, yy), radius: 6 * u, fill: black, stroke: none)
      draw.circle(P(xx + 38, yy), radius: 6 * u, fill: white, stroke: 1.2pt + black)
    } else {
      let s = 8
      draw.line(P(xx, yy - s), P(xx + s, yy), P(xx, yy + s), P(xx - s, yy), close: true, fill: black, stroke: none)
    }
    draw.content(P(lx + 76, yy - 9), text(size: 11pt)[#lab])
  }

  // ---- 轴标题 ----
  draw.content(P(640, 48), text(size: 15pt)[t = R(t)（阿秒）])
  draw.line(P(800, 86), P(900, 86), stroke: 2.6pt + black)
  draw.line(P(886, 72), P(900, 86), stroke: 2.6pt + black)
  draw.line(P(886, 100), P(900, 86), stroke: 2.6pt + black)
  draw.content(P(1060, 1290), text(size: 14pt)[R（任意单位）])
  draw.content(P(52, 650), text(size: 14pt, rotate(-90deg, reflow: true)[ΔE（keV）]))
})
