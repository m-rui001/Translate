// =====================================================================
// 图 8.1 —— 归一化复振幅 |q_n|/p₀ 与相位 ∠q_n 随 z/z₀ 的变化（n=1,2）
// 原图：figures/fig_8.1.png（798×495 px）
//   左纵轴：Amplitude |q_n|/p₀（0–1）；右纵轴：Phase ∠q_n [deg]（0–180）
//   横轴 z/z₀（0–5）；实线为幅值（n=1 衰减、n=2 先升后降），虚线为相位
// 坐标沿用原图像素（左上原点，y 向下）；曲线按解析近似采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 798
#let H = 495
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)

// 框：z/z0∈[0,5] → px 105..735；左轴 0–1 → px 405..65（右轴 0–180 同高）
#let X(z) = 105 + (735 - 105) * z / 5
#let Y(a) = 405 - (405 - 65) * a
#let Ydeg(d) = 405 - (405 - 65) * d / 180

// 幅值与相位模型
#let A1(z) = calc.pow(1 + 0.42 * z * z, -0.55)
#let A2(z) = 0.26 * z * calc.exp(-0.55 * z)
#let P1(z) = 90 * (1 - calc.exp(-0.75 * z))
#let P2(z) = 155 * (1 - calc.exp(-0.45 * z))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 外框
  draw.rect(P(105, 65), P(735, 405), stroke: 1.4pt)

  // 实线：幅值
  let a1 = ()
  let a2 = ()
  for i in range(0, 301) {
    let z = 5 * i / 300
    a1.push((X(z), Y(A1(z))))
    a2.push((X(z), Y(A2(z))))
  }
  draw.line(..a1.map(p => P(p.at(0), p.at(1))), stroke: 1.7pt)
  draw.line(..a2.map(p => P(p.at(0), p.at(1))), stroke: 1.7pt)

  // 虚线：相位
  let p1 = ()
  let p2 = ()
  for i in range(0, 301) {
    let z = 5 * i / 300
    p1.push((X(z), Ydeg(P1(z))))
    p2.push((X(z), Ydeg(P2(z))))
  }
  draw.line(..p1.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 1.6pt, dash: (10pt, 6pt)))
  draw.line(..p2.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 1.6pt, dash: (10pt, 6pt)))

  // 左侧纵轴刻度 0, 0.5, 1
  for (lab, a) in (("0", 0), ("0.5", 0.5), ("1", 1)) {
    draw.line(P(105, Y(a)), P(88, Y(a)), stroke: 1.3pt)
    draw.content(P(80, Y(a)), text(size: 11.5pt)[#lab], anchor: "east")
  }
  draw.content(P(28, 235), rotate(-90deg, reflow: true, text(size: 12pt)[Amplitude |q#sub[n]|/p#sub[0]]), anchor: "center")
  // 右侧纵轴刻度 0, 90, 180
  for (lab, d) in (("0", 0), ("90", 90), ("180", 180)) {
    draw.line(P(735, Ydeg(d)), P(752, Ydeg(d)), stroke: 1.3pt)
    draw.content(P(760, Ydeg(d)), text(size: 11.5pt)[#lab], anchor: "west")
  }
  draw.content(P(785, 235), rotate(90deg, reflow: true, text(size: 12pt)[Phase ∠q#sub[n] [deg]]), anchor: "center")

  // 横轴刻度 0..5
  for i in range(0, 6) {
    draw.line(P(X(i), 405), P(X(i), 420), stroke: 1.3pt)
    draw.content(P(X(i), 442), text(size: 11.5pt)[#i], anchor: "center")
  }
  draw.content(P(420, 475), text(size: 12pt)[z/z#sub[0]], anchor: "center")

  // 文字标注与引线
  draw.content(P(470, 135), text(size: 11.5pt)[n=2], anchor: "center")
  draw.line(P(455, 155), P(435, 178), stroke: 1.2pt)
  draw.line(P(435, 178), P(430, 163), stroke: 1.2pt)
  draw.line(P(435, 178), P(447, 173), stroke: 1.2pt)

  draw.content(P(360, 335), text(size: 11.5pt)[n=1], anchor: "center")
  draw.line(P(400, 338), P(470, 338), stroke: 1.2pt)
  draw.line(P(400, 338), P(470, 302), stroke: 1.2pt)

  draw.content(P(250, 310), text(size: 11.5pt)[n=2], anchor: "center")
  draw.line(P(245, 325), P(235, 348), stroke: 1.5pt)
  draw.line(P(235, 348), P(229, 334), stroke: 1.2pt)
  draw.line(P(235, 348), P(247, 343), stroke: 1.2pt)
})
