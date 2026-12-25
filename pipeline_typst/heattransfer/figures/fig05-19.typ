// 图 5.19 边界温度谐波变化时半无限域内的温度波
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 7.36cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")
#let pw = 1831
#let ph = 842
#let u = 16.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 9.5pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.2pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 坐标系：ξ ∈ [0,3.7]，Θ ∈ [-1,1]
  let x0 = 175.0
  let x1 = 1355.0
  let y0 = 420.0
  let ytop = 48.0
  let ybot = 790.0
  let X(v) = x0 + (x1 - x0) * v / 3.7
  let Y(t) = y0 - (y0 - ytop) * t
  // 坐标轴
  draw.line(P(x0, ybot), P(x0, ytop), stroke: 1.3pt)
  arrow((x0, y0), (x1 + 40, y0), stroke: 1.3pt)
  // y 轴刻度与数值
  for v in (1.0, 0.5, 0.0, -0.5, -1.0) {
    let y = Y(v)
    draw.line(P(x0 - 18, y), P(x0 + 18, y), stroke: 1.0pt)
  }
  L(140, Y(1.0), [1.0], size: 11pt)
  L(140, Y(0.5), [0.5], size: 11pt)
  L(140, Y(-0.5), [−0.5], size: 11pt)
  L(140, Y(-1.0), [−1.0], size: 11pt)
  L(130, Y(0), [0], size: 11pt)
  L(260, Y(0) + 22, [0], size: 10pt)
  // x 轴刻度：0.5 ~ 3.5
  for k in range(1, 8) {
    let v = k * 0.5
    let x = X(v)
    draw.line(P(x, y0), P(x, y0 - 16), stroke: 1.0pt)
    L(x, y0 + 32, str(v), size: 10pt)
  }
  // 轴标签
  L(52, 380, $Theta equiv (T - overline(T)) \/ (Delta T)$, size: 11pt, rot: -90deg)
  L(1460, 415, $xi equiv x sqrt(omega \/ 2 alpha)$, size: 11pt)
  // 解曲线：Θ = e^{-ξ} cos(Ω - ξ)
  let Omegas = ((0.0, "0"), (calc.pi / 4, "π/4"), (calc.pi / 2, "π/2"), (3 * calc.pi / 2, "3π/2"), (calc.pi, "π"))
  for om in Omegas {
    let pts = ()
    for i in range(0, 161) {
      let xi = 3.7 * i / 160.0
      let theta = calc.exp(-xi) * calc.cos(om.at(0) - xi)
      pts = pts + (P(X(xi), Y(theta)),)
    }
    draw.line(..pts, stroke: 1.6pt)
  }
  // 包络线 ±e^{-ξ}（虚线）
  for sgn in (1.0, -1.0) {
    let pts = ()
    for i in range(0, 121) {
      let xi = 3.7 * i / 120.0
      let theta = sgn * calc.exp(-xi)
      pts = pts + (P(X(xi), Y(theta)),)
    }
    draw.line(..pts, stroke: 1.7pt, dash: (10pt, 7pt))
  }
  // 标注及引线
  L(620, 80, $Omega equiv omega t = pi \/ 4$, size: 10pt)
  draw.line(P(545, 72), P(500, 72), P(370, 150), stroke: 1.0pt)
  L(720, 190, [解包络 $Theta = e^(-xi)$], size: 10pt)
  draw.line(P(655, 180), P(600, 180), P(430, 190), stroke: 1.0pt)
  L(600, 255, $Omega = 0$, size: 10pt)
  draw.line(P(560, 240), P(500, 240), P(410, 220), stroke: 1.0pt)
  L(1120, 310, $Omega = pi \/ 2$, size: 10pt)
  draw.line(P(1075, 300), P(1020, 300), P(970, 295), stroke: 1.0pt)
  L(340, 300, $Omega = pi \/ 2$, size: 10pt)
  draw.line(P(380, 286), P(340, 286), stroke: 1.0pt)
  L(330, 605, $Omega = (3 pi) \/ 2$, size: 10pt)
  draw.line(P(395, 590), P(350, 590), P(360, 580), stroke: 1.0pt)
  L(780, 730, $Omega = pi$, size: 10pt)
  draw.line(P(740, 712), P(690, 712), P(590, 630), stroke: 1.0pt)
  L(1050, 780, [解包络 $Theta = -e^(-xi)$], size: 10pt)
  draw.line(P(905, 770), P(860, 770), P(540, 660), stroke: 1.0pt)
})
