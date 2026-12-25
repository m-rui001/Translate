// 图 10.14  μ 子束快速固定桶加速（10 → 20 GeV）：KinEnr (GeV) vs rf phase (rad)
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12.5cm, height: 8.74cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9.2pt)
#let W = 887
#let H = 620
#let u = 12.5 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 48
  let x1 = 866
  let y0 = 36
  let y1 = 596
  let X(ph) = x0 + (ph - 0.5) / 5.8 * (x1 - x0)
  let Y(e) = y1 - (e - 9) / 12.8 * (y1 - y0)
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 1.1pt), fill: none)
  draw.content(P(450, 10), anchor: "north", text(12pt)[动能 (GeV) 随 高频相位 (rad) 变化])
  // x 轴 1..6（步长 1，次刻度 0.2）
  for k in range(0, 29) {
    let ph = 0.5 + k * 0.2
    if ph <= 6.35 {
      let len = if calc.rem(k, 5) == 0 { 10 } else { 5 }
      draw.line(P(X(ph), y1), P(X(ph), y1 + len), stroke: (paint: black, thickness: 0.85pt))
      draw.line(P(X(ph), y0), P(X(ph), y0 - len), stroke: (paint: black, thickness: 0.85pt))
      if calc.rem(k, 5) == 0 and k > 0 { draw.content(P(X(ph), y1 + 22), anchor: "north", text(12pt)[#((k / 5) + 1)]) }
    }
  }
  // y 轴 10..20（步长 2）
  for k in range(1, 6) {
    let e = 10 + k * 2
    draw.line(P(x0, Y(e)), P(x0 - 9, Y(e)), stroke: (paint: black, thickness: 0.9pt))
    draw.line(P(x1, Y(e)), P(x1 + 9, Y(e)), stroke: (paint: black, thickness: 0.9pt))
    draw.content(P(x0 - 14, Y(e)), anchor: "east", text(12pt)[#e])
  }
  // 固定桶：外虚线分界线（左右尖点在 (0.5,14.8) 与 (6.28,14.8)，上下顶 21.9 / 9.1）
  let sep = ()
  for k in range(0, 201) {
    let t = k / 200 * 2 * calc.pi
    let ph = 3.39 - 2.89 * calc.cos(t)
    let e = 14.8 + 7.1 * calc.sin(t) * calc.pow(calc.abs(calc.sin(t / 2)), 0.55) * 1.0
    // 两端尖点处收敛：用 sin(t/2) 调制
    let e2 = 14.8 + 7.0 * calc.sin(t) * calc.pow(calc.abs(calc.sin(t / 2)), 0.6)
    sep.push(P(X(ph), Y(e2)))
  }
  draw.line(..sep, close: true, stroke: (paint: black, thickness: 1pt, dash: "dashed"))
  // 内实线椭圆（稳定区边界，略小）
  let ell = ()
  for k in range(0, 201) {
    let t = k / 200 * 2 * calc.pi
    let ph = 3.39 - 2.45 * calc.cos(t)
    let e = 14.8 + 4.6 * calc.sin(t) * (1 - 0.12 * calc.cos(t))
    ell.push(P(X(ph), Y(e)))
  }
  draw.line(..ell, close: true, stroke: (paint: black, thickness: 1.1pt))
  // 红色束团块（沿左半椭圆分布）
  let red = rgb("#e03c3c")
  for (ph, e, w, h) in ((1.18, 15.4, 16, 34), (1.15, 14.1, 16, 34), (1.32, 16.6, 16, 38), (1.55, 18.2, 26, 22),
      (1.95, 19.5, 34, 22), (2.45, 20.4, 38, 24), (3.0, 20.75, 34, 16), (3.35, 9.85, 34, 14),
      (2.6, 10.4, 38, 20), (2.05, 11.3, 30, 20), (1.7, 12.6, 24, 28), (1.45, 13.4, 18, 26)) {
    draw.line(P(X(ph) - w * u, Y(e) - h * u), P(X(ph) + w * u, Y(e) + h * u), stroke: (paint: red, thickness: 3.6pt, cap: "round"))
  }
  // 文字标注
  draw.content(P(665, 62), anchor: "north", text(12pt)[稳定桶])
  draw.content(P(720, 106), anchor: "north", text(12pt)[V=15 MV/单元])
})
