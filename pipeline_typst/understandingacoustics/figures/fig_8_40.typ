// =====================================================================
// 图 8.40 —— 三条频率响应曲线对比（实线/虚线共振峰 + 红色点线衰减）
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_40.png（767×530 px）
// 原图未标注坐标数值，仅保留刻度线；曲线为连续函数采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 767
#let Hp = 530
#let Wc = 13
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "en")

#let ink = luma(15)
#let redp = rgb("#c02048")

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  let x0 = 8
  let x1 = 758
  let yt = 8
  let yb = 516
  let X(t) = x0 + t * (x1 - x0)
  let Y(v) = yb - v / 40 * (yb - yt)   // v 范围 0..40

  // 外框
  draw.rect(P(x0, yt), P(x1, yb), stroke: 0.8pt + luma(90))
  // 左/下刻度（蓝灰）
  for i in range(0, 6) {
    let y = yb - i / 5 * 440
    draw.line(P(x0, y), P(x0 + 10, y), stroke: 0.7pt + luma(120))
    let x = x0 + i / 5 * (x1 - x0)
    draw.line(P(x, yb), P(x, yb - 10), stroke: 0.7pt + luma(120))
  }
  // 右/上刻度（红色）
  for i in range(0, 6) {
    let y = yb - i / 5 * 440
    draw.line(P(x1, y), P(x1 - 12, y), stroke: 0.7pt + redp)
  }
  for i in range(0, 10) {
    let x = x0 + i / 9 * (x1 - x0)
    draw.line(P(x, yt), P(x, yt + 10), stroke: 0.7pt + redp)
  }

  // 实线（偏右的共振曲线）：基线约 3，峰值 34，中心 0.58
  let f1(t) = 3.2 + 31 / (1 + calc.pow((t - 0.585) / 0.09, 2))
  // 虚线（偏左、较宽的共振曲线）：基线 13，峰值 33，中心 0.52
  let f2(t) = 13 + 20 / (1 + calc.pow((t - 0.515) / 0.12, 2))
  // 红色点线：从 38 平滑衰减到 4
  let f3(t) = 4 + 34 / (1 + calc.pow(calc.abs((t - 0.30) / 0.20), 2.4))
  let M = 300
  for i in range(0, M) {
    let a = i / M
    let b = (i + 1) / M
    draw.line(P(X(a), Y(f1(a))), P(X(b), Y(f1(b))), stroke: 1.7pt + ink)
    draw.line(P(X(a), Y(f2(a))), P(X(b), Y(f2(b))), stroke: (paint: ink, thickness: 1.7pt, dash: (8pt, 5pt)))
    draw.line(P(X(a), Y(f3(a))), P(X(b), Y(f3(b))), stroke: (paint: redp, thickness: 1.9pt, dash: (1.8pt, 3.2pt)))
  }
})
