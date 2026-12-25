// =====================================================================
// 图 6.3 —— 不同分次剂量下 TCP 与 NTCP_late 随分次数的变化
// 原图：fig_6.3.png（617×506 px）
// 纯 CeTZ 手绘：坐标轴、三组实线 TCP 曲线与虚线 NTCP 曲线、
// 30/35/40 次处黑/红/蓝圆点、TCP 与 NTCP 绿箭头及标签。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 617
#let H = 506
#let wcm = 12.5
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 9pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

#let X(n) = 72 + (n - 15) / 25 * 508
#let Y(v) = 438 - v * 410

// 用分段线性折线近似 S 形曲线
#let curve(pts, color, dash: none, thick: 2pt) = {
  for i in range(pts.len() - 1) {
    let (n1, v1) = pts.at(i)
    let (n2, v2) = pts.at(i + 1)
    draw.line(P(X(n1), Y(v1)), P(X(n2), Y(v2)), stroke: (paint: color, thickness: thick, dash: dash))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 网格与坐标轴
  for v in (0.2, 0.4, 0.6, 0.8, 1.0) {
    draw.line(P(72, Y(v)), P(580, Y(v)), stroke: (paint: rgb("#e4e4e4"), thickness: 0.6pt))
  }
  for n in (15, 20, 25, 30, 35, 40) {
    draw.line(P(X(n), 28), P(X(n), 455), stroke: (paint: rgb("#e4e4e4"), thickness: 0.6pt))
    draw.line(P(X(n), 438), P(X(n), 444), stroke: 1pt)
    T(X(n), 458, str(n), size: 10pt)
  }
  for v in (0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    draw.line(P(66, Y(v)), P(72, Y(v)), stroke: 1pt)
    T(60, Y(v), if v == 0 { "0.0" } else if v == 1.0 { "1.0" } else { "0." + str(calc.round(v * 10)) }, size: 10pt, anchor: "east")
  }
  draw.line(P(72, 28), P(72, 438), stroke: 1pt)
  draw.line(P(72, 438), P(588, 438), stroke: 1pt)
  draw.content(P(28, 232), text(size: 11pt, rotate(-90deg, reflow: true)[TCP 或 NTCP#sub[late]]), anchor: "center")
  T(330, 490, [分次数], size: 11pt)

  // TCP 实线
  let black = ((16, 0.01), (17.5, 0.05), (19, 0.38), (21, 0.80), (22, 0.85), (30, 0.89))
  let red = ((21.5, 0), (23, 0.05), (24.5, 0.38), (26, 0.78), (27.5, 0.83), (35, 0.83))
  let blue = ((24, 0), (26, 0.06), (27.5, 0.35), (29, 0.70), (30, 0.80), (40, 0.80))
  curve(black, rgb("#111111"))
  curve(red, rgb("#d02a3a"))
  curve(blue, rgb("#2a7ab5"))
  // 圆点
  draw.circle(P(X(30), Y(0.89)), radius: 5 * u, fill: rgb("#111111"), stroke: none)
  draw.circle(P(X(35), Y(0.83)), radius: 5 * u, fill: rgb("#d02a3a"), stroke: none)
  draw.circle(P(X(40), Y(0.80)), radius: 5 * u, fill: rgb("#2a7ab5"), stroke: none)

  // NTCP 虚线
  let nb = ((20.5, 0), (24, 0.02), (26, 0.08), (28, 0.20), (30, 0.375))
  let nr = ((26, 0), (29, 0.02), (31.5, 0.05), (33.5, 0.09), (35, 0.13))
  let nbl = ((30, 0), (34, 0.02), (36.5, 0.05), (38.5, 0.09), (40, 0.12))
  curve(nb, rgb("#111111"), dash: (5pt, 3pt))
  curve(nr, rgb("#d02a3a"), dash: (5pt, 3pt))
  curve(nbl, rgb("#2a7ab5"), dash: (5pt, 3pt))
  draw.circle(P(X(30), Y(0.375)), radius: 5 * u, fill: rgb("#111111"), stroke: none)
  draw.circle(P(X(35), Y(0.13)), radius: 5 * u, fill: rgb("#d02a3a"), stroke: none)
  draw.circle(P(X(40), Y(0.12)), radius: 5 * u, fill: rgb("#2a7ab5"), stroke: none)

  // 标签
  T(300, 46, [2.4 Gy/次], size: 10pt, fill: rgb("#111111"), weight: "bold")
  T(455, 62, [2 Gy/次], size: 10pt, fill: rgb("#d02a3a"), weight: "bold")
  T(550, 52, [1.8 Gy/次], size: 10pt, fill: rgb("#2a7ab5"), weight: "bold")
  T(392, 386, [2.4 Gy/次], size: 10pt, fill: rgb("#111111"), weight: "bold")
  T(445, 410, [2 Gy/次], size: 10pt, fill: rgb("#d02a3a"), weight: "bold")
  T(522, 402, [1.8 Gy/次], size: 10pt, fill: rgb("#2a7ab5"), weight: "bold")

  // TCP 绿色双向箭头（0.51 高度）
  draw.line(P(X(20), Y(0.51)), P(X(28), Y(0.51)), stroke: (paint: rgb("#3aa06a"), thickness: 2pt))
  draw.line(P(X(20), Y(0.51)), P(X(20) + 8, Y(0.51) + 7), stroke: 2pt)
  draw.line(P(X(20), Y(0.51)), P(X(20) + 8, Y(0.51) - 7), stroke: 2pt)
  draw.line(P(X(28), Y(0.51)), P(X(28) - 8, Y(0.51) + 7), stroke: 2pt)
  draw.line(P(X(28), Y(0.51)), P(X(28) - 8, Y(0.51) - 7), stroke: 2pt)
  T(X(24), Y(0.51), [TCP], size: 10.5pt, fill: rgb("#3aa06a"), weight: "bold")

  // NTCP 绿色双向箭头（0.25 高度）
  draw.line(P(X(31), Y(0.25)), P(X(40), Y(0.25)), stroke: (paint: rgb("#3aa06a"), thickness: 2pt))
  draw.line(P(X(31), Y(0.25)), P(X(31) + 8, Y(0.25) - 7), stroke: 2pt)
  draw.line(P(X(31), Y(0.25)), P(X(31) + 8, Y(0.25) + 7), stroke: 2pt)
  draw.line(P(X(40), Y(0.25)), P(X(40) - 8, Y(0.25) - 7), stroke: 2pt)
  draw.line(P(X(40), Y(0.25)), P(X(40) - 8, Y(0.25) + 7), stroke: 2pt)
  T(X(35.5), Y(0.25), [NTCP#sub[late]], size: 10.5pt, fill: rgb("#3aa06a"), weight: "bold")

  // 底部蓝色短刻度
  for n in range(15, 41) {
    let x = X(n)
    if calc.rem(n, 1) == 0 {
      draw.line(P(x, 438), P(x, 444), stroke: (paint: rgb("#2a7ab5"), thickness: 1.4pt))
    }
  }
})
