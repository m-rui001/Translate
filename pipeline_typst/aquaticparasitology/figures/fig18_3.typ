// =====================================================================
// 图 18.3 —— 五种入侵假说在“原产地—入侵地—后果”三层次上的图解
// 原图：figures/fig18_3.png（1670 × 1247 px）
//   · 五列假说：Enemy release（天敌释放）、Spill-back（回溢）、
//     Dilution effect（稀释效应）、Spill-over（溢出）、Meltdown（崩溃）；
//   · 三行：Native range（原产地）→ Invaded area（入侵地）→ Consequences
//     （群落后果）；
//   · 图元：红色三角形 = 外来宿主种；绿色圆形 = 本地宿主种；
//     红色方块 = 外来转续宿主；绿色方块 = 本地转续宿主；
//     黄色椭圆（带斜杠）= 外来寄生虫种；黄色小圆 = 外来寄生虫；
//     紫色小圆 = 本地寄生虫种；紫色五角星 = 本地寄生虫不能发育；
//     带斜杠的黄色椭圆 = 外来寄生虫不能发育；弧形箭头表示传播/溢出方向。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/cetz:0.5.3": draw as d

#let W = 1670
#let H = 1247
#let u = 14.0 / W
#let S(x) = x * u * 1cm
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: S(32), lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, body, size: S(32), fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor)

#let red = rgb("#e23b2e")
#let green = rgb("#8cc63f")
#let yellow = rgb("#f7d24a")
#let purple = rgb("#7b3fa0")
#let blk(x0, y0, x1, y1) = draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: (paint: black, thickness: S(2.2)))

// 红色三角（入侵宿主）
#let tri(cx, cy, s: 1, fill: red) = {
  let a = 66 * s; let h = 116 * s
  draw.line(P(cx - a, cy + h / 2), P(cx + a, cy + h / 2), P(cx, cy - h / 2), close: true,
            fill: fill, stroke: (paint: black, thickness: S(3)))
}
// 绿色圆（本地宿主）
#let host(cx, cy, r: 62, fill: green) = draw.circle(P(cx, cy), radius: S(r), fill: fill, stroke: (paint: black, thickness: S(3)))
// 方块（转续宿主）
#let sq(cx, cy, s: 48, fill: red) = draw.rect(P(cx - s, cy - s), P(cx + s, cy + s), fill: fill, stroke: (paint: black, thickness: S(3)))
// 黄色椭圆（寄生虫）
#let para(cx, cy, s: 1, ang: 38, slash: false) = {
  // 旋转后的椭圆（用多边形逼近，避免变换栈）
  let a = ang * 1deg
  let ca = calc.cos(a); let sa = calc.sin(a)
  let pts = ()
  for k in range(0, 32) {
    let t = k * 11.25deg
    let x = 24 * s * calc.cos(t); let y = 10 * s * calc.sin(t)
    pts.push(P(cx + x * ca - y * sa, cy + x * sa + y * ca))
  }
  draw.line(..pts, close: true, fill: yellow, stroke: (paint: black, thickness: S(2.4)))
  if slash {
    let x1 = -26 * s; let y1 = -10 * s; let x2 = 26 * s; let y2 = 10 * s
    draw.line(P(cx + x1 * ca - y1 * sa, cy + x1 * sa + y1 * ca), P(cx + x2 * ca - y2 * sa, cy + x2 * sa + y2 * ca),
              stroke: (paint: black, thickness: S(2.6)))
  }
}// 小圆点（寄生虫）
#let dot(cx, cy, r: 13, fill: purple) = draw.circle(P(cx, cy), radius: S(r), fill: fill, stroke: (paint: black, thickness: S(2.4)))
// 五角星（本地寄生虫不能发育）
#let star(cx, cy, r: 12, fill: purple) = {
  let pts = ()
  for i in range(0, 10) {
    let a = (90 + i * 36) * 1deg
    let rr = if calc.rem(i, 2) == 0 { r } else { r * 0.42 }
    pts.push(P(cx + rr * calc.cos(a), cy - rr * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: (paint: black, thickness: S(1.8)))
}
// 弧形箭头（屏幕角：0°=东，-90°=北；从 a0 到 a1）
#let carrow(cx, cy, rx, ry, a0, a1, th: 3) = {
  let n = 20
  let pts = ()
  for i in range(0, n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    pts.push((cx + rx * calc.cos(a), cy - ry * calc.sin(a)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: S(th)))
  let a = a1 * 1deg
  let ex = cx + rx * calc.cos(a); let ey = cy - ry * calc.sin(a)
  let tx = -rx * calc.sin(a); let ty = -ry * calc.cos(a)
  let sgn = if a1 >= a0 { 1 } else { -1 }
  let tl = calc.sqrt(tx * tx + ty * ty)
  let dx = sgn * tx / tl; let dy = sgn * ty / tl
  let hl = 16; let hw = 8
  draw.line(P(ex, ey), P(ex - dx * hl + dy * hw, ey - dy * hl - dx * hw),
            P(ex - dx * hl - dy * hw, ey - dy * hl + dx * hw), close: true, fill: black, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 表头与网格 =====================
  let cols = ("天敌释放", "回溢", "稀释效应", "溢出", "崩溃")
  let cxs = (238, 569, 890, 1210, 1532)
  for i in range(0, 5) { T(cxs.at(i), 34, cols.at(i), size: S(34), weight: "bold") }
  for x in (60, 408, 710, 1027, 1348, 1668) { draw.line(P(x, 0), P(x, 990), stroke: (paint: black, thickness: S(2.4))) }
  for y in (52, 342, 660, 990) { draw.line(P(0, y), P(W, y), stroke: (paint: black, thickness: S(2.4))) }
  T(30, 195, [原生分布区], size: S(32), ang: -90deg, weight: "bold")
  T(30, 500, [入侵区], size: S(32), ang: -90deg, weight: "bold")
  T(30, 825, [后果], size: S(32), ang: -90deg, weight: "bold")

  // ===================== Native range 行 =====================
  // Enemy release：三角内含外来寄生虫
  tri(281, 220); para(270, 216, slash: true)
  // Spill-back：空三角
  tri(562, 220)
  // Dilution effect：空三角
  tri(888, 213)
  // Spill-over：三角 + 外来寄生虫点
  tri(1176, 220); dot(1199, 228, fill: yellow)
  // Meltdown：两个外来转续宿主方块
  sq(1434, 205); para(1434, 205, slash: true)
  sq(1579, 205); para(1579, 205, slash: true)

  // ===================== Invaded area 行 =====================
  // Enemy release
  tri(228, 402); host(266, 546)
  // Spill-back
  tri(569, 410); dot(546, 425)
  host(569, 554); dot(577, 562)
  dot(493, 516); carrow(540, 524, 42, 44, -70, 150)
  dot(653, 493); carrow(640, 490, 40, 42, 90, -30)
  T(462, 512, [1], size: S(30), weight: "bold")
  T(664, 470, [2], size: S(30), weight: "bold")
  // Dilution effect
  tri(888, 417); star(880, 417, r: 14)
  host(880, 562); dot(880, 554)
  dot(820, 524); carrow(850, 530, 44, 46, -60, 150)
  // Spill-over
  tri(1176, 417); dot(1157, 422, fill: yellow)
  host(1176, 562); dot(1179, 565, fill: yellow)
  dot(1093, 524, fill: yellow); carrow(1130, 528, 42, 44, -60, 150)
  // Meltdown
  sq(1503, 402); para(1503, 402, slash: true)
  host(1427, 546); dot(1427, 554, fill: yellow)
  dot(1400, 483, fill: yellow); carrow(1380, 500, 46, 48, 60, -80)
  para(1586, 478, slash: true); carrow(1630, 505, 46, 50, 150, 30)
  sq(1579, 554, fill: green); para(1579, 554, slash: true)

  // ===================== Consequences 行 =====================
  // Enemy release：入侵宿主增多、本地宿主减少
  tri(159, 721, s: 0.62); tri(266, 691, s: 0.62); tri(190, 805, s: 0.62); tri(304, 827, s: 0.62); tri(250, 896, s: 0.62)
  host(266, 736, r: 24); host(334, 767, r: 24); host(182, 873, r: 24); host(250, 918, r: 24)
  // Spill-back：图内各宿主均带本地寄生虫
  tri(478, 736, s: 0.62); dot(478, 736, r: 10)
  tri(622, 751, s: 0.62); dot(622, 751, r: 10)
  tri(562, 873, s: 0.62); dot(562, 873, r: 10)
  host(577, 713, r: 24); dot(565, 701, r: 8); dot(588, 700, r: 8); dot(577, 724, r: 8)
  host(524, 820, r: 24); dot(512, 810, r: 8); dot(535, 807, r: 8); dot(524, 832, r: 8)
  host(653, 858, r: 24); dot(653, 858, r: 10)
  // Dilution effect：入侵宿主体内本地寄生虫不能发育
  tri(805, 706, s: 0.62); star(805, 706, r: 12)
  tri(911, 774, s: 0.62); star(911, 774, r: 12)
  tri(972, 865, s: 0.62); star(972, 865, r: 12)
  host(820, 774, r: 24); host(972, 729, r: 24)
  host(827, 873, r: 24); dot(827, 873, r: 10)
  // Spill-over：外来寄生虫溢出到本地宿主
  tri(1116, 782, s: 0.62); dot(1116, 782, r: 10, fill: yellow)
  tri(1260, 805, s: 0.62); dot(1260, 805, r: 10, fill: yellow)
  tri(1298, 880, s: 0.62); dot(1298, 880, r: 10, fill: yellow)
  host(1184, 698, r: 24); dot(1184, 698, r: 10, fill: yellow)
  host(1184, 873, r: 24); dot(1184, 873, r: 10, fill: yellow)
  host(1260, 774, r: 24); dot(1260, 774, r: 10, fill: yellow)
  // Meltdown：外来与本地宿主、寄生虫全群落混杂
  host(1434, 700, r: 24); dot(1434, 700, r: 10, fill: yellow)
  host(1600, 720, r: 24); dot(1600, 720, r: 10, fill: yellow)
  sq(1434, 752, s: 28, fill: green); para(1434, 752, s: 0.55, slash: true)
  sq(1586, 900, s: 28, fill: green); para(1586, 900, s: 0.55, slash: true)
  sq(1390, 850, s: 28); para(1390, 850, s: 0.55, slash: true)
  sq(1518, 770, s: 28); para(1518, 770, s: 0.55, slash: true)
  sq(1600, 845, s: 28); para(1600, 845, s: 0.55, slash: true)

  // ===================== 图例 =====================
  tri(50, 1080, s: 0.8)
  T(120, 1056, [入侵宿主], size: S(30), anchor: "west", weight: "bold")
  T(120, 1094, [物种], size: S(30), anchor: "west", weight: "bold")
  sq(50, 1198, s: 40)
  T(120, 1178, [入侵转续], size: S(30), anchor: "west", weight: "bold")
  T(120, 1216, [宿主], size: S(30), anchor: "west", weight: "bold")
  para(400, 1065, s: 1.3, slash: true)
  T(455, 1056, [入侵寄生虫], size: S(30), anchor: "west", weight: "bold")
  T(455, 1094, [物种], size: S(30), anchor: "west", weight: "bold")
  para(400, 1188, s: 1.3, slash: true)
  T(455, 1178, [入侵寄生虫], size: S(30), anchor: "west", weight: "bold")
  T(455, 1216, [不能发育], size: S(30), anchor: "west", weight: "bold")
  host(740, 1075, r: 28)
  T(785, 1056, [本地宿主], size: S(30), anchor: "west", weight: "bold")
  T(785, 1094, [物种], size: S(30), anchor: "west", weight: "bold")
  sq(740, 1195, s: 26, fill: green)
  dot(990, 1075, r: 15, fill: purple)
  T(1025, 1056, [本地], size: S(30), anchor: "west", weight: "bold")
  T(1025, 1094, [寄生虫种], size: S(30), anchor: "west", weight: "bold")
  star(1360, 1080, r: 24)
  T(1400, 1060, [本地寄生虫], size: S(30), anchor: "west", weight: "bold")
  T(1400, 1098, [不能发育], size: S(30), anchor: "west", weight: "bold")
})
