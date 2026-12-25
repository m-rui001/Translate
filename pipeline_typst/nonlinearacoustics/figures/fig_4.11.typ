// =====================================================================
// 图 4.11 —— 前三次谐波振幅 B_n 随 σ 的变化（锯齿波）
// 原图：figures/fig_4.11.png（862×765 px）
//   横轴 σ（0–11），纵轴 Harmonic amplitude B_n（0–1）
//   三条实线分别标注 B₁、B₂、B₃
// 坐标沿用原图像素（左上原点，y 向下）；曲线按解析近似函数采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 862
#let H = 765
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

// 坐标映射：σ∈[0,11] → px 60..850；B∈[0,1.0] → px 660..28
#let sx(s) = 60 + (850 - 60) * s / 11
#let sy(b) = 660 - (660 - 28) * b

// 各次谐波近似解析式
#let b1(s) = 1 / (1 + 0.10 * calc.pow(s, 1.7))
#let b2(s) = 0.465 * calc.pow(s, 0.35) * calc.exp(-0.27 * s)
#let b3(s) = 0.28 * calc.pow(s, 0.45) * calc.exp(-0.28 * s)

#let curve(f, stroke: 1.6pt) = {
  let pts = ()
  for i in range(0, 261) {
    let s = 11 * i / 260
    pts.push((sx(s), sy(f(s))))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(60, 660), P(60, 28), stroke: 1.4pt)
  draw.line(P(60, 28), P(54, 42), stroke: 1.2pt)
  draw.line(P(60, 28), P(66, 42), stroke: 1.2pt)
  draw.line(P(60, 660), P(852, 660), stroke: 1.4pt)
  draw.line(P(852, 660), P(838, 654), stroke: 1.2pt)
  draw.line(P(852, 660), P(838, 666), stroke: 1.2pt)
  draw.content(P(20, 350), rotate(-90deg, reflow: true, text(size: 10.5pt, weight: "bold")[Harmonic amplitude B#sub[n]]), anchor: "center")
  draw.content(P(454, 730), text(size: 12pt, style: "italic")[σ], anchor: "center")

  // 纵轴刻度 0.1–1.0
  for i in range(0, 11) {
    let yp = sy(i / 10)
    draw.line(P(60, yp), P(70, yp), stroke: 1pt)
    draw.content(P(50, yp), text(size: 9.5pt)[#(i / 10)], anchor: "east")
  }
  // 横轴刻度 0–11
  for i in range(0, 12) {
    let xp = sx(i)
    draw.line(P(xp, 660), P(xp, 669), stroke: 1pt)
    draw.content(P(xp, 684), text(size: 9.5pt)[#i], anchor: "center")
  }

  // 三条曲线
  curve(b1, stroke: 1.8pt)
  curve(b2, stroke: 1.8pt)
  curve(b3, stroke: 1.8pt)

  // 标注与引线箭头
  draw.content(P(266, 178), text(size: 10.5pt, weight: "bold")[B#sub[1]], anchor: "center")
  draw.line(P(246, 184), P(224, 196), stroke: 1.4pt)
  draw.line(P(224, 196), P(240, 188), stroke: 1.2pt)
  draw.line(P(224, 196), P(240, 198), stroke: 1.2pt)

  draw.content(P(232, 326), text(size: 10.5pt, weight: "bold")[B#sub[2]], anchor: "center")
  draw.line(P(210, 330), P(186, 336), stroke: 1.4pt)
  draw.line(P(186, 336), P(202, 330), stroke: 1.2pt)
  draw.line(P(186, 336), P(201, 341), stroke: 1.2pt)

  draw.content(P(236, 426), text(size: 10.5pt, weight: "bold")[B#sub[3]], anchor: "center")
  draw.line(P(216, 430), P(194, 440), stroke: 1.4pt)
  draw.line(P(194, 440), P(210, 434), stroke: 1.2pt)
  draw.line(P(194, 440), P(209, 445), stroke: 1.2pt)
})
