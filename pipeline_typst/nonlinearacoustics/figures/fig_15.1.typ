// =====================================================================
// 图 15.1 —— 生物组织的 B/A 随含水量（Water Content %）的变化
// 原图：figures/fig_15.1.png（708×546 px）
//   纵轴 B/A（5–11），横轴 Water Content (%)（0–100）
//   直线连接 (0,10.9) 与 (100,5.1)；椭圆标注 Fatty Tissue 与高含水组织；
//   另标 Blood（约 82%, 6.1）与 Water（100%, 5.15）
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 708
#let H = 546
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)

// 绘图区：x∈[0,100] → px 118..585；y∈[5,11] → px 488..32
#let X(w) = 118 + (585 - 118) * w / 100
#let Y(b) = 488 - (488 - 32) * (b - 5) / 6

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 外框
  draw.rect(P(118, 32), P(585, 488), stroke: 1.4pt)

  // 横轴刻度 0,20,...,100
  for i in range(0, 6) {
    let w = i * 20
    draw.line(P(X(w), 488), P(X(w), 502), stroke: 1.2pt)
    draw.content(P(X(w), 524), text(size: 11pt)[#w], anchor: "center")
  }
  draw.content(P(351, 556), text(size: 12pt, weight: "bold")[含水量（%）], anchor: "center")
  // 纵轴刻度 5..11（每 1 大刻度、每 0.5 小刻度）
  for i in range(0, 13) {
    let b = 5 + i * 0.5
    let yp = Y(b)
    draw.line(P(118, yp), P(if calc.rem(i, 2) == 0 { 132 } else { 125 }, yp), stroke: 1.1pt)
    if calc.rem(i, 2) == 0 {
      draw.content(P(108, yp), text(size: 11pt)[#(5 + i / 2)], anchor: "east")
    }
  }
  draw.content(P(44, 260), rotate(-90deg, reflow: true, text(size: 12pt, weight: "bold")[B/A]), anchor: "center")

  // 主直线：(0,10.9) → (100,5.1)
  draw.line(P(X(0), Y(10.9)), P(X(100), Y(5.1)), stroke: 1.7pt)

  // Fatty Tissue 椭圆（左上，手绘椭圆）
  let ell1 = ()
  let ell2 = ()
  for i in range(0, 61) {
    let th = 2 * calc.pi * i / 60
    ell1.push((X(10) + 82 * calc.cos(th), Y(10.75) + 44 * calc.sin(th)))
    ell2.push((X(73) + 66 * calc.cos(th), Y(6.85) + 44 * calc.sin(th)))
  }
  // 白底遮住先前圆（仅覆盖圆内）
  draw.circle(P(X(10), Y(10.75)), radius: 0.9, fill: white, stroke: none)
  draw.line(..ell1.map(p => P(p.at(0), p.at(1))), close: true, stroke: 1.6pt)
  draw.line(..ell2.map(p => P(p.at(0), p.at(1))), close: true, stroke: 1.6pt)

  // 文字标注
  draw.content(P(245, 55), text(size: 11.5pt)[脂肪组织], anchor: "center")
  draw.content(P(352, 322), text(size: 11.5pt)[高含水], anchor: "center")
  draw.content(P(352, 346), text(size: 11.5pt)[含量], anchor: "center")
  draw.content(P(352, 370), text(size: 11.5pt)[组织], anchor: "center")
  draw.content(P(352, 394), text(size: 11.5pt)[如肝], anchor: "center")

  // Blood 小圆点（82%, 6.1）与 Water 点（100%, 5.15）
  draw.circle(P(X(82), Y(6.1)), radius: 5.5 * u, fill: white, stroke: 1.6pt)
  draw.content(P(X(82) - 20, Y(6.1) + 28), text(size: 11.5pt)[血液], anchor: "center")
  draw.circle(P(X(100), Y(5.15)), radius: 5 * u, fill: white, stroke: 1.6pt)
  draw.content(P(X(100) + 16, Y(5.15) - 4), text(size: 11.5pt)[水], anchor: "west")
})
