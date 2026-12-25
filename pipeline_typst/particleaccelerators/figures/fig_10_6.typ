// 图 10.7  左：沿 R=const 弧测得的径向扇区偶极三重态半周期垂直磁场 BZ(X)；右：不同能量下 BZ 随方位角
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 5.83cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt)
#let W = 1358
#let H = 528
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#let cols = (rgb("#e8c020"), rgb("#e07b20"), rgb("#d43c2a"), rgb("#9b4dc4"), rgb("#2f7fd6"), rgb("#2aa0a0"), rgb("#8a6a3a"), rgb("#1f3f9a"), rgb("#b8a020"), rgb("#e05070"))
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ================== 左：BZ (Gauss) vs X (cm) ==================
  let x0 = 80
  let x1 = 632
  let y0 = 34
  let y1 = 372
  let X(xv) = x0 + (xv + 120) / 140 * (x1 - x0)
  let Y(yv) = y1 - (yv + 15000) / 35000 * (y1 - y0)
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  // 刻度：X −120..20（步长 20）
  for k in range(0, 8) {
    let xv = -120 + k * 20
    draw.line(P(X(xv), y1), P(X(xv), y1 - 7), stroke: 0.6pt)
    draw.content(P(X(xv), y1 + 18), anchor: "center", text(9pt)[#xv])
  }
  draw.content(P((x0 + x1) / 2, y1 + 50), anchor: "center", text(12pt)[X (cm)])
  // 纵轴 −15000..20000（步长 5000）
  for k in range(0, 8) {
    let yv = -15000 + k * 5000
    draw.line(P(x0, Y(yv)), P(x0 + 7, Y(yv)), stroke: 0.6pt)
    draw.content(P(x0 - 8, Y(yv)), anchor: "east", text(9pt)[#yv])
  }
  draw.content(P(26, 200), anchor: "center", text(12pt, rotate(-90deg)[BZ (Gauss)]))
  let yz = Y(0)
  draw.line(P(x0, yz), P(x1, yz), stroke: (paint: black, thickness: 0.6pt))
  // 10 条曲线：负平台在 −100..−60 cm，跃升于 −60..−40 cm，正平台在 −35..+10 cm
  for j in range(10) {
    let lev = (j + 1) / 10
    let pos = 5200 + lev * 11200      // 正平台 Gauss
    let neg = -(2200 + lev * 7600)    // 负平台 Gauss
    let pts = ()
    for k in range(0, 281) {
      let xv = -120 + k / 280 * 130
      let v = 0
      if xv < -100 { v = 0 - 200 * calc.pow((-100 - xv) / 20, 2) }
      else if xv < -62 { v = neg * calc.exp(-calc.pow((xv + 80) / 14, 4)) + 0.25 * neg * (1 - calc.exp(-calc.pow((xv + 100) / 16, 2))) }
      else if xv <= -40 {
        let t = (xv + 62) / 22
        v = neg + (pos - neg) * calc.pow(calc.max(0, calc.min(1, t)), 1.6)
      } else { v = pos * (0.96 + 0.04 * calc.exp(-(xv + 40) / 15)) }
      if xv > 8 { v = v * calc.exp(-calc.pow((xv - 8) / 8, 2)) * 0.999 }
      pts.push(P(X(xv), Y(v)))
    }
    draw.line(..pts, stroke: (paint: cols.at(calc.rem(j, cols.len())), thickness: 0.7pt))
  }

  // ================== 右：BZ (T) vs angle (rad) ==================
  let rx0 = 752
  let rx1 = 1310
  let ry0 = 20
  let ry1 = 420
  let RX(a) = rx0 + (a + 0.27) / 0.54 * (rx1 - rx0)
  let RY(v) = ry1 - (v + 0.8) / 2.4 * (ry1 - ry0)
  draw.rect(P(rx0, ry0), P(rx1, ry1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  // 横轴 angle：−0.2..0.2（步长 0.1），上下两侧
  for (a, lab) in ((-0.2, [−0.2]), (-0.1, [−0.1]), (0.0, [0.0]), (0.1, [0.1]), (0.2, [0.2])) {
    draw.line(P(RX(a), ry1), P(RX(a), ry1 - 8), stroke: 0.6pt)
    draw.line(P(RX(a), ry0), P(RX(a), ry0 + 8), stroke: 0.6pt)
    draw.content(P(RX(a), ry1 + 18), anchor: "center", text(9pt)[#lab])
  }
  // 纵轴 BZ (T)：−0.5..1.5（步长 0.5），左右两侧
  for (v, lab) in ((1.5, [1.5]), (1.0, [1.0]), (0.5, [0.5]), (0.0, [0.0]), (-0.5, [−0.5])) {
    draw.line(P(rx0, RY(v)), P(rx0 + 8, RY(v)), stroke: 0.6pt)
    draw.line(P(rx1, RY(v)), P(rx1 - 8, RY(v)), stroke: 0.6pt)
    draw.content(P(rx0 - 8, RY(v)), anchor: "east", text(9pt)[#lab])
  }
  let ryz = RY(0)
  draw.line(P(rx0, ryz), P(rx1, ryz), stroke: (paint: black, thickness: 0.7pt))
  draw.line(P(RX(0), ry0), P(RX(0), ry1), stroke: (paint: black, thickness: 0.7pt, dash: "dashed"))
  draw.content(P(rx0 + 96, RY(1.18)), anchor: "center", text(11pt, weight: "bold")[Bz\
    (T)])
  draw.content(P(rx0 + 300, ry1 + 48), anchor: "center", text(13pt, weight: "bold")[角度 (rad)])
  // 5 条深蓝曲线：峰高 0.45..1.5 T，平台 |θ|<0.085，负谷位于 ±0.12..0.19
  let blue = rgb("#2446a8")
  let levels = ((0.45, 10, [10 MeV]), (0.64, 22, [22 MeV]), (0.86, 43, [43 MeV]), (1.21, 85, [85 MeV]), (1.48, 125, [125 MeV]))
  for (amp, j, lab) in levels {
    let pts = ()
    for k in range(0, 401) {
      let a = -0.26 + k / 400 * 0.52
      let aa = calc.abs(a)
      let v = 0
      if aa < 0.085 { v = amp * (1 - 0.06 * calc.pow(aa / 0.085, 6)) }
      else if aa < 0.115 {
        let t = (aa - 0.085) / 0.030
        v = amp * (1 - 0.5 * t) - 0.55 * amp * calc.pow(calc.sin(t * calc.pi / 2), 2)
      } else if aa < 0.20 {
        let t = (aa - 0.115) / 0.085
        v = -0.55 * amp + 0.55 * amp * calc.pow(t, 2.2) * (1 - 0.15 * amp * 0.3) - 0.02
      } else { v = -0.02 * (0.26 - aa) / 0.06 }
      pts.push(P(RX(a), RY(v)))
    }
    draw.line(..pts, stroke: (paint: blue, thickness: 1.3pt))
    // 能量标签放在峰顶上方附近（按能量从小到大从下到上）
    let ty = if amp < 0.5 { 0.62 } else if amp < 0.7 { 0.80 } else if amp < 0.9 { 1.03 } else if amp < 1.3 { 1.34 } else { 1.52 }
    let txt = if j == 10 { "10 MeV" } else if j == 22 { "22 MeV" } else if j == 43 { "43 MeV" } else if j == 85 { "85 MeV" } else { "125 MeV" }
    draw.content(P(RX(0.0), RY(ty)), anchor: "center", text(11pt, weight: "bold")[#txt])
  }
})
