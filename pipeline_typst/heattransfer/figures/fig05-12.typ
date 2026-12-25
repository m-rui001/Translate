// 图 5.12 交流电加热圆柱表面的温度偏差（Bi 与 ψ 参数，竖向旋转排版）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 11.02cm, height: 26.72cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#let pw = 1058
#let ph = 2346
#let Wl = 2346.0
#let Hl = 1058.0
#let u = 11.0 / Hl
#let P(x, y) = (y * u, (x - Wl) * u)
#let L(x, y, s, size: 8pt, anchor: "center") = {
  let body = rotate(-90deg, reflow: true, text(size: size)[#s])
  draw.content(P(x, y), body, anchor: anchor)
}
#context canvas({
  draw.rect((0pt, 0pt), (pw * 11.0 / Hl * 1cm, -ph * 11.0 / Hl * 1cm), fill: white, stroke: none)
  let x0 = 330.0
  let x1 = 1950.0
  let y1 = 100.0
  let y0 = 660.0
  let X(lb) = x0 + (x1 - x0) * (lb + 5.0) / 8.0
  let Y(t) = y0 - (y0 - y1) * t
  draw.rect(P(x0, y1), P(x1, y0), stroke: 2.6pt)
  for p in range(-5, 4) {
    let xx = X(p)
    draw.line(P(xx, y0), P(xx, y0 + 26), stroke: 1.6pt)
    draw.line(P(xx, y1), P(xx, y1 - 22), stroke: 1.6pt)
    L(xx, y0 + 58, $10^#p$, size: 13pt)
    for m in range(2, 10) {
      let xm = X(p + calc.log(m, base: 10))
      if xm < x1 - 2 { draw.line(P(xm, y0), P(xm, y0 + 12), stroke: 1.2pt) }
    }
  }
  for k in range(0, 11) {
    let yy = Y(k * 0.1)
    draw.line(P(x0, yy), P(x0 - 24, yy), stroke: 1.6pt)
    draw.line(P(x1, yy), P(x1 + 24, yy), stroke: 1.6pt)
    if calc.even(k) {
      L(x0 - 55, yy, if k == 0 { [0] } else { str(calc.round(k / 10.0, digits: 1)) }, size: 13pt)
    }
  }
  L(x0 - 150, (y0 + y1) / 2, [$ "温度偏差" (T_"max" - T_"avg")\/(T_"avg" - T_infinity) $], size: 15pt)
  L((x0 + x1) / 2, y0 + 140, [$ "毕渥数, Bi" (overline(h) delta \/ k) $], size: 15pt)
  let psis = (1e-5, 5e-5, 1e-4, 5e-4, 1e-3, 5e-3, 1e-2, 5e-2, 0.1, 0.5, 1.0, 5.0, 10.0, 50.0, 100.0, 500.0)
  for psi in psis {
    let th_high = 1.0 / calc.sqrt(1.0 + 0.007 * psi)
    let pts = ()
    for i in range(0, 161) {
      let lb = -5.0 + 8.0 * i / 160.0
      let bi = calc.pow(10, lb)
      let th = th_high * calc.pow(bi / (bi + psi * 0.45), 0.85)
      pts.push(P(X(lb), Y(th)))
    }
    draw.line(..pts, stroke: 2.2pt)
  }
  let labels = ((1e-5, "ψ = 10⁻⁵", -4.7, 0.75), (5e-5, "ψ = 5 × 10⁻⁵", -4.0, 0.80),
    (1e-4, "ψ = 10⁻⁴", -3.5, 0.82), (5e-4, "ψ = 5 × 10⁻⁴", -3.0, 0.85), (1e-3, "ψ = 10⁻³", -2.5, 0.87),
    (5e-3, "ψ = 5 × 10⁻³", -2.0, 0.89), (1e-2, "ψ = 10⁻²", -1.5, 0.91), (5e-2, "ψ = 5 × 10⁻²", -1.0, 0.92),
    (0.1, "ψ = 10⁻¹", -0.6, 0.93), (0.5, "ψ = 5 × 10⁻¹", -0.1, 0.94), (1.0, "ψ = 1", 0.4, 0.94),
    (5.0, "ψ = 5", 0.9, 0.93), (10.0, "ψ = 10", 1.45, 0.92), (50.0, "ψ = 50", 2.1, 0.87),
    (100.0, "ψ = 100", 2.6, 0.76), (500.0, "ψ = 500", 3.1, 0.45))
  for lb in labels {
    let psi = lb.at(0)
    let th_high = 1.0 / calc.sqrt(1.0 + 0.007 * psi)
    let lbx = lb.at(2)
    let bi = calc.pow(10, lbx)
    let th = th_high * calc.pow(bi / (bi + psi * 0.45), 0.85)
    L(X(lbx), Y(th + lb.at(3) * 0.06 + 0.02), lb.at(1), size: 12pt)
  }
  draw.rect(P(X(-2.9), Y(0.78)), P(X(-1.2), Y(0.56)), fill: white, stroke: 2.0pt)
  L((X(-2.9) + X(-1.2)) / 2, Y(0.67), $psi = omega delta^2 \/ alpha$, size: 14pt)
  // 右侧插图：圆柱（直径 2δ 或半径 δ）受交流电加热
  let cy = 330.0
  draw.line(P(2030, cy), P(2250, cy), stroke: 2.0pt, dash: (18pt, 10pt))
  // 圆柱
  draw.line(P(2065, cy - 90), P(2225, cy - 90), stroke: 3.4pt)
  draw.line(P(2065, cy + 90), P(2225, cy + 90), stroke: 3.4pt)
  draw.line(P(2065, cy - 90), P(2065, cy + 90), stroke: 1.4pt)
  draw.line(P(2225, cy - 90), P(2225, cy + 90), stroke: 1.4pt)
  // 端面小椭圆（左端斜线剖面）
  let ell = ()
  for i in range(0, 21) {
    let a = 2 * calc.pi * i / 20.0
    ell.push(P(2065 + 26 * calc.cos(a), cy + 90 * calc.sin(a)))
  }
  draw.line(..ell, stroke: 2.4pt)
  // δ 尺寸标注
  draw.line(P(2065, cy + 90), P(2065, cy + 175), stroke: 1.6pt)
  draw.line(P(2225, cy + 90), P(2225, cy + 175), stroke: 1.6pt)
  draw.line(P(2065, cy + 160), P(2225, cy + 160), stroke: 1.6pt)
  L((2065 + 2225) / 2, cy + 195, $delta$, size: 13pt)
  L(2000, cy - 110, $overline(h)$, size: 13pt)
  draw.line(P(2040, cy - 110), P(2120, cy - 130), stroke: 1.8pt)
  draw.circle(P(2132, cy - 132), radius: 5 * u, fill: black, stroke: none)
  draw.line(P(2130, cy + 60), P(2170, cy + 25), P(2140, cy + 10), stroke: 1.8pt)
  L(2150, cy + 75, $dot(q)$, size: 13pt)
})
