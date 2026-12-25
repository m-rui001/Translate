// =====================================================================
// 图 10.1  信道冲激响应（CIR）：归一化幅度 vs 时延
// 原图：fig_10_1.png（1087×398 px）。黑色曲线为 CIR；红色竖线+圆点标出
// LOS 到达（≈48 ns，幅度 1.0）；蓝色竖线+圆点标出多径分量（54/68/74/82 ns）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.5
#let u = W / 1087
#let H = 398
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")

// 绘图区映射：时延 0..128 ns → x 280..1052；幅度 0..1.02 → y 356..42
#let X(t) = 280 + t / 128 * 772
#let Y(v) = 356 - v / 1.02 * 314

// 冲激响应：低频噪声 + 多径高斯峰
#let cir(t) = {
  let base = 0.025 + 0.012 * calc.sin(t * 0.9) + 0.01 * calc.sin(t * 2.3) + 0.008 * calc.sin(t * 5.1)
  let peaks = ((46.8, 0.52, 1.6), (48.2, 0.20, 1.2), (53.0, 0.34, 1.6), (68.0, 0.19, 2.0), (74.0, 0.31, 1.8), (82.0, 0.19, 2.0))
  let s = base
  for pk in peaks {
    let d = (t - pk.at(0)) / pk.at(2)
    s += pk.at(1) * calc.exp(-0.5 * d * d)
  }
  calc.max(0.0, s)
}

#canvas({
  draw.rect(P(0, 0), P(1087, 398), fill: white, stroke: none)
  // 网格
  for v in (0, 0.5, 1.0) {
    draw.line(P(X(0), Y(v)), P(X(128), Y(v)), stroke: 0.5pt + luma(210))
  }
  for t in (0, 20, 40, 60, 80, 100, 120) {
    draw.line(P(X(t), Y(0)), P(X(t), Y(1.02)), stroke: 0.5pt + luma(210))
  }
  // 黑色 CIR 曲线
  let pts = ()
  for i in range(0, 641) {
    let t = i / 5
    pts.push(P(X(t), Y(cir(t))))
  }
  draw.line(..pts, stroke: 1.5pt + black)
  // LOS 红色竖线 + 圆点
  let red = rgb("#e8201a")
  let blue = rgb("#1638e8")
  draw.line(P(X(48), Y(0)), P(X(48), Y(1.0)), stroke: 1.6pt + red)
  draw.circle(P(X(48), Y(1.0)), radius: 7 * u, fill: red, stroke: none)
  // 多径蓝色竖线 + 圆点
  for (t, h) in ((53.5, 0.57), (68.0, 0.34), (74.0, 0.24), (82.0, 0.24)) {
    draw.line(P(X(t), Y(0)), P(X(t), Y(h)), stroke: 1.8pt + blue)
    draw.circle(P(X(t), Y(h)), radius: 7 * u, fill: blue, stroke: none)
  }
  // 坐标轴
  draw.rect(P(X(0), Y(1.02)), P(X(128), Y(0)), fill: none, stroke: 0.9pt + luma(60))
  for t in (0, 20, 40, 60, 80, 100, 120) {
    draw.line(P(X(t), Y(0)), P(X(t), Y(0) - 6 * u), stroke: 0.8pt + black)
    draw.content(P(X(t), Y(0) - 18 * u), text(size: 10pt)[#t], anchor: "center")
  }
  for (v, lab) in ((0, "0.0"), (0.5, "0.5"), (1.0, "1.0")) {
    draw.line(P(X(0), Y(v)), P(X(0) - 6 * u, Y(v)), stroke: 0.8pt + black)
    draw.content(P(X(0) - 12 * u, Y(v)), text(size: 10pt)[#lab], anchor: "east")
  }
  draw.content(P(X(64), 384), text(size: 11pt)[延迟（ns）], anchor: "center")
  draw.content(P(64, Y(0.5)), text(size: 11pt, rotate(-90deg)[归一化幅度]), anchor: "center")
  // 图例
  draw.rect(P(780, 30), P(1058, 150), fill: white, stroke: 0.7pt + luma(150), radius: 3pt)
  draw.circle(P(832, 68), radius: 7 * u, fill: red, stroke: none)
  draw.line(P(832, 68), P(832, 92), stroke: 1.4pt + red)
  draw.content(P(874, 80), text(size: 12pt)[LOS], anchor: "west")
  draw.circle(P(832, 116), radius: 7 * u, fill: blue, stroke: none)
  draw.line(P(832, 116), P(832, 140), stroke: 1.4pt + blue)
  draw.content(P(874, 128), text(size: 12pt)[多径], anchor: "west")
})
