// 图 8.10 Dhir 对铜球表面水蒸气凝结的数据关联（Nu_D 随 Π4 变化）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15.02cm, height: 9.00cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let pw = 1815
#let ph = 1086
#let u = 15.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 9pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 坐标系：x = Π4×10^-10 ∈ [0,25]，y = Nu_D ∈ [0,600]
  let x0 = 195.0
  let x1 = 1605.0
  let yt = 55.0
  let yb = 940.0
  let X(v) = x0 + (x1 - x0) * v / 25.0
  let Y(n) = yb - (yb - yt) * n / 600.0
  draw.rect(P(x0, yt), P(x1, yb), stroke: 3.6pt)
  // x 刻度 0,5,10,15,20,25（每 1 小刻度）
  for k in range(0, 26) {
    let xx = X(k)
    let h = if calc.rem(k, 5) == 0 { 32.0 } else { 16.0 }
    draw.line(P(xx, yb), P(xx, yb - h), stroke: 2.0pt)
    draw.line(P(xx, yt), P(xx, yt + h), stroke: 2.0pt)
    if calc.rem(k, 5) == 0 {
      L(xx, yb + 45, str(k), size: 12pt)
    }
  }
  L((x0 + x1) / 2, yb + 105, [$Pi_4 times 10^(-10)$], size: 13pt)
  // y 刻度 0,100..600（每 20 小刻度）
  for k in range(0, 31) {
    let v = k * 20
    let yy = Y(v)
    let h = if calc.rem(k, 5) == 0 { 32.0 } else { 16.0 }
    draw.line(P(x0, yy), P(x0 + h, yy), stroke: 2.0pt)
    draw.line(P(x1, yy), P(x1 - h, yy), stroke: 2.0pt)
    if calc.rem(k, 5) == 0 {
      L(x0 - 48, yy + 4, str(v), size: 12pt)
    }
  }
  L(52, (yt + yb) / 2, [$"努塞尔数, Nu"_D = overline(h) D \/ k$], size: 13pt, rot: -90deg)
  // 曲线 Nu = 0.828 (x*1e10)^(1/4)
  let pts = ()
  for i in range(0, 121) {
    let xv = 25.0 * i / 120.0
    let nu = 0.828 * calc.pow(calc.max(1e-6, xv * 1e10), 0.25)
    pts.push((X(xv), Y(calc.min(600, nu))))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 3.0pt + rgb("#4a1a8a"))
  // 数据点：空心圆（黑色粗边白心），沿曲线散布
  let dpts = ((2.1, 360), (2.2, 320), (2.3, 290), (2.4, 310), (2.6, 345), (2.8, 300), (3.0, 360), (3.3, 320), (3.5, 310), (3.6, 365), (3.8, 330), (4.0, 370), (4.2, 320), (4.6, 350), (5.2, 335), (6.0, 412), (6.2, 392), (6.3, 390), (6.8, 408), (7.0, 422), (7.3, 358), (7.5, 390), (7.6, 410), (8.0, 410), (8.5, 395), (9.5, 465), (10.9, 480), (13.5, 475), (13.8, 478), (14.4, 502), (14.6, 478), (20.0, 550), (20.0, 490), (23.8, 492))
  for d in dpts {
    draw.circle(P(X(d.at(0)), Y(d.at(1))), radius: 14 * u, fill: white, stroke: 4.2pt + rgb("#111"))
  }
  // 数据说明（圆点标记 + 文字）
  draw.circle(P(215, 700), radius: 13 * u, fill: white, stroke: 4.2pt + rgb("#111"))
  L(250, 693, [Dhir 的凝结数据：], size: 11.5pt, anchor: "start")
  L(250, 738, [直径 25.4 mm 铜球在], size: 11.5pt, anchor: "start")
  L(250, 783, [水蒸气中，$0.025 < "Ja" < 0.11$], size: 11.5pt, anchor: "start")
  // 公式行
  draw.line(P(640, 665), P(730, 665), stroke: 3.0pt + rgb("#4a1a8a"))
  L(470, 655, [$overline("Nu")_D = 0.828 [ (g_e (rho_f - rho_g) h'_("fg") D^3) \/ (nu k (T_"sat" - T_w)) ]^(1 \/ 4)$], size: 11.5pt, anchor: "start")
  L(1000, 725, [$= 0.828 Pi_4^(1 \/ 4)$], size: 11.5pt, anchor: "start")
})
