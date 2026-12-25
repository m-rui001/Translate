// 图 5.11 交流电加热平板表面的温度偏差（Bi 与 ψ 参数，竖向旋转排版）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 11.02cm, height: 25.92cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#let pw = 1101
#let ph = 2346
#let Wl = 2346.0
#let Hl = 1101.0
#let u = 11.0 / Hl
// 逻辑图：x = log10(Bi) ∈ [-5, 3] 向右；y = Θ 在上方（y 向下）
#let P(x, y) = (y * u, (x - Wl) * u)
#let L(x, y, s, size: 8pt, anchor: "center") = {
  let body = rotate(-90deg, reflow: true, text(size: size)[#s])
  draw.content(P(x, y), body, anchor: anchor)
}
#context canvas({
  draw.rect((0pt, 0pt), (pw * 11.0 / Hl * 1cm, -ph * 11.0 / Hl * 1cm), fill: white, stroke: none)
  // 逻辑绘图区：Bi ∈ [1e-5, 1e3]（x），Θ ∈ [0,1]（y 向下 0 在底 740，1 在顶 95）
  let x0 = 330.0
  let x1 = 1950.0
  let y1 = 100.0
  let y0 = 700.0
  let X(lb) = x0 + (x1 - x0) * (lb + 5.0) / 8.0
  let Y(t) = y0 - (y0 - y1) * t
  draw.rect(P(x0, y1), P(x1, y0), stroke: 2.6pt)
  // x 轴刻度（Bi 每十倍程，内次刻度）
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
  // y 轴刻度 0..1（每 0.1，标 0、0.2...）
  for k in range(0, 11) {
    let yy = Y(k * 0.1)
    draw.line(P(x0, yy), P(x0 - 24, yy), stroke: 1.6pt)
    draw.line(P(x1, yy), P(x1 + 24, yy), stroke: 1.6pt)
    if calc.even(k) {
      L(x0 - 55, yy, if k == 0 { [0] } else { str(calc.round(k / 10.0, digits: 1)) }, size: 13pt)
    }
  }
  // 轴标题
  L(x0 - 150, (y0 + y1) / 2, [$ "温度偏差" (T_"max" - T_"avg")\/(T_"avg" - T_infinity) $], size: 15pt)
  L((x0 + x1) / 2, y0 + 140, [$ "毕渥数, Bi" (overline(h) delta \/ k) $], size: 15pt)
  // 曲线族：ψ = ωδ²/α
  let psis = (5e-6, 1e-5, 5e-5, 1e-4, 5e-4, 1e-3, 5e-3, 1e-2, 5e-2, 0.1, 0.5, 1.0, 5.0, 10.0, 50.0, 100.0, 500.0)
  for psi in psis {
    let th_high = 1.0 / calc.sqrt(1.0 + 0.006 * psi)
    let pts = ()
    for i in range(0, 161) {
      let lb = -5.0 + 8.0 * i / 160.0
      let bi = calc.pow(10, lb)
      let th = th_high * calc.pow(bi / (bi + psi * 0.6), 0.9)
      pts.push(P(X(lb), Y(th)))
    }
    draw.line(..pts, stroke: 2.2pt)
  }
  // 曲线标签（按原图位置标注在各曲线高 Bi 段）
  let labels = ((5e-6, "ψ = 5 × 10⁻⁶", -4.85, 0.52), (1e-5, "ψ = 10⁻⁵", -4.6, 0.72), (5e-5, "ψ = 5 × 10⁻⁵", -3.9, 0.80),
    (1e-4, "ψ = 10⁻⁴", -3.4, 0.82), (5e-4, "ψ = 5 × 10⁻⁴", -2.9, 0.85), (1e-3, "ψ = 10⁻³", -2.4, 0.87),
    (5e-3, "ψ = 5 × 10⁻³", -1.9, 0.89), (1e-2, "ψ = 10⁻²", -1.4, 0.91), (5e-2, "ψ = 5 × 10⁻²", -0.95, 0.92),
    (0.1, "ψ = 10⁻¹", -0.55, 0.93), (0.5, "ψ = 5 × 10⁻¹", -0.05, 0.94), (1.0, "ψ = 1", 0.35, 0.94),
    (5.0, "ψ = 5", 0.85, 0.93), (10.0, "ψ = 10", 1.45, 0.92), (50.0, "ψ = 50", 2.05, 0.87),
    (100.0, "ψ = 100", 2.55, 0.77), (500.0, "ψ = 500", 3.05, 0.47))
  for lb in labels {
    let psi = lb.at(0)
    let th_high = 1.0 / calc.sqrt(1.0 + 0.006 * psi)
    let lbx = lb.at(2)
    let bi = calc.pow(10, lbx)
    let th = th_high * calc.pow(bi / (bi + psi * 0.6), 0.9)
    L(X(lbx), Y(th + lb.at(3) * 0.06 + 0.02), lb.at(1), size: 12pt)
  }
  // ψ 定义框
  draw.rect(P(X(-2.9), Y(0.78)), P(X(-1.2), Y(0.56)), fill: white, stroke: 2.0pt)
  L((X(-2.9) + X(-1.2)) / 2, Y(0.67), $psi = omega delta^2 \/ alpha$, size: 14pt)
  // 右侧插图：平板受交流电加热
  let ix0 = 2030.0
  let ix1 = 2300.0
  draw.rect(P(ix0, 170), P(ix1, 520), fill: rgb("#e0e0e0"), stroke: 2.2pt)
  for k in range(0, 14) {
    draw.line(P(ix0 + 10 + k * 18, 520), P(ix0 + 90 + k * 18, 170), stroke: 1.4pt)
  }
  // 厚度 δ 尺寸
  draw.line(P(ix0, 520), P(ix0, 590), stroke: 1.8pt)
  draw.line(P(ix1, 520), P(ix1, 590), stroke: 1.8pt)
  draw.line(P(ix0, 575), P(ix1, 575), stroke: 1.8pt)
  draw.line(P(ix0, 565), P(ix0, 585), stroke: 1.8pt)
  draw.line(P(ix1, 565), P(ix1, 585), stroke: 1.8pt)
  L((ix0 + ix1) / 2, 610, $delta$, size: 14pt)
  // hbar、qdot 箭头
  L(1990, 345, $overline(h)$, size: 13pt)
  draw.line(P(2050, 345), P(2140, 320), stroke: 1.8pt)
  draw.circle(P(2155, 318), radius: 5 * u, fill: black, stroke: none)
  draw.line(P(2180, 225), P(2120, 190), P(2160, 170), stroke: 1.8pt)
  L(2190, 205, $dot(q)$, size: 13pt)
})
