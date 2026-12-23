// =====================================================================
// 图 6.5 —— 三种溶剂化处理方式示意（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_6_5.png（911×394 px）
//
// 三个子画面：
//   * 左：“连续体”——配合物分子被半透明灰色大球（连续介质/溶剂化腔）包裹；
//   * 中：“明确的”——同一配合物周围显式画出大量水分子（红色 O + 白色 H）；
//   * 右：“线上线下混合模式”——配合物周围既画半透明灰色团簇，又保留若干
//     显式水分子；右下角说明框给出“ε = 介电质常量”的含义。
// 左、右子画面左上方各有红色斜体 ε 符号（中间显式溶剂面板没有）。
// 分子采用球棍模型：粉色=金属/中心原子，青色=桥连 C，灰色=C/配体骨架，
// 红色=O；坐标沿用原图像素值（左上原点，y 向下），经 P(x,y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：按原图 911:394 比例，宽 21 cm
#let u = 21 / 911
#set page(width: 21cm, height: 394 * u * 1cm, margin: 0pt, background: rect(width: 100%, height: 100%, fill: white))
#set text(font: ("Noto Sans SC", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

// 调色板（取自原图）
#let c-pink  = rgb("#E22A62") // 中心金属/磷原子（洋红）
#let c-cyan  = rgb("#22B6B8") // 桥连碳（青色）
#let c-gray  = rgb("#8E8E92") // 配体碳/骨架（中灰）
#let c-dgray = rgb("#5E5E62") // 化学键与原子描边（深灰）
#let c-red   = rgb("#E83232") // 氧原子（红）
#let c-white = rgb("#F2F2F2") // 氢原子（近白）
#let c-ink   = rgb("#141414") // 文字
#let c-blob  = rgb("#C6C6C6").transparentize(58%) // 半透明连续介质球

// ---------------------------------------------------------------------
// 基础绘图工具
// ---------------------------------------------------------------------
// 化学键：粗线，端点置于球心（球体随后绘制会遮住端点）
#let bond(p, q, col: c-dgray, w: 2.6) = {
  draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: stroke(paint: col, thickness: w * 0.72pt))
}

// 原子球：实心圆 + 深色描边 + 左上高光
#let ball(p, r, col, edge: c-dgray) = {
  let (x, y) = P(p.at(0), p.at(1))
  draw.circle((x, y), radius: r * u, fill: col, stroke: stroke(paint: edge, thickness: 0.7pt))
  draw.circle((x - r * 0.28 * u, y - r * 0.28 * u), radius: r * 0.34 * u, fill: white.transparentize(35%), stroke: none)
}

// 正多边形环顶点（中心 c、半径 r、旋转 rot 度、边数 n）
#let ring-verts(c, r, rot: 0deg, n: 6) = {
  range(n).map(k => {
    let a = rot + k * 360deg / n
    (c.at(0) + r * calc.cos(a), c.at(1) + r * calc.sin(a))
  })
}

// 水分子：红色 O 大球 + 两个白色 H 小球（夹角约 105°），方向 ang（度）
#let water(x, y, ang: 0deg) = {
  let rO = 5.6
  let rH = 3.2
  let d = 9.0
  let h1 = (x + d * calc.cos(ang - 52deg), y + d * calc.sin(ang - 52deg))
  let h2 = (x + d * calc.cos(ang + 52deg), y + d * calc.sin(ang + 52deg))
  // O–H 键
  draw.line(P(x, y), P(h1.at(0), h1.at(1)), stroke: stroke(paint: c-dgray, thickness: 1.6pt))
  draw.line(P(x, y), P(h2.at(0), h2.at(1)), stroke: stroke(paint: c-dgray, thickness: 1.6pt))
  ball(h1, rH, c-white)
  ball(h2, rH, c-white)
  ball((x, y), rO, c-red, edge: rgb("#A02020"))
}

// ---------------------------------------------------------------------
// 溶剂化配合物球棍模型（相对于中心 (bx,by) 的像素坐标，s 为缩放）
//   两个洋红中心原子 + 青色桥连碳构成螯合骨架；
//   右上、右下为两个苯基；左侧为灰色膦/芳基配体骨架与一个红色 O。
// ---------------------------------------------------------------------
#let complex(bx, by, s: 1.0) = {
  let A(p) = (bx + p.at(0) * s, by + p.at(1) * s)

  // 先定义关键原子与环
  let m1 = A((0, -37))    // 上方洋红中心原子
  let m2 = A((0, 38))     // 下方洋红中心原子
  let cc = A((32, 2))     // 桥连青色碳
  let ox = A((-42, 2))    // 红色氧

  // 右侧两个苯环（作为配体）
  let ra-c = A((53, -76))
  let ra = ring-verts(ra-c, 21 * s, rot: 25deg)
  let rb-c = A((48, 82))
  let rb = ring-verts(rb-c, 21 * s, rot: 5deg)
  // 左侧两个芳环 + 一个五元环（膦配体骨架的示意）
  let rc-c = A((-54, -40))
  let rc = ring-verts(rc-c, 19 * s, rot: 20deg)
  let rd-c = A((-52, 74))
  let rd = ring-verts(rd-c, 19 * s, rot: -10deg)
  let re-c = A((-16, -68))
  let re = ring-verts(re-c, 13 * s, rot: 0deg, n: 5)

  // 连接两个苯环最近顶点的索引（离中心最近的顶点）
  let ra-ip = ra.at(2)     // 指向左下（朝向上方中心原子）
  let rb-ip = rb.at(2)     // 指向左下（朝向下方中心原子）
  let rc-ip = rc.at(1)     // 指向右侧
  let rd-ip = rd.at(0)     // 指向右侧
  let re-ip = re.at(3)     // 指向右下

  // 额外灰色原子（膦原子/亚甲基等）
  let g1 = A((-20, -52))
  let g2 = A((-34, -27))
  let g3 = A((-49, -12))
  let g4 = A((-23, 45))
  let g5 = A((-40, 57))
  let g6 = A((-53, 14))
  let g7 = A((-10, -42))
  let g8 = A((-12, 31))

  // ---- 化学键（先画键，后画球）----
  // 螯合骨架：洋红–青–洋红（键分两段着色，半段洋红、半段青色）
  let mid1 = ((m1.at(0) + cc.at(0)) / 2, (m1.at(1) + cc.at(1)) / 2)
  let mid2 = ((cc.at(0) + m2.at(0)) / 2, (cc.at(1) + m2.at(1)) / 2)
  bond(m1, mid1, col: c-pink, w: 3.0)
  bond(mid1, cc, col: c-cyan, w: 3.0)
  bond(cc, mid2, col: c-cyan, w: 3.0)
  bond(mid2, m2, col: c-pink, w: 3.0)

  // 中心原子与两个苯基
  bond(m1, ra-ip)
  bond(m2, rb-ip)
  // 苯环骨架 + 内双线（芳香环示意）
  let draw-ring(verts, r) = {
    for k in range(verts.len()) {
      bond(verts.at(k), verts.at(calc.rem(k + 1, verts.len())), w: 2.4)
    }
    // 三条内双键
    for k in range(0, verts.len(), step: 2) {
      let p = verts.at(k)
      let q = verts.at(calc.rem(k + 1, verts.len()))
      let mx = (p.at(0) + q.at(0)) / 2
      let my = (p.at(1) + q.at(1)) / 2
      let dx = q.at(0) - p.at(0)
      let dy = q.at(1) - p.at(1)
      let len = calc.sqrt(dx * dx + dy * dy)
      let nx = -dy / len * 3.4 * s
      let ny = dx / len * 3.4 * s
      // 指向环心的一侧
      let cx = verts.at(0).at(0)
      let sign = if (mx + nx - cx) * 0 >= 0 { 1 } else { -1 }
      bond((p.at(0) + nx, p.at(1) + ny), (q.at(0) + nx, q.at(1) + ny), w: 1.4)
    }
  }
  draw-ring(ra, 21 * s)
  draw-ring(rb, 21 * s)
  draw-ring(rc, 19 * s)
  draw-ring(rd, 19 * s)
  // 五元环（仅外框）
  for k in range(5) {
    bond(re.at(k), re.at(calc.rem(k + 1, 5)), w: 2.4)
  }

  // 左侧配体骨架连接
  bond(m1, g1)
  bond(m1, g2)
  bond(g1, g7)
  bond(g7, re-ip)
  bond(g2, g3)
  bond(g3, rc-ip)
  bond(g2, rc.at(4))
  bond(m2, g4)
  bond(m2, g5)
  bond(g4, g8)
  bond(g8, rd.at(3))
  bond(g5, rd-ip)
  bond(g6, ox)
  bond(g6, rc.at(5))
  bond(g3, g6)

  // ---- 原子球（后画，覆盖键端）----
  // 灰色配体原子
  for v in (ra + rb + rc + rd + re) {
    ball(v, 6.4 * s, c-gray)
  }
  for g in (g1, g2, g3, g4, g5, g6, g7, g8) {
    ball(g, 6.2 * s, c-gray)
  }
  // 红色 O、青色桥连 C、洋红中心原子
  ball(ox, 6.2 * s, c-red, edge: rgb("#A02020"))
  ball(cc, 6.4 * s, c-cyan, edge: rgb("#167878"))
  ball(m1, 7.6 * s, c-pink, edge: rgb("#9A1840"))
  ball(m2, 7.6 * s, c-pink, edge: rgb("#9A1840"))
}

// ---------------------------------------------------------------------
// 半透明灰色连续介质球团（左/右面板的溶剂化腔）
// ---------------------------------------------------------------------
#let blob-cluster(bx, by, dy: 0) = {
  // 每个 (相对 x, 相对 y, 半径)
  let blobs = (
    (110, 85, 38), (160, 72, 34), (205, 92, 36), (240, 120, 30), (90, 120, 35),
    (120, 160, 38), (170, 140, 35), (215, 165, 33), (120, 215, 38), (165, 235, 35),
    (220, 225, 34), (130, 275, 36), (185, 285, 35), (235, 275, 32), (78, 250, 32),
    (60, 190, 30), (110, 55, 28), (95, 305, 28), (200, 320, 26), (70, 140, 28),
    (245, 150, 26), (150, 190, 40), (185, 110, 34), (150, 300, 30), (205, 60, 28),
  )
  for (dx, y, r) in blobs {
    draw.circle(P(bx - 150 + dx, by - 175 + y + dy), radius: r * u, fill: c-blob, stroke: none)
  }
}

// ---------------------------------------------------------------------
// 水分子列表：(x, y, 朝向角度)
// ---------------------------------------------------------------------
// 中间面板：显式溶剂（约 34 个水分子，散布于配合物四周）
#let water-mid = (
  (372, 48, 25deg), (428, 58, 8deg), (485, 50, 15deg), (545, 38, 40deg), (582, 30, 10deg),
  (345, 92, 70deg), (465, 95, 65deg), (528, 86, -30deg), (575, 95, 100deg),
  (310, 102, 55deg), (410, 125, 75deg), (332, 182, -20deg), (505, 168, 60deg), (540, 210, 70deg),
  (300, 265, 80deg), (375, 265, 50deg), (432, 282, 20deg), (470, 255, 80deg),
  (520, 265, -40deg), (560, 250, 100deg), (315, 330, 10deg), (380, 332, 80deg),
  (435, 336, 60deg), (482, 325, 110deg), (540, 326, 40deg), (590, 320, 80deg),
  (600, 180, 50deg), (300, 220, 40deg), (605, 240, 20deg), (298, 150, 30deg),
)
// 右侧面板：混合模式中保留的少量显式水分子
#let water-right = (
  (655, 160, 20deg), (720, 158, 60deg), (758, 160, 10deg), (655, 212, 50deg),
  (800, 265, 30deg), (660, 255, 80deg), (680, 300, 40deg), (740, 310, 70deg),
  (800, 300, 20deg), (640, 120, 15deg), (760, 315, 10deg), (670, 250, -20deg),
)

#canvas({
  // 铺满整页的白色矩形，固定画布边界
  draw.rect(P(0, 0), P(911, 394), fill: white, stroke: none)

  // ===================================================================
  // 左面板：连续体模型
  // ===================================================================
  blob-cluster(150, 175)
  complex(150, 175, s: 1.0)
  draw.content(P(89, 364), box(inset: 0pt, text(size: 12.5pt, fill: c-ink, [连续体])), anchor: "west")
  draw.content(P(34, 26), box(inset: 0pt, text(style: "italic", weight: "bold", size: 16pt, fill: c-red, [ε])), anchor: "west")

  // ===================================================================
  // 中面板：显式溶剂模型
  // ===================================================================
  for (x, y, a) in water-mid {
    water(x, y, ang: a)
  }
  // 显式水画完后再画中心配合物（置于最上层，保证清晰）
  // 注意：配合物覆盖了部分水分子，与原图一致
  complex(417, 175, s: 0.80)
  draw.content(P(376, 364), box(inset: 0pt, text(size: 12.5pt, fill: c-ink, [明确的])), anchor: "west")

  // ===================================================================
  // 右面板：线上线下混合模型
  // ===================================================================
  blob-cluster(718, 200, dy: 25)
  for (x, y, a) in water-right {
    water(x, y, ang: a)
  }
  complex(718, 200, s: 0.88)
  draw.content(P(644, 26), box(inset: 0pt, text(style: "italic", weight: "bold", size: 16pt, fill: c-red, [ε])), anchor: "west")
  draw.content(P(692, 362), box(inset: 0pt, text(size: 7pt, fill: c-ink, [线上线下混合模式])), anchor: "west")
  // 右下角说明框：ε = 介电质常量
  draw.rect(P(786, 334), P(897, 380), radius: 3 * u, stroke: stroke(paint: c-ink, thickness: 1.5pt), fill: none)
  draw.content(P(793, 358), box(inset: 0pt, text(style: "italic", weight: "bold", size: 13pt, fill: c-red, [ε =])), anchor: "west")
  draw.content(P(845, 349), box(inset: 0pt, text(weight: "bold", size: 10.5pt, fill: c-ink, [介电质])))
  draw.content(P(845, 368), box(inset: 0pt, text(weight: "bold", size: 9.5pt, fill: c-ink, [常量])))
})
