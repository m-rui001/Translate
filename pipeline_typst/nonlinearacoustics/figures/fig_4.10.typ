// =====================================================================
// 图 4.10 —— 基波振幅 B₁ 随 σ 的变化：锯齿波 + Fubini 波与初值分解
// 原图：figures/fig_4.10.png（1044×623 px）
//   实线：B₁ = B₁(Sawtooth) + B₁(Fubini)
//   虚线：B₁(Sawtooth)；圆点：B₁(Fubini)
//   横轴 σ（0–9），纵轴 Harmonic amplitude B₁（0–1）
// 坐标沿用原图像素（左上原点，y 向下）；曲线按解析近似函数采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1044
#let H = 623
#let u = 16 / W
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

// 坐标映射：σ∈[0,9] → px 92..1010；B∈[0,1.0] → px 505..48
#let sx(s) = 92 + (1010 - 92) * s / 9
#let sy(b) = 505 - (505 - 48) * b

// 总基波实线（近似）：1/(1+0.18σ^1.4)
#let b1tot(s) = 1 / (1 + 0.18 * calc.pow(s, 1.4))
// Fubini 部分（σ≥1 才存在）：迅速衰减
#let b1fub(s) = if s < 1 { 0 } else { 0.85 / calc.pow(s, 3.0) }
// Sawtooth 部分（σ≥1）：先升后降
#let b1saw(s) = if s < 1 { 0 } else { 1.1 * calc.sqrt(s - 1) / (1 + 0.72 * (s - 1)) }

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(92, 505), P(92, 48), stroke: 1.4pt)
  draw.line(P(92, 48), P(86, 62), stroke: 1.2pt)
  draw.line(P(92, 48), P(98, 62), stroke: 1.2pt)
  draw.line(P(92, 505), P(1015, 505), stroke: 1.4pt)
  draw.line(P(1015, 505), P(1001, 499), stroke: 1.2pt)
  draw.line(P(1015, 505), P(1001, 511), stroke: 1.2pt)
  draw.content(P(30, 280), rotate(-90deg, reflow: true, text(size: 10.5pt, weight: "bold")[Harmonic amplitude B#sub[1]]), anchor: "center")
  draw.content(P(556, 585), text(size: 12pt, style: "italic")[σ], anchor: "center")

  // 纵轴刻度 0.0–1.0
  for i in range(0, 11) {
    let yp = sy(i / 10)
    draw.line(P(92, yp), P(102, yp), stroke: 1pt)
    draw.content(P(82, yp), text(size: 9.5pt)[#(i / 10)], anchor: "east")
  }
  // 横轴刻度 0–9
  for i in range(0, 10) {
    let xp = sx(i)
    draw.line(P(xp, 505), P(xp, 514), stroke: 1pt)
    draw.content(P(xp, 528), text(size: 9.5pt)[#i], anchor: "center")
  }

  // 实线：总基波
  let tot = ()
  for i in range(0, 361) {
    let s = 9 * i / 360
    tot.push((sx(s), sy(b1tot(s))))
  }
  draw.line(..tot.map(p => P(p.at(0), p.at(1))), stroke: 1.8pt)

  // 虚线：B₁(Sawtooth)
  let saw = ()
  for i in range(1, 121) {
    let s = 1 + 1.9 * i / 120
    saw.push((sx(s), sy(b1saw(s))))
  }
  draw.line(..saw.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 1.6pt, dash: (9pt, 6pt)))

  // 圆点：B₁(Fubini)
  for i in range(0, 161) {
    let s = 1 + 8.0 * i / 160
    draw.circle(P(sx(s), sy(b1fub(s))), radius: 2.8 * u, fill: black, stroke: none)
  }

  // σ=1 处的竖直虚线
  draw.line(P(sx(1), 505), P(sx(1), 98), stroke: (paint: black, thickness: 1.4pt, dash: (12pt, 8pt)))

  // 文字标注 + 弯箭头
  // 顶部公式
  draw.content(P(520, 40), text(size: 10.5pt, weight: "bold")[$B_1 = B_1("锯齿波") + B_1("Fubini")$], anchor: "center")
  // 指向实线
  draw.line(P(450, 95), P(405, 108), stroke: 1pt)
  draw.line(P(405, 108), P(378, 128), stroke: 1.4pt)
  draw.line(P(378, 128), P(385, 114), stroke: 1.2pt)
  draw.line(P(378, 128), P(392, 126), stroke: 1.2pt)
  // 虚线标注
  draw.content(P(640, 320), text(size: 10.5pt, weight: "bold")[$B_1("锯齿波")$], anchor: "center")
  draw.line(P(560, 300), P(430, 278), stroke: 1pt)
  draw.line(P(430, 278), P(404, 262), stroke: 1.4pt)
  draw.line(P(404, 262), P(419, 265), stroke: 1.2pt)
  draw.line(P(404, 262), P(414, 274), stroke: 1.2pt)
  // 圆点标注
  draw.content(P(420, 450), text(size: 10.5pt, weight: "bold")[$B_1("Fubini")$], anchor: "center")
  draw.line(P(340, 445), P(300, 458), stroke: 1pt)
  draw.line(P(300, 458), P(268, 466), stroke: 1.4pt)
  draw.line(P(268, 466), P(283, 462), stroke: 1.2pt)
  draw.line(P(268, 466), P(280, 474), stroke: 1.2pt)
})
