// =====================================================================
// 图 6.1 —— 声辐射力/重量随距离的变化（King 理论与 152–156 dB 实验点）
// 原图：figures/fig_6.1.png（790×804 px）
//   纵轴 FORCE/WEIGHT ×10⁻²（-3.2–3.2，步长 0.4）；横轴 DISTANCE IN cm（0–15）
//   三条实线为不同声级下的理论曲线（被 King 理论统一描述），空心/半实/实心圆为实验点
// 坐标沿用原图像素（左上原点，y 向下）；曲线按正弦函数采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 790
#let H = 804
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

// 绘图框：x∈[0,15] → px 95..758；y∈[-3.2,3.2] → px 710..28
#let X(x) = 95 + (758 - 95) * x / 15
#let Y(v) = 369 - v * (369 - 28) / 3.2

// 三条理论曲线：A·sin(2πx/15.2)
#let amp = (3.0, 1.86, 1.20)
#let levels = ("156 dB", "154 dB", "152 dB")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 外框
  draw.rect(P(95, 28), P(758, 710), stroke: 1.4pt)
  // 横轴刻度 1..15（每 1 cm 一条主刻度，含 .5 副刻度）
  for i in range(0, 31) {
    let xv = i * 0.5
    let xp = X(xv)
    draw.line(P(xp, 710), P(xp, if calc.rem(i, 2) == 0 { 696 } else { 703 }), stroke: 1pt)
    if i > 0 and calc.rem(i, 2) == 0 {
      draw.content(P(xp, 746), text(size: 11pt, weight: "bold")[#(i / 2)], anchor: "center")
    }
  }
  draw.content(P(440, 790), text(size: 12pt, weight: "bold")[距离（cm）], anchor: "center")
  // 纵轴刻度 -3.2..3.2，步长 0.4
  for i in range(0, 17) {
    let v = -3.2 + i * 0.4
    let yp = Y(v)
    draw.line(P(95, yp), P(109, yp), stroke: 1pt)
    // 显示规则：1 位小数（去掉尾随 .0 时显示整数）
    let s = str(calc.round(v, digits: 1))
    if s.ends-with(".0") { s = s.slice(0, s.len() - 2) }
    draw.content(P(86, yp), text(size: 10.5pt, weight: "bold")[#s], anchor: "east")
  }
  draw.content(P(26, 369), rotate(-90deg, reflow: true, text(size: 11.5pt, weight: "bold")[FORCE/WEIGHT × 10#super[-2]]), anchor: "center")

  // 三条理论曲线
  for (k, A) in amp.enumerate() {
    let pts = ()
    for i in range(0, 301) {
      let x = 15.2 * i / 300
      if x > 15 { break }
      pts.push((X(x), Y(A * calc.sin(2 * calc.pi * x / 15.2))))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.6pt)
  }

  // 实验点：每个声级下沿曲线在 x=0.7..13.3 隔约 0.75 取点，加确定性的小偏差
  // 156 dB：空心圆
  for i in range(0, 17) {
    let x = 0.72 + i * 0.76
    if x > 13.6 { break }
    let v = 3.0 * calc.sin(2 * calc.pi * x / 15.2) + 0.10 * calc.sin(i * 1.9)
    draw.circle(P(X(x), Y(v)), radius: 7.5 * u, fill: white, stroke: 1.8pt)
  }
  // 154 dB：半实心（用 ◐ 字符近似）
  for i in range(0, 17) {
    let x = 0.95 + i * 0.76
    if x > 13.7 { break }
    let v = 1.86 * calc.sin(2 * calc.pi * x / 15.2) + 0.06 * calc.sin(i * 1.4)
    draw.circle(P(X(x), Y(v)), radius: 7 * u, fill: white, stroke: 1.6pt)
    draw.line(P(X(x) - 3, Y(v)), P(X(x) + 3, Y(v)), stroke: 1.2pt)
  }
  // 152 dB：实心圆
  for i in range(0, 17) {
    let x = 0.95 + i * 0.76
    if x > 13.7 { break }
    let v = 1.20 * calc.sin(2 * calc.pi * x / 15.2) + 0.05 * calc.sin(i * 1.2)
    draw.circle(P(X(x), Y(v)), radius: 7.5 * u, fill: black, stroke: none)
  }

  // 图例（右上）
  draw.line(P(370, 96), P(415, 96), stroke: 1.8pt)
  draw.content(P(510, 96), text(size: 11.5pt, weight: "bold")[King 理论], anchor: "center")
  draw.circle(P(393, 131), radius: 7.5 * u, fill: white, stroke: 1.8pt)
  draw.content(P(480, 131), text(size: 11.5pt, weight: "bold")[156 dB], anchor: "center")
  draw.circle(P(393, 166), radius: 7.5 * u, fill: white, stroke: 1.8pt)
  draw.line(P(389, 166), P(397, 166), stroke: 1.4pt)
  draw.content(P(480, 166), text(size: 11.5pt, weight: "bold")[154 dB], anchor: "center")
  draw.circle(P(393, 201), radius: 7.5 * u, fill: black, stroke: none)
  draw.content(P(480, 201), text(size: 11.5pt, weight: "bold")[152 dB], anchor: "center")
})
