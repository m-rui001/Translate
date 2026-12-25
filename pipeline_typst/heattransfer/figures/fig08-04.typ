// 图 8.4 空气层流自然对流边界层中的温度与速度剖面（Pr = 0.7）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 18.15cm, height: 10.18cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let pw = 1289
#let ph = 935
#let u = 14.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 9pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.6pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 坐标轴：η = y/δ ∈ [0,1.05]，纵轴 0..1
  let x0 = 275.0
  let x1 = 990.0
  let yt = 40.0
  let yb = 590.0
  let X(r) = x0 + (x1 - x0) * r / 1.05
  let Y(v) = yb - (yb - yt) * v
  // 左轴与底轴、顶边
  draw.line(P(x0, yb), P(x0, yt), stroke: 3.4pt)
  draw.line(P(x0, yb), P(x1 + 15, yb), stroke: 3.4pt)
  draw.line(P(x0, yt), P(x1, yt), stroke: 3.0pt)
  // x 刻度 0,0.25,0.5,0.75,1.0
  for k in range(0, 5) {
    let v = k * 0.25
    let xx = X(v)
    draw.line(P(xx, yb), P(xx, yb - 26), stroke: 2.0pt)
    L(xx, yb + 36, if k == 0 { [0] } else { str(v) }, size: 15pt)
  }
  // x 次刻度 0.05
  for k in range(1, 21) {
    let v = k * 0.05
    draw.line(P(X(v), yb), P(X(v), yb - 14), stroke: 1.5pt)
  }
  // y 刻度 0,0.25,0.5,0.75,1.0
  for k in range(0, 5) {
    let v = k * 0.25
    let yy = Y(v)
    draw.line(P(x0, yy), P(x0 + 26, yy), stroke: 2.0pt)
    L(x0 - 35, yy + 4, if k == 0 { [0] } else { str(v) }, size: 15pt)
  }
  L((x0 + x1) / 2, yb + 95, [无量纲边界层厚度 $y \/ delta(x)$], size: 15pt)
  // y 轴复合标题
  L(95, Y(0.55), $(T - T_infinity) \/ (T_w - T_infinity)$, size: 15pt)
  L(105, Y(0.30), [or], size: 13pt)
  L(105, Y(0.14), $u \/ u_c (x)$, size: 15pt)
  // 积分法结果（实线）与精确计算（虚线）
  // 温度剖面：(1-η)²，η∈[0,1]
  let pint = ()
  let pexact = ()
  for i in range(0, 101) {
    let e = 1.0 * i / 100.0
    let tint = calc.pow(1 - e, 2)
    pint.push((X(e), Y(tint)))
    // 精确解近似比积分法略低（用指数/修正）
    let tex = calc.pow(1 - e, 2) * (1 - 0.02 * calc.sin(calc.pi * e))
    pexact.push((X(e), Y(tex)))
  }
  let toP(pts) = pts.map(p => P(p.at(0), p.at(1)))
  draw.line(..toP(pint), stroke: 2.8pt)
  draw.line(..toP(pexact), stroke: 2.8pt, dash: (20pt, 12pt))
  // 速度剖面：u/uc = η(1-η)²（实线，积分法）；精确解（虚线略低宽）
  let uint = ()
  let uex = ()
  for i in range(0, 101) {
    let e = 1.05 * i / 100.0
    let vin = if e <= 1.0 { e * calc.pow(1 - e, 2) } else { 0.0 }
    uint.push((X(e), Y(vin)))
    // 精确解（近似 2.4η - 3.6η^2 + 1.2η^3 的 Blasius 速率型，峰值略低 ~0.13）
    let vex = if e <= 1.0 { (e * calc.pow(1 - e, 2)) * (1 - 0.18 * calc.sin(calc.pi * e)) } else { 0.0 }
    uex.push((X(e), Y(vex)))
  }
  draw.line(..toP(uint), stroke: 2.8pt)
  draw.line(..toP(uex), stroke: 2.8pt, dash: (20pt, 12pt))
  // 图例（顶部）
  draw.line(P(400, 80), P(510, 80), stroke: 2.8pt)
  L(530, 80, [积分法结果], size: 15pt, anchor: "start")
  draw.line(P(400, 135), P(510, 135), stroke: 2.8pt, dash: (20pt, 12pt))
  L(530, 135, [精确解], size: 15pt, anchor: "start")
  // 公式标注与引线：温度
  L(800, 250, $(T - T_infinity) \/ (T_w - T_infinity) = (1 - y / delta)^2$, size: 16pt, anchor: "start")
  draw.line(P(735, 250), P(690, 250), P(570, 300), stroke: 2.0pt)
  arrow((570, 300), (490, 380), stroke: 2.0pt)
  // 速度公式与引线
  L(1000, 520, $u \/ u_c = y / delta (1 - y / delta)^2$, size: 16pt, anchor: "start")
  draw.line(P(970, 505), P(920, 505), P(650, 515), stroke: 2.0pt)
  arrow((650, 515), (505, 525), stroke: 2.0pt)
})
