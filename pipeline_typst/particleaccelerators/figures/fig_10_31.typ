// 图 10.32 左：不同能量下偶极子中螺线轨迹在 X_Lab–Y_Lab 平面的投影；右：沿方位角经历的中心场分布
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 5.03cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt)
#let W = 1358
#let H = 455
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
// 能量色带（黑→紫→红→橙→黄）
#let ecol(t) = {
  if t < 0.25 { rgb("#1a1a1a") }
  else if t < 0.5 { rgb("#6a2c91") }
  else if t < 0.72 { rgb("#b0304a") }
  else if t < 0.9 { rgb("#e06a20") }
  else { rgb("#f0d020") }
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ================= 左：X_Lab vs Y_Lab =================
  let lx0 = 56
  let lx1 = 560
  let ly0 = 24
  let ly1 = 408
  let LX(v) = lx0 + v / 3.5 * (lx1 - lx0)
  let LY(v) = ly1 - (v + 1.7) / 3.4 * (ly1 - ly0)
  draw.rect(P(lx0, ly0), P(lx1, ly1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  draw.line(P(lx0, LY(0)), P(lx1, LY(0)), stroke: (paint: black, thickness: 1.2pt))
  for k in range(0, 8) {
    let v = k * 0.5
    draw.line(P(LX(v), ly1), P(LX(v), ly1 - 6), stroke: 0.6pt)
    draw.line(P(LX(v), ly0), P(LX(v), ly0 + 6), stroke: 0.6pt)
    if calc.rem(k, 2) == 0 { draw.content(P(LX(v), ly1 + 14), anchor: "north", text(7.5pt)[#(if k == 0 { "0" } else { str(v) })]) }
  }
  for (v, lab) in ((-1.5, [−1.5]), (-1.0, [−1.0]), (-0.5, [−0.5]), (0.0, [0.0]), (0.5, [0.5]), (1.0, [1.0]), (1.5, [1.5])) {
    draw.line(P(lx0, LY(v)), P(lx0 + 6, LY(v)), stroke: 0.6pt)
    draw.line(P(lx1, LY(v)), P(lx1 - 6, LY(v)), stroke: 0.6pt)
    draw.content(P(lx0 - 6, LY(v)), anchor: "east", text(7.5pt)[#lab])
  }
  draw.content(P((lx0 + lx1) / 2, ly1 + 34), anchor: "north", text(9pt)[X_Lab [m]])
  draw.content(P(16, (ly0 + ly1) / 2), anchor: "center", text(9pt, rotate(-90deg)[Y_Lab [m]]))
  // 10 条等场曲线，自黑到黄向右平移；X ≈ 2.55..3.30，Y 从 −1.4 到 1.4，带轻微弯曲
  for k in range(10) {
    let t = k / 9
    let xb = 2.55 + 0.075 * k
    let col = ecol(t)
    let pts = ()
    for i in range(0, 41) {
      let yv = -1.45 + i / 40 * 2.9
      let xv = xb + 0.10 * (yv / 1.45) * (1 - 0.55 * t) + 0.055 * calc.exp(-calc.pow(yv / 0.55, 2)) * (1 - t)
      pts.push(P(LX(xv), LY(yv)))
    }
    draw.line(..pts, stroke: (paint: col, thickness: 1.3pt))
    // 沿曲线的采样小标记
    for i in range(0, 41).filter(q => calc.rem(q - (0), 4) == 0) { draw.circle(pts.at(i), radius: 1.2 * u, fill: col, stroke: none) }
  }
  // 短粗黑刻线（左面板中部 y=0 处的 I 标记线）
  draw.line(P(LX(2.5), LY(0) - 6), P(LX(2.5), LY(0) + 6), stroke: (paint: black, thickness: 1.2pt))
  // ================= 右：Field [T] vs Angle [deg] =================
  let rx0 = 786
  let rx1 = 1346
  let ry0 = 24
  let ry1 = 408
  let RX(v) = rx0 + (v + 25) / 50 * (rx1 - rx0)
  let RY(v) = ry1 - (v + 0.2) / 2.0 * (ry1 - ry0)
  draw.rect(P(rx0, ry0), P(rx1, ry1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  for k in range(-2, 10) {
    let v = k * 0.2
    draw.line(P(rx0, RY(v)), P(rx0 + 6, RY(v)), stroke: 0.6pt)
    draw.line(P(rx1, RY(v)), P(rx1 - 6, RY(v)), stroke: 0.6pt)
    draw.content(P(rx0 - 6, RY(v)), anchor: "east", text(7.5pt)[#(if k == 0 { "0" } else if v < 0 { "−" + str(calc.round(-v, digits: 1)) } else { str(calc.round(v, digits: 1)) })])
  }
  for k in range(-20, 21).filter(q => calc.rem(q - (-20), 5) == 0) {
    draw.line(P(RX(k), ry1), P(RX(k), ry1 - 6), stroke: 0.6pt)
    draw.line(P(RX(k), ry0), P(RX(k), ry0 + 6), stroke: 0.6pt)
    draw.content(P(RX(k), ry1 + 14), anchor: "north", text(7.5pt)[#(if k < 0 { "−" + str(-k) } else { str(k) })])
  }
  draw.content(P((rx0 + rx1) / 2, ry1 + 34), anchor: "north", text(9pt)[角度 [deg]])
  draw.content(P(760, (ry0 + ry1) / 2), anchor: "center", text(9pt, rotate(-90deg)[磁场 [T]]))
  // 10 条钟形场曲线：峰高 0.60..1.75，平台右移
  for k in range(10) {
    let t = k / 9
    let pk = 0.60 + 1.15 * calc.pow(t, 1.25)
    let sh = -12.5 + 21 * t
    let w1 = 4.2 + 1.0 * t
    let w2 = 3.4 + 0.6 * t
    let points = ()
    for i in range(0, 121) {
      let ang = -22 + i / 120 * 46
      let d = ang - sh
      let v = pk * (if d < 0 { calc.exp(-calc.pow(calc.abs(d) / w1, 2.4)) } else { calc.exp(-calc.pow(d / w2, 2.2)) })
      points.push(P(RX(ang), RY(v)))
    }
    let col = ecol(t)
    // 折线 + 细小采样点
    draw.line(..points, stroke: (paint: col, thickness: 1.1pt))
    for i in range(0, 121).filter(q => calc.rem(q - (0), 3) == 0) { draw.circle(points.at(i), radius: 0.9 * u, fill: col, stroke: none) }
  }
})
