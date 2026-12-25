// =====================================================================
// 图 9.19 —— 文件大小（红色）与文件系统占用字节数（蓝色）的累积概率分布
// 原图：figures/9.19.png（751×730 px）
// 横轴：总大小（字节，对数）；纵轴：累积概率（0.0–1.0）。
// 绿色竖线标示 16K 处两条累积曲线的交点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 9.8
#let u = W / 751
#set page(width: W*1cm, height: 730 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let RD = rgb("#ff1010")
#let BL = rgb("#1020ff")
#let GR = rgb("#10e010")

#context canvas({
  draw.rect(P(0, 0), P(751, 730), fill: white, stroke: none)
  let x0 = 140
  let x1 = 708
  let y0 = 28
  let y1 = 640
  let Y(v) = y1 - v * (y1 - y0)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.5pt + K)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.5pt + K)
  let labels = ("16", "512", "16K", "512K", "16M", "512M")
  for (i, lab) in labels.enumerate() {
    let x = x0 + i / 5 * (x1 - x0)
    draw.line(P(x, y1), P(x, y1 + 8), stroke: 1.3pt + K)
    draw.content(P(x, y1 + 32), text(size: 12pt)[#lab], anchor: "center")
  }
  for (v, lab) in ((0.0, "0.0"), (0.2, "0.2"), (0.4, "0.4"), (0.6, "0.6"), (0.8, "0.8"), (1.0, "1.0")) {
    draw.line(P(x0 - 8, Y(v)), P(x0, Y(v)), stroke: 1.3pt + K)
    draw.content(P(x0 - 14, Y(v)), text(size: 12pt)[#lab], anchor: "east")
  }
  draw.content(P(424, 702), text(size: 13pt)[总大小（字节）], anchor: "center")
  draw.content(P(42, 334), text(size: 13pt, rotate(-90deg, reflow: true)[累积概率]), anchor: "center")
  let red(t) = calc.min(1.0, 0.02 + 0.98 / (1 + calc.exp(-(t - 0.33) / 0.052)))
  let blue(t) = 1.0 / (1 + calc.exp(-(t - 0.62) / 0.072))
  for (fn, col) in ((red, RD), (blue, BL)) {
    let prev = none
    for i in range(0, 201) {
      let t = i / 200
      let pt = P(x0 + t * (x1 - x0), Y(fn(t)))
      if prev != none { draw.line(prev, pt, stroke: 2.0pt + col) }
      prev = pt
    }
  }
  // 16K 处绿色竖线
  draw.line(P(x0 + 0.40 * (x1 - x0), Y(0.12)), P(x0 + 0.40 * (x1 - x0), Y(0.87)), stroke: 1.8pt + GR)
  // 曲线名称（白底）
  draw.rect(P(242, Y(0.255)), P(318, Y(0.185)), fill: white, stroke: none)
  draw.content(P(280, Y(0.22)), text(size: 13pt)[文件], anchor: "center")
  draw.rect(P(446, Y(0.255)), P(522, Y(0.185)), fill: white, stroke: none)
  draw.content(P(484, Y(0.22)), text(size: 13pt)[字节], anchor: "center")
})
