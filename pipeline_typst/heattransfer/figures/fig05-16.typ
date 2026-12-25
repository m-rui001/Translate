// 图 5.16 对流冷却半无限域中的无量纲温度分布（参数 β = h̄√(αt)/k）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13cm, height: 19.68cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let pw = 1394
#let ph = 2110
#let u = 13.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 9pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 绘图区：x = βζ ∈ [0,20] 线性；y = Θ ∈ [0.02,1] 对数
  let x0 = 108.0
  let x1 = 1330.0
  let y0 = 52.0
  let y1 = 1875.0
  let X(v) = x0 + (x1 - x0) * v / 20.0
  // 对数纵坐标映射：Θ=1 在顶，Θ=0.02 在底
  let Y(t) = y0 + (y1 - y0) * (0 - calc.log(t, base: 10)) / 1.69897
  // 误差函数（Abramowitz–Stegun 7.1.26）
  let erf(x) = {
    let s = if x < 0 { -1.0 } else { 1.0 }
    let ax = calc.abs(x)
    let t = 1.0 / (1.0 + 0.3275911 * ax)
    let y = 1.0 - (((((1.061405429 * t - 1.453152027) * t) + 1.421413741) * t - 0.284496736) * t + 0.254829592) * t * calc.exp(-ax * ax)
    s * y
  }
  // 缩放余误差函数 exp(z²)·erfc(z)
  let erfcx(z) = {
    if z > 6.0 { (1.0 - 0.5 / (z * z)) / (z * calc.sqrt(calc.pi)) }
    else { calc.exp(z * z) * (1.0 - erf(z)) }
  }
  // 边界：左、下、右、上
  draw.line(P(x0, y0), P(x1, y0), stroke: 1.1pt)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.1pt)
  draw.line(P(x1, y0), P(x1, y1), stroke: 1.1pt)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.1pt)
  // 横向网格线与刻度值
  let yvals = (1.0, 0.8, 0.6, 0.5, 0.4, 0.3, 0.2, 0.15, 0.1, 0.08, 0.06, 0.05, 0.04, 0.03, 0.02)
  for v in yvals {
    let yy = Y(v)
    draw.line(P(x0, yy), P(x1, yy), stroke: 0.5pt + rgb(160, 160, 160))
    // 用两位/三位小数格式保持与原图一致
    let txt = if v >= 1.0 { "1" } else if v >= 0.1 { str(v) } else if v >= 0.06 { str(v) } else if v == 0.05 { "0.05" } else if v == 0.04 { "0.04" } else if v == 0.03 { "0.03" } else { "0.02" }
    L(70, yy + 4, txt, size: 9.5pt)
  }
  // 竖向网格线与刻度：0..5 细分，10、15、20
  let xvals = (0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1, 2, 3, 4, 5, 10, 15, 20)
  for v in xvals {
    let xx = X(v)
    draw.line(P(xx, y1), P(xx, y1 + 16), stroke: 0.6pt)
    draw.line(P(xx, y0), P(xx, y0 - 10), stroke: 0.6pt)
    if v in (0.5, 1, 2, 3, 4, 5, 10, 15, 20) {
      draw.line(P(xx, y0), P(xx, y1), stroke: 0.5pt + rgb(160, 160, 160))
    }
  }
  // 底部刻度数字
  L(X(0), y1 + 40, [0], size: 10pt)
  L(X(0.5), y1 + 40, [0.5], size: 10pt)
  L(X(1), y1 + 40, [1], size: 10pt)
  L(X(2), y1 + 40, [2], size: 10pt)
  L(X(3), y1 + 40, [3], size: 10pt)
  L(X(4), y1 + 40, [4], size: 10pt)
  L(X(5), y1 + 40, [5], size: 10pt)
  L(X(10), y1 + 40, [10], size: 10pt)
  L(X(15), y1 + 40, [15], size: 10pt)
  L(X(20), y1 + 40, [20], size: 10pt)
  L((x0 + x1) / 2, y1 + 118, $beta zeta equiv overline(h) x \/ k$, size: 12pt)
  // 绘制各 β 曲线：Θ = erf(η) + exp(-η²)·erfcx(β+η)，η = βζ/(2β)
  let betas = (0.1, 0.2, 0.5, 1.0, 2.0, 3.0, 5.0, 10.0, 20.0, 30.0, 50.0)
  let blue = rgb("#1e2a9a")
  for b in betas {
    let pts = ()
    for i in range(0, 241) {
      let xv = 20.0 * i / 240.0
      let eta = xv / (2.0 * b)
      let theta = erf(eta) + calc.exp(-eta * eta) * erfcx(b + eta)
      let theta2 = calc.max(0.0195, calc.min(1.0, theta))
      pts = pts + (P(X(xv), Y(theta2)),)
    }
    draw.line(..pts, stroke: 1.5pt + blue)
  }
  // 曲线标签（位于曲线旁，与原图对应）
  L(255, Y(0.93), [0.5], size: 10pt)
  L(430, Y(0.80), [1], size: 10pt)
  L(430, Y(0.50), [2], size: 10pt)
  L(430, Y(0.35), [3], size: 10pt)
  L(430, Y(0.226), [5], size: 10pt)
  L(400, Y(0.118), $beta = 10$, size: 10pt)
  L(430, Y(0.057), [20], size: 10pt)
  L(430, Y(0.038), [30], size: 10pt)
  L(430, Y(0.022), [50], size: 10pt)
  // 顶部 0.1、0.2 的引线标注
  L(350, 48, [0.1], size: 10pt)
  draw.line(P(240, 62), P(295, 48), stroke: 0.8pt)
  L(520, 48, [0.2], size: 10pt)
  draw.line(P(360, 72), P(465, 48), stroke: 0.8pt)
  // 右下角公式框
  draw.rect(P(880, 1270), P(1180, 1460), stroke: 0.8pt, fill: white)
  L(1030, 1345, $beta equiv (overline(h) sqrt(alpha t)) \/ k$, size: 12pt)
})
