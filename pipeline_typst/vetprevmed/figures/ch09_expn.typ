// =====================================================================
// 图 ch09_expn —— 照片式示意：金毛犬坐在金属丝围栏（X 形宠物围栏）内
// 原图：ch09_expn.png（300 × 249 px）
// 简化矢量插画（无文字标注），保留围栏网格、闩锁与坐姿犬的构图。
// =====================================================================
#set page(width: 8cm, height: 249 / 300 * 8cm, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 8 / 300
#let P(x, y) = (x * u, -y * u)

#let wire = rgb("#6e6e6e")
#let wire-light = rgb("#9a9a9a")
#let gold = rgb("#d9a44a")
#let gold-light = rgb("#edc779")
#let gold-dark = rgb("#b07c2e")
#let nose = rgb("#2a2220")
#let tongue = rgb("#e8788a")
#let black = rgb("#1a1a1a")

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(300, 249), fill: white, stroke: none)

  // ============ 金属丝围栏（两块后板 + 两块前板） ============
  // 面板顶点：A 左后上 (16,26)，B 中后上 (148,42)，C 右后上 (288,24)
  //           D 左前下 (42,214)，E 中前下 (150,232)，F 右前下 (280,214)
  // 背板（两片，组成 V 形）
  let back-l = ((16, 26), (148, 42), (150, 196), (42, 206))
  let back-r = ((148, 42), (288, 24), (280, 196), (150, 196))
  // 正面两片（略倾斜）
  let front-l = ((16, 26), (148, 42), (150, 232), (42, 214))
  let front-r = ((148, 42), (288, 24), (280, 214), (150, 232))

  // 画一个四边形面板的菱形铁丝网（链式围栏）：双斜线族
  let panel(quad, nv, nh, col, sw) = {
    let (a, b, c, d) = quad
    // 双线性映射：四角 a(左上) b(右上) c(右下) d(左下)，u 横向、v 纵向
    let pt(u, v) = {
      let x = a.at(0) * (1 - u) * (1 - v) + b.at(0) * u * (1 - v) + c.at(0) * u * v + d.at(0) * (1 - u) * v
      let y = a.at(1) * (1 - u) * (1 - v) + b.at(1) * u * (1 - v) + c.at(1) * u * v + d.at(1) * (1 - u) * v
      P(x, y)
    }
    let n = nv
    let s = 1 / n
    // 斜线族一：u + v = c
    for k in range(1, 2 * n) {
      let c0 = k * s
      let (u1, v1, u2, v2) = if c0 <= 1 { (c0, 0, 0, c0) } else { (1, c0 - 1, c0 - 1, 1) }
      draw.line(pt(u1, v1), pt(u2, v2), stroke: (paint: col, thickness: sw))
    }
    // 斜线族二：u - v = c
    for k in range(-(n - 1), n) {
      let c0 = k * s
      let (u1, v1, u2, v2) = if c0 >= 0 { (c0, 0, 1, 1 - c0) } else { (0, -c0, 1 + c0, 1) }
      draw.line(pt(u1, v1), pt(u2, v2), stroke: (paint: col, thickness: sw))
    }
    // 外框
    draw.line(P(..a), P(..b), P(..c), P(..d), close: true, stroke: (paint: col, thickness: sw * 1.5))
  }

  // 先画背板网格（浅灰）
  panel(back-l, 13, 8, wire-light, 0.5pt)
  panel(back-r, 13, 8, wire-light, 0.5pt)
  // 顶部黑色闩锁
  draw.rect(P(128, 30), P(148, 42), radius: 1.5 * u, fill: black, stroke: none)

  // ============ 金毛犬（坐姿，面朝前） ============
  // 尾巴（左侧地上）
  draw.catmull(P(114, 184), P(90, 190), P(72, 198), P(74, 206), P(98, 202), P(124, 196), close: true, fill: gold, stroke: none)
  // 身体（坐姿）
  draw.catmull(P(130, 124), P(150, 112), P(176, 118), P(192, 140), P(196, 170), P(188, 198), P(170, 214), P(140, 214), P(120, 198), P(114, 170), P(118, 144), close: true, fill: gold, stroke: none)
  // 胸前浅色毛
  draw.catmull(P(142, 126), P(164, 122), P(176, 148), P(176, 180), P(160, 202), P(136, 196), P(132, 160), close: true, fill: gold-light, stroke: none)
  // 两条前腿
  draw.catmull(P(128, 168), P(124, 192), P(126, 212), P(136, 214), P(140, 208), P(138, 188), P(142, 170), close: true, fill: gold, stroke: none)
  draw.catmull(P(170, 166), P(174, 190), P(172, 212), P(184, 214), P(190, 206), P(184, 188), P(184, 166), close: true, fill: gold-light, stroke: none)
  // 头部（金毛，正面）
  draw.catmull(P(132, 86), P(142, 70), P(158, 66), P(174, 72), P(182, 90), P(180, 114), P(168, 130), P(150, 134), P(136, 124), P(130, 106), close: true, fill: gold, stroke: none)
  // 两耳（下垂，深金）
  draw.catmull(P(132, 80), P(116, 82), P(110, 100), P(118, 116), P(130, 112), P(132, 94), close: true, fill: gold-dark, stroke: none)
  draw.catmull(P(180, 80), P(196, 84), P(202, 102), P(192, 118), P(180, 112), P(180, 94), close: true, fill: gold-dark, stroke: none)
  // 眼睛
  draw.circle(P(146, 94), radius: 3.4 * u, fill: nose, stroke: none)
  draw.circle(P(168, 94), radius: 3.4 * u, fill: nose, stroke: none)
  // 鼻子
  draw.catmull(P(150, 104), P(158, 100), P(166, 104), P(164, 112), P(152, 112), close: true, fill: nose, stroke: none)
  // 张开的嘴与舌头
  draw.catmull(P(148, 114), P(158, 116), P(170, 114), P(172, 122), P(162, 130), P(150, 130), P(146, 122), close: true, fill: rgb("#5a2a24"), stroke: none)
  draw.catmull(P(154, 120), P(160, 120), P(164, 128), P(162, 140), P(156, 142), P(152, 132), close: true, fill: tongue, stroke: none)

  // 前板网格（深灰），叠在狗前方
  panel(front-l, 13, 8, wire, 0.55pt)
  panel(front-r, 13, 8, wire, 0.55pt)
})
