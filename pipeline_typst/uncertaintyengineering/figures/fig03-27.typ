// =====================================================================
// 图 3.27 —— 相对车轮载荷变化与车身加速度变化的 Pareto 前沿（断轴）
// 原图：pipeline_typst/uncertaintyengineering/figures/fig03-27.png（889×681 px）
// 画面：横轴 相对车轮载荷变化 σ(Fw)/Fw,0（0.04–0.14，中间断轴），
// 纵轴 车身加速度变化 σ(z̈_b)（m/s²，0–0.6）；
// 多条不同参数（α→∞、α→0、b_b=const.、k_b=const.）的曲线，
// 被动最优线、理想控制主动系统 Pareto 线、被动参考车辆点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 889
#set page(width: 14cm, height: 681 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

// 曲线：y = y0 - amp * (1 - exp(-k t)) 型，从左上到右下
#let pareto(x0, y0, dx, dy, amp, k) = {
  let pts = ()
  for i in range(0, 31) {
    let t = i / 30
    let xx = x0 + dx * t
    let yy = y0 + dy * t - amp * calc.exp(-k * t)
    pts.push(P(xx, yy))
  }
  pts
}

#canvas({
  draw.rect(P(0, 0), P(889, 681), fill: white, stroke: none)

  // 坐标轴（x 轴在中间断开）
  draw.line(P(110, 590), P(430, 590), stroke: 1.1pt + ink)
  draw.line(P(500, 590), P(840, 590), stroke: 1.1pt + ink)
  draw.line(P(110, 590), P(110, 80), stroke: 1.1pt + ink)
  // 断轴符号
  draw.line(P(430, 600), P(445, 580), stroke: 1.0pt + ink)
  draw.line(P(455, 600), P(470, 580), stroke: 1.0pt + ink)
  draw.line(P(485, 600), P(500, 580), stroke: 1.0pt + ink)

  // x 刻度
  let xl = (0.04, 0.05, 0.06, 0.08, 0.10)
  for (i, t) in xl.enumerate() {
    let x = 130 + i * 68
    draw.line(P(x, 590), P(x, 582), stroke: 0.9pt + ink)
    draw.content(P(x, 612), text(size: 8pt)[#t], anchor: "center")
  }
  for (i, t) in ("0.12", "0.13", "0.14").enumerate() {
    let x = 560 + i * 95
    draw.line(P(x, 590), P(x, 582), stroke: 0.9pt + ink)
    draw.content(P(x, 612), text(size: 8pt)[#t], anchor: "center")
  }
  // y 刻度 0..0.6
  for (i, t) in ("0", "0.1", "0.2", "0.3", "0.4", "0.5", "0.6").enumerate() {
    let y = 590 - i * 78
    draw.line(P(104, y), P(110, y), stroke: 0.9pt + ink)
    draw.content(P(85, y), text(size: 8pt)[#t], anchor: "center")
  }
  draw.content(P(480, 645), text(size: 8.5pt)[相对车轮载荷变化 $sigma(F_w) \/ F_(w,0)$], anchor: "center")
  draw.content(P(45, 330), text(size: 8.5pt, rotate(-90deg, reflow: true)[车身加速度变化 $sigma(dot.double(z)_b)$ (m/s²)]), anchor: "center")

  // 左侧曲线族（0.04–0.10）
  for (i, k) in (2.0, 2.8, 3.6, 4.4).enumerate() {
    let pts = pareto(150 + i * 12, 190 + i * 35, 250, 150, 80, k)
    draw.line(..pts, stroke: 1.0pt + ink)
  }
  // 右侧曲线族（0.12–0.14）
  for (i, k) in (1.8, 2.6, 3.4, 4.2).enumerate() {
    let pts = pareto(540 + i * 15, 240 + i * 40, 260, 150, 80, k)
    draw.line(..pts, stroke: 1.0pt + ink)
  }

  // 被动最优与理想主动系统 Pareto 线（粗线）
  let passive = ((150, 500), (260, 420), (360, 340), (450, 270))
  draw.line(..passive.map(p => P(p.at(0), p.at(1))), stroke: 2.0pt + ink)
  draw.content(P(330, 520), text(size: 8.5pt)[被动的帕累托线], anchor: "center")
  draw.line(P(250, 505), P(300, 440), stroke: 0.7pt + ink)
  let ideal = ((540, 370), (650, 280), (760, 210), (830, 170))
  draw.line(..ideal.map(p => P(p.at(0), p.at(1))), stroke: 2.0pt + ink)
  draw.content(P(700, 150), text(size: 8.5pt)[理想控制主动系统的帕累托线], anchor: "center")
  draw.line(P(720, 165), P(720, 220), stroke: 0.7pt + ink)

  // 被动参考车辆点
  draw.circle(P(330, 385), radius: 5 * u, fill: ink, stroke: none)
  draw.line(P(330, 385), P(240, 460), stroke: 0.8pt + ink)
  draw.content(P(160, 450), text(size: 8.5pt)[被动参考车辆], anchor: "center")

  // 参数标注
  draw.content(P(420, 180), text(size: 8.5pt)[$alpha -> infinity$], anchor: "center")
  draw.content(P(420, 250), text(size: 8pt)[$b_b = op("const")$], anchor: "center")
  draw.content(P(390, 320), text(size: 8.5pt)[$alpha -> 0$], anchor: "center")
  draw.content(P(700, 430), text(size: 8pt)[$k_b = op("const")$], anchor: "center")
  draw.content(P(760, 350), text(size: 8.5pt)[$b_b = op("const")$], anchor: "center")
})
