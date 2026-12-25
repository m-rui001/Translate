// =====================================================================
// 图 16.9 —— 感染对食物网资源摄入/利用及宿主同位素生态位的影响示意（宽幅版）
// 原图：figures/fig16_9.png（1670 × 960 px），三列面板 a–c：
//   a No effect of infections；b Altered resource intake (but same use)；
//   c Altered resource use (but same intake)。
// 每列：上方 Trophic position/level 轴 + 感染鱼（红身黄尾）与未感染鱼
// （青绿身）+ C、P 节点与红色向下粗箭头；下方 L 形同位素空间
// （纵轴 δ¹⁵N，横轴 δ¹³C）+ 鱼图标 + C、P 标记。
// 左侧两段说明文字；左下角 infected / uninfected 鱼图例。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 960
#let u = 14.0 / W
#let S(x) = x * u * 1cm
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: S(32), lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, body, size: S(32), fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor)

// 平滑闭合轮廓（Catmull-Rom → 三次贝塞尔）
#let blob(pts) = {
  let n = pts.len()
  let cmds = (("M", P(pts.at(0).at(0), pts.at(0).at(1))),)
  for i in range(0, n) {
    let p0 = pts.at(calc.rem(i - 1 + n, n))
    let p1 = pts.at(i)
    let p2 = pts.at(calc.rem(i + 1, n))
    let p3 = pts.at(calc.rem(i + 2, n))
    let c1 = (p1.at(0) + (p2.at(0) - p0.at(0)) / 6, p1.at(1) + (p2.at(1) - p0.at(1)) / 6)
    let c2 = (p2.at(0) - (p3.at(0) - p1.at(0)) / 6, p2.at(1) - (p3.at(1) - p1.at(1)) / 6)
    cmds.push(("C", P(c1.at(0), c1.at(1)), P(c2.at(0), c2.at(1)), P(p2.at(0), p2.at(1))))
  }
  cmds.push(("Z",))
  cmds
}
#let shape(pts, fill: none, stroke: none) = draw.svg-path(..blob(pts), fill: fill, stroke: stroke)

// 卡通鱼：cx, cy 为鱼体中心；s 为缩放；red=true 为感染型（红身黄尾），否则未感染型（青绿）
#let fish(cx, cy, s: 1.0, red: true) = {
  let body = rgb("#e2635c")
  let head = rgb("#cdb14a")
  let tail = rgb("#cdb14a")
  let finc = rgb("#cdb14a")
  if not red {
    body = rgb("#4bbfb5")
    head = rgb("#cfe9e3")
    tail = rgb("#4bbfb5")
    finc = rgb("#4bbfb5")
  }
  let a(pts) = pts.map(p => (cx + p.at(0) * s, cy + p.at(1) * s))
  draw.line(..a(((-8, -16), (-2, -27), (-24, -17))).map(p => P(p.at(0), p.at(1))), close: true, fill: finc, stroke: (paint: black, thickness: S(2.6 * s)))
  draw.line(..a(((-4, 16), (-10, 27), (-22, 15))).map(p => P(p.at(0), p.at(1))), close: true, fill: finc, stroke: (paint: black, thickness: S(2.6 * s)))
  let tl = a(((-34, 0), (-50, -14), (-53, -2), (-51, 12), (-36, 4), (-30, 0)))
  draw.line(..tl.map(p => P(p.at(0), p.at(1))), fill: tail, stroke: (paint: black, thickness: S(2.8 * s)))
  let bd = a(((44, 2), (34, -10), (16, -17), (-6, -18), (-24, -12), (-34, -6), (-36, 2), (-34, 8), (-24, 12), (-6, 18), (16, 17), (34, 10)))
  shape(bd, fill: body, stroke: (paint: black, thickness: S(3 * s)))
  let hd = a(((46, 2), (34, -10), (26, -14), (24, -4), (24, 6), (26, 14), (34, 10)))
  shape(hd, fill: head, stroke: none)
  draw.line(..a(((34, -10), (46, 2), (34, 10))).map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: S(3 * s)))
  draw.line(P(cx + 12 * s, cy - 14 * s), P(cx + 19 * s, cy), P(cx + 12 * s, cy + 14 * s), stroke: (paint: black, thickness: S(2.4 * s)))
  draw.line(..a(((4, 4), (14, 12), (-2, 14))).map(p => P(p.at(0), p.at(1))), close: true, fill: finc, stroke: (paint: black, thickness: S(2.2 * s)))
  draw.circle(P(cx + 32 * s, cy - 4 * s), radius: S(4.2 * s), fill: white, stroke: (paint: black, thickness: S(2 * s)))
  draw.circle(P(cx + 33 * s, cy - 4 * s), radius: S(2.2 * s), fill: black, stroke: none)
}

// 营养级竖轴（带向上空心三角箭头）
#let taxis(x) = {
  draw.line(P(x, 206), P(x, 486), stroke: (paint: black, thickness: S(4.5)))
  draw.line(P(x, 172), P(x - 11, 206), P(x + 11, 206), close: true, fill: white, stroke: (paint: black, thickness: S(3.6)))
}
// 红色向下粗箭头
#let red-arrow(cx, y0) = {
  draw.rect(P(cx - 11, y0), P(cx + 11, y0 + 28), fill: rgb("#e0605a"), stroke: none)
  draw.line(P(cx - 20, y0 + 28), P(cx + 20, y0 + 28), P(cx, y0 + 48), close: true, fill: rgb("#e0605a"), stroke: none)
}
// 同位素空间 L 形轴
#let iso-axis(x, xend) = {
  draw.line(P(x, 557), P(x, 907), stroke: (paint: black, thickness: S(4.5)))
  draw.line(P(x, 905), P(xend, 905), stroke: (paint: black, thickness: S(4.5)))
  T(x - 36, 726, [δ¹⁵N], size: S(40), ang: -90deg, weight: "bold")
  T(x + 180, 936, [δ¹³C], size: S(40), weight: "bold")
}
#let link(x0, y0, x1, y1) = draw.line(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: S(4.2)))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 左侧说明文字 =====================
  T(4, 140, [感染对食物网中], size: S(31), anchor: "west")
  T(4, 173, [资源摄入或利用], size: S(31), anchor: "west")
  T(4, 206, [的影响], size: S(31), anchor: "west")
  T(4, 540, [对感染宿主同位素], size: S(31), anchor: "west")
  T(4, 573, [生态位的可能影响], size: S(31), anchor: "west")

  // 左下角图例
  fish(74, 791, s: 1.56, red: true)
  T(160, 788, [感染], size: S(32), anchor: "west", weight: "bold")
  fish(74, 879, s: 1.56, red: false)
  T(160, 876, [未感染], size: S(32), anchor: "west", weight: "bold")

  // ===================== a：No effect of infections =====================
  T(330, 34, [a], size: S(38), anchor: "west", weight: "bold")
  T(385, 38, [感染无影响], size: S(30), anchor: "west", weight: "bold")
  taxis(356)
  T(312, 340, [营养位置/层级], size: S(30), ang: -90deg, weight: "bold")
  fish(492, 166, s: 1.25, red: true)
  fish(643, 167, s: 1.25, red: false)
  link(500, 208, 545, 252)
  link(632, 208, 568, 252)
  T(556, 282, [C], size: S(38), weight: "bold")
  link(556, 316, 556, 372)
  T(556, 398, [P], size: S(38), weight: "bold")
  red-arrow(561, 427)
  T(556, 528, [同位素生态位相同], size: S(30), weight: "bold")
  iso-axis(356, 757)
  fish(588, 640, s: 1.58, red: true)
  fish(583, 634, s: 1.58, red: false)
  T(548, 754, [C], size: S(38), weight: "bold")
  T(502, 822, [P], size: S(38), weight: "bold")

  // ===================== b：Altered resource intake =====================
  T(776, 34, [b], size: S(38), anchor: "west", weight: "bold")
  T(1040, 40, [资源摄入改变], size: S(30), weight: "bold")
  T(1040, 78, [（利用方式不变）], size: S(30), weight: "bold")
  taxis(811)
  fish(964, 215, s: 1.25, red: true)
  fish(1078, 170, s: 1.25, red: false)
  link(990, 252, 1022, 300)
  link(940, 248, 990, 404)
  link(1075, 210, 1048, 298)
  T(1036, 328, [C], size: S(38), weight: "bold")
  link(1036, 360, 1012, 398)
  T(1010, 410, [P], size: S(38), weight: "bold")
  red-arrow(1034, 427)
  T(1036, 540, [感染宿主同位素], size: S(30), weight: "bold")
  T(1036, 576, [生态位偏移], size: S(30), weight: "bold")
  iso-axis(811, 1211)
  fish(1029, 622, s: 1.58, red: false)
  fish(968, 686, s: 1.58, red: true)
  T(895, 762, [C], size: S(38), weight: "bold")
  T(850, 828, [P], size: S(38), weight: "bold")

  // ===================== c：Altered resource use =====================
  T(1246, 34, [c], size: S(38), anchor: "west", weight: "bold")
  T(1484, 40, [资源利用改变], size: S(30), weight: "bold")
  T(1484, 78, [（摄入量不变）], size: S(30), weight: "bold")
  taxis(1266)
  fish(1403, 166, s: 1.25, red: true)
  fish(1554, 167, s: 1.25, red: false)
  link(1410, 208, 1484, 258)
  link(1544, 208, 1512, 258)
  T(1496, 290, [C], size: S(38), weight: "bold")
  link(1496, 322, 1496, 390)
  T(1502, 400, [P], size: S(38), weight: "bold")
  red-arrow(1473, 427)
  T(1496, 540, [感染宿主同位素], size: S(30), weight: "bold")
  T(1496, 576, [生态位偏移], size: S(30), weight: "bold")
  iso-axis(1266, 1665)
  fish(1528, 644, s: 1.58, red: false)
  fish(1531, 695, s: 1.58, red: true)
  T(1432, 764, [C], size: S(38), weight: "bold")
  T(1398, 828, [P], size: S(38), weight: "bold")
})
