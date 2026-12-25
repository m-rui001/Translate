// 相关系数 / 协方差示意：5 个散点面板（相关从 +1 到 -1）。原图 3264×960。
#set page(width: 14cm, height: 4.118cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14.0 / 3264
#let P(x, y) = (x * u, -y * u)

// 确定性伪随机函数（正弦哈希），手写生成散点，非图像描摹
#let frac(x) = x - calc.floor(x)

#let panel(x0, x1, y0, y1, title, r, cov, kind) = {
  draw.rect(P(x0, y0), P(x1, y1), stroke: 0.7pt + black)
  draw.content(P((x0 + x1) / 2, y0 - 30), text(size: 4.6pt)[#title], anchor: "center")
  let cx = (x0 + x1) / 2
  let cy = (y0 + y1) / 2
  let rx = (x1 - x0) * 0.40
  let ry = (y1 - y0) * 0.40
  // 用固定种子产生 60 个点；线性/反相关程度按 kind 调节
  for i in range(60) {
    let a = frac(calc.sin(i * 12.9898 + kind * 78.233) * 43758.5453) - 0.5
    let b = frac(calc.sin(i * 39.3467 + kind * 11.135) * 24634.6345) - 0.5
    let x = a
    let y = if kind == 1 { a + b * 0.06 }
      else if kind == 2 { a * 0.75 + b * 0.55 }
      else if kind == 3 { b }
      else if kind == 4 { a * 0.75 - b * 0.55 }
      else { -a + b * 0.06 }
    let px = cx + x * rx * 2
    let py = cy - y * ry * 2
    draw.circle(P(px, py), radius: 3.0 * u, fill: rgb("#4f7fe0"), stroke: none)
  }
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(3264, 960), fill: white, stroke: none)
  let panels = (
    (60, 600, 70, 690, "R² = 1  r = 1  Cov = 1973.571", 1, 1973.571),
    (680, 1270, 70, 690, "R² = 0.8  r = 0.9  Cov = 1935.301", 2, 1935.301),
    (1350, 1930, 70, 690, "R² = 0  r = -0.04  Cov = -38.26937", 3, -38.26937),
    (2020, 2600, 70, 690, "R² = 0.82  r = -0.9  Cov = -2011.84", 4, -2011.84),
    (2700, 3200, 70, 690, "R² = 1  r = -1  Cov = -1973.571", 5, -1973.571),
  )
  for (i, p) in panels.enumerate() {
    panel(p.at(0), p.at(1), p.at(2), p.at(3), p.at(4), p.at(5), p.at(6), i + 1)
  }
})
