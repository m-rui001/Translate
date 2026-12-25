// =====================================================================
// 图 16.7 —— 鱼类寄生虫（parasite）与宿主组织/饵料来源的 δ¹³C–δ¹⁵N 双同位素图
// 原图：figures/fig16_7.png（1250 × 909 px）
//   · 横轴（底部）δ¹³C ‰，刻度 −24、−22、−20、−18（向右升高）；
//     纵轴（右侧）δ¹⁵N ‰，刻度 0、6、8、10、12（向上升高；0 与 6 之间
//     为压缩刻度，按原图刻度位置保留）。
//   · 图中 18 个带双向误差棒（水平 ±55 px、垂直 ±35 px，灰线）的标记：
//     黑色方块 Mu、B、S、F；黑色五边形（左下营养级基线）；
//     蓝色圆点 L2、L3、L4、L5（幼虫/未感染组）；
//     绿色圆点 Met；黄色菱形/五角星 A；红色菱形/五角星 SA6、SA7、SA8
//     （感染组）。每个标记旁有原图缩写标签。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 909
#let u = 12.0 / W
#let S(x) = x * u * 1cm
#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: S(28), lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, body, size: S(28), fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor)

// 五角星（外半径 r，内半径 0.42r）
#let star(x, y, r, fill) = {
  let pts = ()
  for k in range(0, 10) {
    let ang = -90deg + k * 36deg
    let rr = if calc.rem(k, 2) == 0 { r } else { r * 0.42 }
    pts.push(P(x + rr * calc.cos(ang), y + rr * calc.sin(ang)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: none)
}
#let diamond(x, y, r, fill) = draw.line(P(x, y - r), P(x + r, y), P(x, y + r), P(x - r, y), close: true, fill: fill, stroke: none)
#let pentagon(x, y, r, fill) = {
  let pts = ()
  for k in range(0, 5) { pts.push(P(x + r * calc.cos((-90deg) + k * 72deg), y + r * calc.sin((-90deg) + k * 72deg))) }
  draw.line(..pts, close: true, fill: fill, stroke: none)
}
// 双向误差棒（±55 px 水平、±35 px 垂直，带端帽）
#let errbar(x, y) = {
  let c = rgb("#4a4a4a")
  draw.line(P(x - 55, y), P(x + 55, y), stroke: (paint: c, thickness: S(2.2)))
  draw.line(P(x - 55, y - 8), P(x - 55, y + 8), stroke: (paint: c, thickness: S(2.6)))
  draw.line(P(x + 55, y - 8), P(x + 55, y + 8), stroke: (paint: c, thickness: S(2.6)))
  draw.line(P(x, y - 35), P(x, y + 35), stroke: (paint: c, thickness: S(2.2)))
  draw.line(P(x - 8, y - 35), P(x + 8, y - 35), stroke: (paint: c, thickness: S(2.6)))
  draw.line(P(x - 8, y + 35), P(x + 8, y + 35), stroke: (paint: c, thickness: S(2.6)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 坐标轴（底部 + 右侧） =====================
  draw.line(P(4, 833), P(1214, 833), stroke: (paint: black, thickness: S(5)))
  draw.line(P(1248, 833), P(1216, 820), P(1216, 846), close: true, fill: white, stroke: (paint: black, thickness: S(4)))
  draw.line(P(1161, 834), P(1161, 36), stroke: (paint: black, thickness: S(5)))
  draw.line(P(1161, 10), P(1151, 36), P(1171, 36), close: true, fill: white, stroke: (paint: black, thickness: S(4)))

  // 底部 x 轴刻度与标签
  for (x, lab) in ((45, "-24"), (363, "-22"), (681, "-20"), (1002, "-18")) {
    draw.line(P(x, 833), P(x, 852), stroke: (paint: black, thickness: S(4)))
    T(x, 866, lab, size: S(32), weight: "bold")
  }
  T(600, 886, [δ¹³C ‰], size: S(42), weight: "bold")

  // 右侧 y 轴刻度与标签（0、6、8、10、12）
  for (y, lab) in ((832, "0"), (648, "6"), (464, "8"), (279, "10"), (94, "12")) {
    draw.line(P(1161, y), P(1180, y), stroke: (paint: black, thickness: S(4)))
    if lab == "0" {
      draw.rect(P(1178, 810), P(1208, 855), fill: white, stroke: none)
      T(1193, y, lab, size: S(32), weight: "bold")
    } else {
      T(1192, y, lab, size: S(32), anchor: "west", weight: "bold")
    }
  }
  T(1215, 352, [δ¹⁵N ‰], size: S(46), ang: -90deg, weight: "bold")

  // ===================== 误差棒 + 标记 + 标签 =====================
  // 全部标记位置（原图像素坐标）
  // 黑色方块：Mu、B、S、F
  errbar(501, 264); draw.rect(P(491, 254), P(511, 274), fill: black, stroke: none); T(523, 275, [Mu], size: S(24), anchor: "west", weight: "bold")
  errbar(449, 417); draw.rect(P(439, 407), P(459, 427), fill: black, stroke: none); T(438, 399, [B], size: S(24), weight: "bold")
  errbar(666, 311); draw.rect(P(656, 301), P(676, 321), fill: black, stroke: none); T(646, 299, [S], size: S(24), anchor: "east", weight: "bold")
  errbar(876, 284); draw.rect(P(866, 274), P(886, 294), fill: black, stroke: none); T(876, 262, [F], size: S(24), weight: "bold")
  // 黑色五边形（左下）
  errbar(130, 737); pentagon(130, 737, 14, black)

  // 蓝色圆点：L2–L5（幼虫组）
  let blue = rgb("#4550a8")
  errbar(300, 351); draw.circle(P(300, 351), radius: S(10), fill: blue, stroke: none); T(278, 362, [L2], size: S(24), anchor: "east", weight: "bold")
  errbar(365, 255); draw.circle(P(365, 255), radius: S(10), fill: blue, stroke: none); T(343, 250, [L3], size: S(24), anchor: "east", weight: "bold")
  errbar(445, 246); draw.circle(P(445, 246), radius: S(10), fill: blue, stroke: none); T(425, 258, [L4], size: S(24), anchor: "east", weight: "bold")
  errbar(429, 201); draw.circle(P(429, 201), radius: S(10), fill: blue, stroke: none); T(407, 213, [L5], size: S(24), anchor: "east", weight: "bold")

  // 绿色圆点：Met
  errbar(370, 303); draw.circle(P(370, 303), radius: S(10), fill: rgb("#73c311"), stroke: none); T(350, 294, [Met], size: S(24), anchor: "east", weight: "bold")

  // 黄色：A（菱形与五角星）
  let yellow = rgb("#f2e021")
  errbar(468, 46); diamond(468, 46, 12, yellow); T(446, 46, [A], size: S(24), anchor: "east", weight: "bold")
  errbar(557, 38); star(557, 38, 16, yellow); T(535, 38, [A], size: S(24), anchor: "east", weight: "bold")

  // 红色：SA6、SA7、SA8（菱形与五角星）
  let red = rgb("#da2f1e")
  errbar(497, 134); diamond(497, 134, 13, red); T(467, 123, [SA7], size: S(24), anchor: "east", weight: "bold")
  errbar(552, 116); star(552, 116, 17, red); T(576, 112, [SA7], size: S(24), anchor: "west", weight: "bold")
  errbar(513, 171); star(513, 171, 17, red); T(535, 162, [SA6], size: S(24), anchor: "west", weight: "bold")
  errbar(478, 207); diamond(478, 207, 13, red); T(453, 194, [SA6], size: S(24), anchor: "east", weight: "bold")
  errbar(488, 217); diamond(488, 217, 13, red); T(508, 216, [SA8], size: S(24), anchor: "west", weight: "bold")
  errbar(483, 233); star(483, 233, 17, red); T(508, 238, [SA8], size: S(24), anchor: "west", weight: "bold")
})
