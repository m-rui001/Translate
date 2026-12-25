// 图 6.5：三种气含率/速度关联式随无量纲距离 z/z_c 的变化（对数横坐标）
// 浅蓝实线 z/(z_c+z)，灰色虚线 (z/2)/(z_c+z/2)，黑色粗实线 1 - ln(1+z/z_c)/(z/z_c)；
// 横轴 z/z_c ∈ [0.1, 1000]（log），纵轴 ε/ε_max ∈ [0, 1]。原图 1518 × 686 px
#set page(width: 15cm, height: 15 * 686 / 1518 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 20pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1518
#let H = 686
#let CW = 15
#let u = CW / W
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#000000")
#let c-lb = rgb("#bcd6ed")
#let c-lg = rgb("#eaeaea")

// 数据映射：x = z/z_c（对数），y = ε/ε_max
#let X(z) = 266 + 293.5 * calc.log(z / 0.1, base: 10)
#let Y(v) = 519 - 452 * v

// 实心箭头（较粗）
#let _arrow(a, b, thickness: 2.6pt, scale: 1.5) = {
  draw.line(a, b, stroke: thickness + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: scale)))
}

#context canvas({
  // 白色满幅底板，固定 bbox
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标框
  draw.rect(P(266, 67), P(1440, 519), stroke: 1.8pt + c-ink)

  // x 轴刻度（向外）：十进制主刻度长 12，次刻度长 6
  for d in range(0, 4) {
    let base = calc.pow(10, -1 + d)
    for m in range(1, 10) {
      let x = X(base * m)
      let len = if m == 1 { 12 } else { 6 }
      draw.line(P(x, 519), P(x, 519 + len), stroke: 1.5pt + c-ink)
    }
  }
  // y 轴刻度（向外）：每 0.1 一格，0.2 的倍数为主刻度
  for k in range(0, 11) {
    let y = Y(k / 10)
    let len = if calc.rem(k, 2) == 0 { 12 } else { 6 }
    draw.line(P(266, y), P(266 - len, y), stroke: 1.5pt + c-ink)
  }

  // ---- 三条曲线（对数等距采样 80 点）----
  let n = 80
  let zs = range(0, n + 1).map(i => 0.1 * calc.pow(10, 4 * i / n))
  // 浅蓝：z/(z_c+z)
  draw.line(..zs.map(z => P(X(z), Y(z / (1 + z)))), stroke: 3.8pt + c-lb)
  // 灰色虚线：(z/2)/(z_c+z/2)
  draw.line(..zs.map(z => P(X(z), Y((z / 2) / (1 + z / 2)))),
    stroke: (paint: c-lg, thickness: 3.6pt, dash: (11pt, 8pt)))
  // 黑色：1 - ln(1+z/z_c)/(z/z_c)
  draw.line(..zs.map(z => {
    let v = if z < 0.11 { 1 - (z - z * z / 2) / z } else { 1 - calc.ln(1 + z) / z }
    P(X(z), Y(v))
  }), stroke: 3.8pt + c-ink)

  // ---- 公式与指示箭头 ----
  draw.content(P(505, 148), text(size: 14pt)[$frac(z, z_c + z)$], anchor: "center")
  _arrow(P(552, 205), P(598, 250), thickness: 2.2pt, scale: 1.3)

  draw.content(P(900, 248), text(size: 14pt)[$frac(z \/ 2, z_c + z \/ 2)$], anchor: "center")
  _arrow(P(830, 300), P(768, 250), thickness: 2.2pt, scale: 1.3)

  draw.content(P(935, 402), text(size: 14pt)[$frac(〈epsilon〉, epsilon_"max") = 1 - frac(ln(1 + z \/ z_c), z \/ z_c)$], anchor: "center")
  _arrow(P(705, 345), P(650, 300), thickness: 2.2pt, scale: 1.3)

  // 轴标签
  draw.content(P(73, 272), text(size: 15pt)[$frac(epsilon, epsilon_"max")$], anchor: "center")
  draw.content(P(860, 610), text(size: 15pt)[$z \/ z_c$], anchor: "center")

  // 刻度数字
  draw.content(P(238, 67), text(size: 14pt)[1.0], anchor: "east")
  draw.content(P(238, 155), text(size: 14pt)[0.8], anchor: "east")
  draw.content(P(238, 245), text(size: 14pt)[0.6], anchor: "east")
  draw.content(P(238, 335), text(size: 14pt)[0.4], anchor: "east")
  draw.content(P(238, 425), text(size: 14pt)[0.2], anchor: "east")
  draw.content(P(238, 519), text(size: 14pt)[0], anchor: "east")

  draw.content(P(266, 575), text(size: 14pt)[0.1], anchor: "center")
  draw.content(P(562, 575), text(size: 14pt)[1], anchor: "center")
  draw.content(P(854, 575), text(size: 14pt)[10], anchor: "center")
  draw.content(P(1147, 575), text(size: 14pt)[100], anchor: "center")
  draw.content(P(1440, 575), text(size: 14pt)[1000], anchor: "center")
})
