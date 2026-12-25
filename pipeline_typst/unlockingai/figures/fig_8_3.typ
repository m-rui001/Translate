// =====================================================================
// 图 8.3  归一化心电信号与四个候选片段窗口（蓝框）
// 原图：fig_8_3.png（1087×416 px）。红色点线为 ECG，蓝色竖长矩形标出
// 4 个候选窗口（R 峰附近，x≈144, 284, 424, 564），横轴 Sample index 0–600。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 1087
#let H = 416
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")

// 绘图区：x 104..1050 对应 sample 0..600；y 12..336 对应 1.0..0.0
#let X(s) = 104 + s / 600 * 946
#let Y(v) = 336 - v * 324

// ECG 波形函数：基线 + 每 140 样本一次心跳（P 波、QRS 尖峰、T 波）
#let ecg(s) = {
  let base = 0.38 + 0.04 * calc.sin(s * 0.028) + 0.02 * calc.sin(s * 0.09)
  let d = calc.rem(s + 10, 140)
  let p = 0.05 * calc.exp(-((d - 118) / 7) * ((d - 118) / 7))
  let q = -0.14 * calc.exp(-((d - 2) / 1.6) * ((d - 2) / 1.6))
  let r = 0.50 * calc.exp(-((d - 5) / 1.5) * ((d - 5) / 1.5))
  let t = 0.07 * calc.exp(-((d - 28) / 10) * ((d - 28) / 10))
  base + p + q + r + t
}

#canvas({
  draw.rect(P(0, 0), P(1087, 416), fill: white, stroke: none)
  // 4 个蓝色候选窗口
  for cx in (144, 284, 424, 564) {
    draw.rect(P(X(cx - 6), Y(1)), P(X(cx + 6), Y(0)), fill: rgb("#eaf2fa"), stroke: 1pt + rgb("#2b6ca3"))
  }
  // 红色点状 ECG 曲线
  let pts = ()
  for i in range(0, 601) { pts.push(P(X(i), Y(ecg(i)))) }
  draw.line(..pts, stroke: (paint: rgb("#d62728"), thickness: 1.2pt, dash: ("dot", 1.5pt, 2.5pt)))
  // 坐标框
  draw.rect(P(X(0), Y(1)), P(X(600), Y(0)), fill: none, stroke: 0.9pt + black)
  // x 轴刻度
  for s in (0, 100, 200, 300, 400, 500, 600) {
    draw.line(P(X(s), Y(0)), P(X(s), Y(0) + 7 * u), stroke: 0.8pt + black)
    draw.content(P(X(s), Y(0) + 18 * u), text(size: 9pt)[#s], anchor: "center")
  }
  // y 轴刻度
  for (v, t) in ((0, "0.0"), (1, "1.0")) {
    draw.line(P(X(0), Y(v)), P(X(0) - 7 * u, Y(v)), stroke: 0.8pt + black)
    draw.content(P(X(0) - 12 * u, Y(v)), text(size: 9pt)[#t], anchor: "east")
  }
  // 轴标题
  draw.content(P(X(300), 396), text(size: 11pt)[样本索引], anchor: "center")
  draw.content(P(30, Y(0.5)), text(size: 11pt, rotate(-90deg)[归一化 ECG]), anchor: "center")
})
