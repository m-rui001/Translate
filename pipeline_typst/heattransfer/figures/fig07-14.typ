// 图 7.14 Churchill–Bernstein 关联式与多国多位研究者数据的比较
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15.02cm, height: 10.97cm, margin: (left: 0.01cm, top: -0.02cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let pw = 1931
#let ph = 1281
#let u = 15.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 9pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.5pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 双对数图：Re_D ∈ [1e2, 1e7]，y ∈ [4, 1e4]
  let x0 = 300.0
  let x1 = 1870.0
  let yt = 45.0
  let yb = 1135.0
  let X(r) = x0 + (x1 - x0) * (calc.log(r, base: 10) - 2.0) / 5.0
  let Y(v) = yb - (yb - yt) * (calc.log(v, base: 10) - calc.log(4, base: 10)) / (4.0 - calc.log(4, base: 10))
  draw.rect(P(x0, yt), P(x1, yb), stroke: 3.0pt)
  // x 刻度
  for pp in range(2, 8) {
    let xx = X(calc.pow(10, pp))
    draw.line(P(xx, yb), P(xx, yb - 28), stroke: 2.0pt)
    draw.line(P(xx, yt), P(xx, yt + 28), stroke: 2.0pt)
    L(xx, yb + 45, $10^#pp$, size: 17pt)
    for m in range(2, 10) {
      let xm = X(m * calc.pow(10, pp - 1))
      if xm > x0 + 5 and xm < x1 - 5 {
        draw.line(P(xm, yb), P(xm, yb - 18), stroke: 1.4pt)
        draw.line(P(xm, yt), P(xm, yt + 18), stroke: 1.4pt)
      }
    }
  }
  L((x0 + x1) / 2, yb + 110, [$"Re"_D = u_infinity D \/ nu$], size: 17pt)
  // y 刻度 10, 100, 1000, 10000 与 4
  for pp in (1, 2, 3, 4) {
    let yy = Y(calc.pow(10, pp))
    draw.line(P(x0, yy), P(x0 + 30, yy), stroke: 2.0pt)
    draw.line(P(x1, yy), P(x1 - 30, yy), stroke: 2.0pt)
    L(x0 - 52, yy + 4, $10^#pp$, size: 17pt)
  }
  L(x0 - 40, Y(4), [4], size: 17pt)
  let y4 = Y(4)
  draw.line(P(x0, y4), P(x0 + 30, y4), stroke: 2.0pt)
  for pp in (0, 1, 2, 3) {
    for m in range(2, 10) {
      let yy = Y(m * calc.pow(10, pp))
      if yy > yt + 5 and yy < yb - 5 {
        draw.line(P(x0, yy), P(x0 + 18, yy), stroke: 1.4pt)
        draw.line(P(x1, yy), P(x1 - 18, yy), stroke: 1.4pt)
      }
    }
  }
  // y 轴标题（含复杂分组式）
  L(80, (yt + yb) / 2, [$ (overline("Nu")_D - 0.3) [1 + (0.4 \/ "Pr")^(2 \/ 3)]^(1 \/ 4) "Pr"^(-1 \/ 3) $], size: 18pt, rot: -90deg)
  // 三条曲线
  // eqn (7.65)：Churchill–Bernstein 全范围
  let eq765 = ()
  let eq766 = ()
  let eq768 = ()
  for i in range(0, 121) {
    let lr = 2.0 + 5.0 * i / 120.0
    let r = calc.pow(10, lr)
    // 近似 Churchill-Bernstein
    let nu = 0.3 + (0.62 * calc.sqrt(r) * calc.pow(0.71, 1.0 / 3.0)) / calc.pow(1 + calc.pow(0.4 / 0.71, 2.0 / 3.0), 0.25) / calc.pow(1 + calc.pow(r / 282000.0, 5.0 / 8.0), 0.8)
    let yv = (nu - 0.3) * calc.pow(1 + calc.pow(0.4 / 0.71, 2.0 / 3.0), 0.25) * calc.pow(0.71, 1.0 / 3.0)
    eq765.push((X(r), Y(yv)))
    // eqn (7.66) 高 Re 渐近线
    let yv2 = 0.62 * calc.sqrt(r) * 0.96
    if lr > 4.2 { eq766.push((X(r), Y(yv2))) }
    // eqn (7.68) 转捩段（在 1e3..1e5 之间略高）
    let yv3 = 0.62 * calc.sqrt(r) * 0.96 * (1 + 0.35 * calc.exp(-calc.pow((lr - 4.4) / 0.7, 2)))
    eq768.push((X(r), Y(yv3)))
  }
  let toP(pts) = pts.map(p => P(p.at(0), p.at(1)))
  draw.line(..toP(eq765), stroke: 2.8pt + rgb("#111"))
  draw.line(..toP(eq766), stroke: 2.4pt + rgb("#111"), dash: (16pt, 9pt))
  draw.line(..toP(eq768), stroke: 2.6pt + rgb("#111"), dash: (5pt, 6pt))
  // 沿曲线数据点（空心圆，数量多）
  for k in range(0, 320) {
    let seed = calc.sin(k * 12.9898 + 0.7) * 43758.5453
    let r1 = seed - calc.floor(seed)
    let seed2 = calc.sin(k * 4.1414 + 2.3) * 12345.678
    let r2 = seed2 - calc.floor(seed2)
    let lr = 2.05 + 4.85 * r1
    let r = calc.pow(10, lr)
    // y 围绕 0.62 sqrt(Re) 上下散布
    let base = 0.62 * calc.sqrt(r) * 0.96
    let fac = 0.85 + 0.34 * r2
    let yv = base * fac
    if yv > 4.5 and yv < 9000 {
      draw.circle(P(X(r), Y(yv)), radius: 7 * u, fill: white, stroke: 1.8pt)
    }
  }
  // 公式引线标注
  L(700, 485, [$"eqn. (7.65)"$], size: 17pt, anchor: "start")
  draw.line(P(780, 480), P(830, 480), P(920, 720), stroke: 2.0pt)
  arrow((920, 720), (945, 765), stroke: 2.0pt)
  L(520, 620, [$"eqn. (7.68)"$], size: 17pt, anchor: "start")
  draw.line(P(700, 615), P(750, 615), P(830, 700), stroke: 2.0pt)
  arrow((830, 700), (860, 720), stroke: 2.0pt)
  L(1430, 690, [$"eqn. (7.66)"$], size: 17pt, anchor: "start")
  draw.line(P(1410, 682), P(1350, 682), P(1230, 660), stroke: 2.0pt)
  arrow((1230, 660), (1175, 685), stroke: 2.0pt)
})
