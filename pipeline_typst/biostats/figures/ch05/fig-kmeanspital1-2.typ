// 螺旋点集上的 K-means 聚类结果（红/蓝簇与右侧少量绿色点，手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 9cm, height: 10cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 9.0 / 560
#let X(v) = 280 + v * 150
#let Y(v) = 420 - v * 150
#context canvas({
  bg(u, 560, 560)
  rect(u, 110, 20, 530, 470, fill: white, stroke: 1.2pt + black)
  for v in (-1.0, -0.5, 0.0, 0.5, 1.0) {
    txt(u, X(v), 510, if v == 0 { "0.0" } else { str(v) }, size: 12pt)
    txt(u, 102, Y(v), if v == 0 { "0.0" } else { str(v) }, size: 12pt, anchor: "east")
  }
  txt(u, 330, 546, "spirals[,1]", size: 14pt)
  txtr(u, 30, 250, "spirals[,2]", size: 14pt)
  // 双螺旋点，按区域分配红/蓝（与 k-means 结果一致的分段着色）
  let red = rgb("#E41A1C"); let blue = rgb("#2A4BD7"); let green = rgb("#4DAF4A")
  for k in range(0, 520) {
    let t = k / 520 * 4.2 * calc.pi
    let r = 0.11 + 0.235 * t
    let a = t + (if k >= 260 { 1 } else { 0 }) * 0
    let x = r * calc.cos(t + (if k < 130 { 0 } else if k < 260 { 0 } else if k < 390 { 1 } else { 1 }) * calc.pi) + 0.06 * calc.sin(k * 1.7)
    let y = r * calc.sin(t + (if k < 130 { 0 } else if k < 260 { 0 } else if k < 390 { 1 } else { 1 }) * calc.pi)
    if r < 1.45 {
      // 红色为外臂与部分内臂，蓝色为其余
      let is-red = if r < 0.4 { false } else if r < 0.75 { calc.rem(k, 3) == 0 } else if r < 1.05 { calc.rem(k, 2) == 1 } else { false }
      draw.circle(P(u, X(x), Y(y)), radius: 3.4 * u, fill: white, stroke: 1.1pt + (if is-red { red } else { blue }))
    }
  }
  // 右侧少量绿色点（第三簇）
  for k in range(8) { draw.circle(P(u, X(1.28), Y(-0.42 + k * 0.085)), radius: 3.4 * u, fill: white, stroke: 1.1pt + green) }
})
