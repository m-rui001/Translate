// =====================================================================
// 图 20.2 —— 污染物在环境—生物体内的暴露、毒代动力学与毒效动力学框架
// 原图：figures/fig20_2.png（1670 × 1177 px）
//   · 顶部“Parasites”标题与扁形动物（寄生虫）插图，三支青绿粗箭头分别
//     指向 Exposure (a)（暴露：环境中生物可利用的污染物）、
//     Toxicokinetics (b)（毒代动力学：吸收、代谢、分布、排泄）、
//     Toxicodynamics (c)（毒效动力学：靶位点相互作用与效应）；
//   · 浅蓝底 Environment 内含红色污染物点与“Bioavailability”“Pollutant”；
//   · 黄橙椭圆 Organism 内含吸收（Absorption）、代谢（Metabolism）、
//     分布（Distribution）、排泄（Excretion）箭头及靶位点（Interaction at
//     target site）与效应（Effect）；
//   · 底部两条粗箭头：深蓝 Bioaccumulation（生物累积）与粉红 Toxicity（毒性）；
//     红色虚线标出三区段分界。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 1177
#let u = 14.0 / W
#let S(x) = x * u * 1cm
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: S(32), lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, body, size: S(32), fill: black, anchor: "center", ang: 0deg, weight: "regular", style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, style: style, rotate(ang, reflow: true, body)), anchor: anchor)

#let navy = rgb("#3d4a78")
#let teal = rgb("#5ec4b8")
#let red = rgb("#d9534f")
#let pink = rgb("#f06a6a")
// 粗箭头（水平/任意方向）
#let thickarrow(p1, p2, col, w: 10, hl: 30, hw: 20) = {
  let dx = p2.at(0) - p1.at(0); let dy = p2.at(1) - p1.at(1)
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len; let uy = dy / len
  let bx = p2.at(0) - ux * hl; let by = p2.at(1) - uy * hl
  draw.line(P(p1.at(0), p1.at(1)), P(bx, by), stroke: (paint: col, thickness: S(w)))
  let px = -uy; let py = ux
  draw.line(P(p2.at(0), p2.at(1)), P(bx + px * hw, by + py * hw), P(bx - px * hw, by - py * hw),
            close: true, fill: col, stroke: none)
}
// 手动虚线
#let dline(x1, y1, x2, y2, th: 3, col: red, d: 18, g: 12) = {
  let dx = x2 - x1; let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  let n = int(len / (d + g)) + 1
  for i in range(0, n) {
    let t0 = i * (d + g) / len
    let t1 = calc.min(1.0, (i * (d + g) + d) / len)
    if t0 < 1 {
      draw.line(P(x1 + dx * t0, y1 + dy * t0), P(x1 + dx * t1, y1 + dy * t1), stroke: (paint: col, thickness: S(th)))
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 顶部：寄生虫标题与扁形动物插图 =====================
  T(790, 158, [寄生虫], size: S(56), weight: "bold")
  // 扁形动物身体（粉红，略倾斜；以手工旋转坐标绘制）
  let ang = -8 * 1deg
  let ca = calc.cos(ang); let sa = calc.sin(ang)
  let R(x, y) = (1110 + x * ca - y * sa, 95 + x * sa + y * ca)
  let RP(pts) = pts.map(p => P(R(p.at(0), p.at(1)).at(0), R(p.at(0), p.at(1)).at(1)))
  draw.line(..RP(((-200, 0), (-170, -38), (-100, -58), (-10, -64), (90, -60), (170, -48), (205, -20), (195, 16), (140, 38), (60, 46), (-30, 50), (-120, 46), (-180, 32))),
            close: true, fill: rgb("#f2a6a0"), stroke: (paint: black, thickness: S(4)))
  draw.line(..RP(((-150, 4), (-100, -30), (-20, -42), (80, -40), (160, -28), (178, -6), (150, 20), (70, 30), (-20, 34), (-110, 30))),
            close: true, fill: rgb("#e88f88"), stroke: (paint: rgb("#b5504a"), thickness: S(2.4)))
  draw.line(..RP(((-200, 0), (-230, -16), (-246, -2), (-228, 16), (-200, 8))),
            close: true, fill: rgb("#e0d2c2"), stroke: (paint: black, thickness: S(3)))
  for i in range(0, 5) {
    let a1 = R(-244 + i * 8, -10); let a2 = R(-238 + i * 8, -20)
    draw.line(P(a1.at(0), a1.at(1)), P(a2.at(0), a2.at(1)), stroke: (paint: black, thickness: S(2)))
  }
  for s in ((-130, -10), (-100, 14), (-70, -20), (-40, 6), (-10, -26), (20, 12), (50, -22), (80, 4), (110, -18), (140, 8), (160, -8), (-90, -2), (-50, 22), (0, 0), (50, 22), (100, 22), (130, -30), (-20, 22), (70, -10)) {
    let c = R(s.at(0), s.at(1))
    draw.circle(P(c.at(0), c.at(1)), radius: S(5), fill: rgb("#8a3a36"), stroke: none)
  }
  // 三支青绿粗箭头
  thickarrow((830, 200), (496, 288), teal, w: 12, hl: 34, hw: 24)
  thickarrow((845, 196), (845, 310), teal, w: 12, hl: 34, hw: 24)
  thickarrow((1118, 200), (1194, 292), teal, w: 12, hl: 34, hw: 24)

  // ===================== 三区段标题与分界虚线 =====================
  T(185, 382, [暴露 (a)], size: S(42), weight: "bold")
  T(720, 382, [毒代动力学 (b)], size: S(42), weight: "bold")
  T(1227, 382, [毒效动力学 (c)], size: S(42), weight: "bold")
  dline(413, 392, 413, 950, th: 4, col: rgb("#e06a6a"))
  dline(1390, 392, 1390, 950, th: 4, col: rgb("#e06a6a"))

  // ===================== 环境浅蓝背景 =====================
  draw.rect(P(0, 462), P(W, 950), fill: rgb("#d8edf2"), stroke: none)
  T(62, 500, [环境], size: S(36), fill: rgb("#4a9aa8"), anchor: "west", weight: "bold")

  // ===================== 生物体椭圆（黄橙） =====================
  draw.circle(P(987, 712), radius: (S(463), S(242)), fill: rgb("#f5c66a"), stroke: (paint: rgb("#f0b05a"), thickness: S(4)))
  T(735, 586, [生物体], size: S(36), fill: rgb("#b08030"), weight: "bold")

  // ===================== 环境中污染物红点 =====================
  for p in ((361, 595), (94, 650), (235, 726), (296, 726), (61, 789), (167, 744), (425, 782), (185, 817),
            (213, 843), (334, 835), (91, 880), (53, 938), (109, 953)) {
    draw.circle(P(p.at(0), p.at(1)), radius: S(12), fill: rgb("#e0736c"), stroke: none)
  }
  T(237, 750, [生物利用度], size: S(34), weight: "bold")
  T(335, 922, [污染物], size: S(34), fill: rgb("#c0504a"), weight: "bold")

  // ===================== 吸收 / 分布 / 代谢 / 排泄 =====================
  // Absorb 箭头（环境 → 生物体）
  thickarrow((480, 748), (662, 748), navy, w: 11, hl: 30, hw: 20)
  T(660, 704, [吸收], size: S(30), weight: "bold")
  // 生物体内红点（吸收后）
  for p in ((820, 698), (820, 732), (789, 767), (850, 764), (843, 789), (808, 805), (853, 820)) {
    draw.circle(P(p.at(0), p.at(1)), radius: S(11), fill: rgb("#e0736c"), stroke: none)
  }
  // 代谢：向右上箭头 + 青绿点
  thickarrow((795, 700), (912, 626), navy, w: 10, hl: 26, hw: 17)
  T(1000, 545, [代谢], size: S(30), weight: "bold")
  for p in ((1025, 607), (1048, 634), (1010, 638)) { draw.circle(P(p.at(0), p.at(1)), radius: S(10), fill: teal, stroke: none) }
  // 分布箭头
  thickarrow((955, 748), (1205, 748), navy, w: 11, hl: 30, hw: 20)
  T(1045, 720, [分布], size: S(30), weight: "bold")
  // 排泄箭头（向下）
  thickarrow((822, 762), (822, 835), navy, w: 10, hl: 28, hw: 18)
  T(923, 828, [排泄], size: S(30), weight: "bold")

  // ===================== 毒效动力学：靶位点与效应 =====================
  T(1350, 546, [靶位点], size: S(30), weight: "bold")
  T(1350, 578, [相互作用], size: S(30), weight: "bold")
  thickarrow((1150, 688), (1258, 700), navy, w: 10, hl: 26, hw: 17)
  // 靶位点周围的红点与青绿点
  for p in ((1359, 691), (1412, 726), (1336, 721), (1374, 789), (1321, 767), (1366, 812)) {
    draw.circle(P(p.at(0), p.at(1)), radius: S(10), fill: rgb("#e0736c"), stroke: none)
  }
  for p in ((1328, 729), (1419, 744)) { draw.circle(P(p.at(0), p.at(1)), radius: S(10), fill: teal, stroke: none) }
  // 四条放射状小箭头（空心）
  let rays = (((1368, 738), (1308, 690)), ((1372, 736), (1428, 688)), ((1362, 792), (1300, 822)), ((1372, 792), (1432, 820)))
  for r in rays {
    let p1 = r.at(0); let p2 = r.at(1)
    let dx = p2.at(0) - p1.at(0); let dy = p2.at(1) - p1.at(1)
    let len = calc.sqrt(dx * dx + dy * dy); let ux = dx / len; let uy = dy / len
    let bx = p2.at(0) - ux * 20; let by = p2.at(1) - uy * 20
    draw.line(P(p1.at(0), p1.at(1)), P(bx, by), stroke: (paint: black, thickness: S(3.4)))
    let px = -uy; let py = ux
    draw.line(P(p2.at(0), p2.at(1)), P(bx + px * 12, by + py * 12), P(bx - px * 12, by - py * 12), close: true,
              fill: white, stroke: (paint: black, thickness: S(3.4)))
  }
  T(1340, 850, [效应], size: S(32), weight: "bold")

  // ===================== 底部粗箭头 =====================
  thickarrow((0, 1002), (640, 1002), navy, w: 14, hl: 36, hw: 24)
  T(650, 1008, [生物蓄积], size: S(44), anchor: "west", weight: "bold")
  thickarrow((0, 1080), (1240, 1080), pink, w: 16, hl: 40, hw: 28)
  T(1262, 1090, [毒性], size: S(44), anchor: "west", fill: pink, weight: "bold")
})
