// =====================================================================
// 图 5.17 —— 两条抛物线型分布（实线与虚线）的对比示意
// 原图：pipeline_typst/understandingacoustics/figures/fig_5_17.png（997×433 px）
// 坐标轴在中心相交：x∈[-0.5, 0.5]，y∈[-0.6, 1.0]；两曲线均开口向上、顶点 y=-0.6。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 997
#let Hp = 433
#let Wc = 13.5
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")

#let ink = luma(20)
#let ax = 1.2pt + ink
// 数据坐标 → 像素：x∈[-0.5,0.5] → 12..982；y∈[-0.6,1.0] → 411..27
#let X(x) = 497 + x * 970
#let Y(y) = 267 - y * 240

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // ---------- 过零点的十字坐标轴 ----------
  draw.line(P(0, 267), P(990, 267), stroke: ax)
  draw.line(P(497, 4), P(497, 421), stroke: ax)

  // 纵轴刻度与数字（-0.6～1.0，步长 0.2）
  for i in range(0, 9) {
    let yv = -0.6 + i * 0.2
    let yy = Y(yv)
    draw.line(P(490, yy), P(504, yy), stroke: 0.8pt + luma(45%))
    let lbl = if calc.abs(yv) < 1e-9 { "0.0" } else { str(calc.round(yv * 10) / 10) }
    draw.content(P(485, yy), anchor: "east", text(size: 10.5pt)[#lbl])
  }
  // 横轴刻度与数字（-0.5～0.5，步长 0.1）
  for i in range(0, 11) {
    let xv = -0.5 + i * 0.1
    let xx = X(xv)
    draw.line(P(xx, 259), P(xx, 276), stroke: 0.8pt + luma(45%))
    // 原图最右端 "0.5" 被右边缘截断为 "0."，按可见部分保留
    let lbl = if i == 10 { "0." } else { str(calc.round(xv * 10) / 10) }
    draw.content(P(xx, 284), anchor: "north", text(size: 10.5pt)[#lbl])
  }

  // ---------- 虚线：较窄的抛物线 y = 5.9x² - 0.6 ----------
  let dpts = ()
  for i in range(0, 81) {
    let xv = -0.5 + i / 80
    dpts.push(P(X(xv), Y(5.9 * xv * xv - 0.6)))
  }
  draw.line(..dpts, stroke: (paint: ink, thickness: 1.7pt, dash: (7pt, 4pt)))

  // ---------- 实线：较宽的抛物线 y = 6.4x² - 0.6 ----------
  let spts = ()
  for i in range(0, 81) {
    let xv = -0.5 + i / 80
    spts.push(P(X(xv), Y(6.4 * xv * xv - 0.6)))
  }
  draw.line(..spts, stroke: 1.9pt + ink)
})
