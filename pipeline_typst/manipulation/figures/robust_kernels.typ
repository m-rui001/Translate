// =====================================================================
// robust_kernels —— 四种鲁棒核函数曲线（Huber / TLS / Gaussian / Lorentzian）
// 原图：pipeline_typst/manipulation/figures/robust_kernels.png（3000×1320 px）
// 坐标映射：x 每 517 px = 1，y 每 420 px = 1（原点 = (1500,1260)）。
// 曲线函数按原图逐条核对：
//   Huber:      |x|≤1 时 x²/2，否则 |x|-1/2
//   TLS:        min(x², 1)
//   Gaussian:   1 - exp(-x²/2)
//   Lorentzian: ln(1 + x²/4)
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 18
#let u = W / 3000
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: 1320 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")

#let X(x) = 1500 + 517 * x
#let Y(y) = 1260 - 420 * y
#let C(x, y) = P(X(x), Y(y))

// 生成采样折线
#let curve(f, col, n: 240) = {
  let pts = range(n + 1).map(i => {
    let x = -2.9 + 5.8 * i / n
    C(x, f(x))
  })
  draw.line(..pts, stroke: (paint: col, thickness: 2.2pt))
}

#context canvas({
  draw.rect(P(0, 0), P(3000, 1320), fill: white, stroke: none)

  // 主/次网格
  for k in range(-29, 30) {
    let x = k / 10
    let col = if calc.rem(k, 5) == 0 { rgb("#bcbcbc") } else { rgb("#eeeeee") }
    let st = if calc.rem(k, 5) == 0 { 0.9pt } else { 0.4pt }
    draw.line(C(x, 0), C(x, 3.0), stroke: (paint: col, thickness: st))
  }
  for k in range(0, 31) {
    let y = k / 10
    let col = if calc.rem(k, 5) == 0 { rgb("#bcbcbc") } else { rgb("#eeeeee") }
    let st = if calc.rem(k, 5) == 0 { 0.9pt } else { 0.4pt }
    draw.line(C(-2.9, y), C(2.9, y), stroke: (paint: col, thickness: st))
  }

  // 刻度标签
  for k in (-5, -4, -3, -2, -1, 0, 1, 2, 3, 4, 5) {
    draw.content(C(k / 2, -0.07), text(size: 7.5pt)[#(k / 2)], anchor: "center")
  }
  for k in (1, 2, 3, 4, 5) {
    draw.content(C(-2.84, k / 2), text(size: 8pt)[#(k / 2)], anchor: "west")
  }

  // 四条曲线（自下而上：Lorentzian、Gaussian、TLS、Huber）
  let purple = rgb("#7b3fa0")
  let gray = rgb("#6e6e6e")
  let orange = rgb("#f28e1c")
  let red = rgb("#d62728")
  curve(x => calc.ln(1 + x * x / 4), purple)
  curve(x => 1 - calc.exp(-x * x / 2), gray)
  curve(x => calc.min(x * x, 1.0), orange)
  curve(x => if calc.abs(x) <= 1 { x * x / 2 } else { calc.abs(x) - 0.5 }, red)

  // 图例文字（原图位置）
  draw.content(C(-2.05, 2.95), text(size: 8.5pt, fill: red)[Huber 损失], anchor: "center")
  draw.content(C(-2.42, 1.12), text(size: 8.5pt, fill: orange)[截断最小二乘], anchor: "center")
  draw.content(C(-2.9, 0.92), text(size: 8.5pt, fill: rgb("#444444"))[高斯], anchor: "west")
  draw.content(C(-2.42, 0.65), text(size: 8.5pt, fill: purple)[洛伦兹], anchor: "center")
  draw.content(C(2.45, 0.09), text(size: 8.5pt)[距离], anchor: "center")
})
