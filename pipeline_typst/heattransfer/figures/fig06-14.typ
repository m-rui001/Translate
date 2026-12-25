// 图 6.14 普朗特数对边界层厚度比 δt/δ 的影响（精确解、式 (6.54) 与 Pr^{-1/3}）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 6.54cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let pw = 2315
#let ph = 1010
#let u = 15.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 9pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 绘图区：Pr ∈ [10^-2.2, 10^3]，φ ∈ [0.1, 10]
  let x0 = 370.0
  let x1 = 2190.0
  let yt = 82.0
  let yb = 815.0
  // 对数映射
  let X(lp) = x0 + (x1 - x0) * (lp + 2.2) / 5.2
  let Y(v) = yb - (yb - yt) * (calc.log(v, base: 10) + 1) / 2.0
  // 外框
  draw.rect(P(x0, yt), P(x1, yb), stroke: 2.2pt)
  // 对数网格：横轴每十倍程，纵轴每十倍程
  for p in range(-2, 4) {
    let x = X(p)
    draw.line(P(x, yt), P(x, yb), stroke: 0.8pt + rgb(120, 130, 190))
    L(x, yb + 48, $10^#p$, size: 14pt)
    // 次网格
    for m in range(2, 10) {
      let xm = X(p + calc.log(m, base: 10))
      if xm < x1 { draw.line(P(xm, yt), P(xm, yb), stroke: 0.5pt + rgb(170, 178, 205)) }
    }
  }
  for p in range(-1, 2) {
    let y = Y(calc.pow(10, p))
    draw.line(P(x0, y), P(x1, y), stroke: 0.9pt + rgb(120, 130, 190))
    for m in range(2, 10) {
      let ym = Y(m * calc.pow(10, p))
      if ym >= yt { draw.line(P(x0, ym), P(x1, ym), stroke: 0.5pt + rgb(170, 178, 205)) }
    }
  }
  // 轴刻度数字
  L(X(-2), yb + 50, $10^(-2)$, size: 14pt)
  L(X(-1), yb + 50, $10^(-1)$, size: 14pt)
  L(X(0), yb + 50, $10^0$, size: 14pt)
  L(X(1), yb + 50, $10^1$, size: 14pt)
  L(X(2), yb + 50, $10^2$, size: 14pt)
  L(X(3), yb + 50, $10^3$, size: 14pt)
  L(x0 - 60, Y(10), [10], size: 14pt)
  L(x0 - 48, Y(1), [1], size: 14pt)
  L(x0 - 60, Y(0.1), [0.1], size: 14pt)
  // 轴标题
  L(115, (yt + yb) / 2, $phi = delta_t \/ delta$, size: 16pt, rot: -90deg)
  L((x0 + x1) / 2, yb + 140, [普朗特数 Pr], size: 15pt)
  // 精确解曲线（深蓝粗线）：近似 φ ≈ Pr^{-0.36}
  let blue = rgb("#16207a")
  let pe = ()
  for i in range(0, 201) {
    let lp = -2.2 + 5.2 * i / 200.0
    let v = calc.pow(10, -0.36 * lp) * 1.0
    pe = pe + (P(X(lp), Y(v)),)
  }
  draw.line(..pe, stroke: 2.4pt + blue)
  // Pr^{-1/3} 点线（品红）
  let pp = ()
  for i in range(0, 101) {
    let lp = -2.0 + 0.7 * i / 100.0
    let v = calc.pow(10, -lp / 3.0)
    pp = pp + (P(X(lp), Y(v)),)
  }
  draw.line(..pp, stroke: 2.0pt + rgb("#9a1d7a"), dash: (3pt, 3pt))
  // 式 (6.54) 虚线（Pr 0.1 附近短段）
  let pq = ()
  for i in range(0, 41) {
    let lp = -1.0 + 0.35 * i / 40.0
    let v = calc.pow(10, -0.38 * lp) * calc.pow(2.0, 0.38) * 1.22
    pq = pq + (P(X(lp), Y(v)),)
  }
  draw.line(..pq, stroke: 2.2pt + rgb("#8a1d6a"), dash: (10pt, 6pt))
  // 图例框
  draw.rect(P(1420, 100), P(1910, 360), fill: white, stroke: 1.8pt + rgb("#333"))
  // 图例项
  draw.line(P(1450, 165), P(1510, 165), stroke: 2.4pt + rgb("#8a1d6a"), dash: (10pt, 6pt))
  L(1530, 165, [式 (6.54)], size: 15pt, anchor: "start")
  draw.line(P(1450, 235), P(1510, 235), stroke: 2.2pt + rgb("#9a1d7a"), dash: (3pt, 3pt))
  L(1530, 235, $"Pr"^(-1 \/ 3)$, size: 15pt, anchor: "start")
  draw.line(P(1450, 305), P(1510, 305), stroke: 2.4pt + blue)
  L(1530, 305, [精确解], size: 15pt, anchor: "start")
})
