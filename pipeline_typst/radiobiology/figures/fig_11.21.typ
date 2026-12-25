// =====================================================================
// 图 11.21 —— 营养保健品化合物（Nutraceutical compounds）对电离辐射
// （Ionizing radiation）损伤细胞的保护作用示意：
// 中央大细胞（膜、胞质细胞器、细胞核/核仁/染色质）；
// 左侧 4 项：Inflammation、Migration、Autophagy、Angiogenesis；
// 右侧 4 项：DNA double-strand breaks、DNA fragmentation、Apoptosis、
//   ROS production；蓝色三角为进入细胞的营养保健品分子。
// 原图：fig_11.21.png（1248×741 px）
// 纯 CeTZ：细胞/细胞器/核区为简化矢量示意，框与文字逐项重现。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 741
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 7pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

#let ink = rgb("#1a1a1a")
#let blue = rgb("#1a4a9a")
#let purple = rgb("#5a3a7a")
#let lpurple = rgb("#e6d8ee")
#let green = rgb("#8ab89a")

#let fpg(..pts, fill: none, stroke: none, th: 1pt) = draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
#let L(x1, y1, x2, y2, fill: ink, th: 1pt, dash: none) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: fill, thickness: th, dash: dash))
#let disc(cx, cy, r, fill: none, stroke: none, th: 1pt) = draw.circle(P(cx, cy), radius: r * u, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
#let ell(cx, cy, rx, ry, fill: none, stroke: none, th: 1pt) = {
  let pts = ()
  for i in range(44) {
    let a = i / 44 * 2 * calc.pi
    pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
}
// 小三角（营养保健品分子）
#let tri(x, y, ang: 0deg, sz: 13, fill: rgb("#1a4a8a")) = {
  let a1 = ang - 100deg
  let a2 = ang + 100deg
  fpg(P(x + sz * calc.cos(ang), y - sz * calc.sin(ang)), P(x + sz * 0.7 * calc.cos(a1), y - sz * 0.7 * calc.sin(a1)), P(x + sz * 0.7 * calc.cos(a2), y - sz * 0.7 * calc.sin(a2)), fill: fill)
}
// 标签框
#let obox(x1, y1, x2, y2, s, col, size: 8.4pt) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: (paint: col, thickness: 1.6pt), radius: 3 * u)
  T((x1 + x2) / 2, (y1 + y2) / 2, s, size: size)
}
// 闪电
#let bolt(x, y1, y2, col: rgb("#e8b020")) = {
  fpg(P(x - 8, y1), P(x + 16, y1), P(x + 2, y1 + 30), P(x + 18, y1 + 30), P(x - 10, y2), P(x + 2, y2 - 34), P(x - 10, y2 - 30), fill: col)
}
// 残破 DNA 梯状图标（双链断裂）
#let dsdna(cx, cy) = {
  // 左半段
  L(cx - 30, cy - 4, cx - 8, cy - 4, fill: rgb("#6a3a6a"), th: 3pt)
  L(cx - 30, cy + 4, cx - 8, cy + 4, fill: rgb("#6a3a6a"), th: 3pt)
  for i in range(5) { L(cx - 28 + i * 5, cy - 4, cx - 28 + i * 5, cy + 4, fill: rgb("#6a3a6a"), th: 1.4pt) }
  // 右半段
  L(cx + 8, cy - 4, cx + 30, cy - 4, fill: rgb("#6a3a6a"), th: 3pt)
  L(cx + 8, cy + 4, cx + 30, cy + 4, fill: rgb("#6a3a6a"), th: 3pt)
  for i in range(5) { L(cx + 10 + i * 5, cy - 4, cx + 10 + i * 5, cy + 4, fill: rgb("#6a3a6a"), th: 1.4pt) }
  // 断口碎点
  for (dx, dy) in ((-3, -7), (2, -3), (-1, 2), (5, 5), (0, 8)) { disc(cx + dx, cy + dy, 1.8, fill: rgb("#6a3a6a")) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部两个横幅 =================
  draw.rect(P(280, 8), P(465, 50), fill: rgb("#4a7ab8"), stroke: none)
  draw.rect(P(300, 8), P(445, 50), fill: rgb("#1a4a9a"), stroke: none)
  T(372, 22, [营养保健品], size: 7.6pt, fill: white, weight: "bold")
  T(372, 38, [化合物], size: 7.6pt, fill: white, weight: "bold")
  draw.rect(P(735, 8), P(910, 50), fill: rgb("#e8c04a"), stroke: none)
  T(822, 22, [电离], size: 7.6pt, fill: white, weight: "bold")
  T(822, 38, [辐射], size: 7.6pt, fill: white, weight: "bold")
  bolt(745, 58, 122)

  // ================= 大细胞：双层膜（虚线圆环） =================
  ell(650, 414, 360, 296, fill: rgb("#f8f8fc"), stroke: rgb("#8a8a8a"), th: 1.5pt, )
  // 外层虚线效果：再加一圈虚线
  for i in range(0, 72, step: 2) {
    let a0 = i / 72 * 2 * calc.pi
    let a1 = (i + 1.15) / 72 * 2 * calc.pi
    let p0 = P(650 + 360 * calc.cos(a0), 414 + 296 * calc.sin(a0))
    let p1 = P(650 + 360 * calc.cos(a1), 414 + 296 * calc.sin(a1))
    draw.line(p0, p1, stroke: (paint: rgb("#6a6a6a"), thickness: 1.8pt))
  }
  // 内层膜（浅灰连续）
  ell(650, 414, 340, 276, fill: none, stroke: rgb("#c8c8c8"), th: 1.2pt)

  // ================= 细胞核与染色质 =================
  // 核膜（虚线圆环）
  disc(642, 318, 105, fill: lpurple, stroke: rgb("#8a6a9a"), th: 1.6pt)
  for i in range(0, 40, step: 2) {
    let a0 = i / 40 * 2 * calc.pi
    let a1 = (i + 1) / 40 * 2 * calc.pi
    draw.line(P(642 + 105 * calc.cos(a0), 318 + 105 * calc.sin(a0)), P(642 + 105 * calc.cos(a1), 318 + 105 * calc.sin(a1)), stroke: (paint: rgb("#6a5a7a"), thickness: 1.8pt))
  }
  // 核仁（深紫）
  disc(650, 305, 28, fill: rgb("#6a4a8a"))
  // 染色质（核内淡紫弯曲线）
  for k in range(10) {
    let a0 = k * 36 * calc.pi / 180
    let cx0 = 642 + 55 * calc.cos(a0)
    let cy0 = 318 + 45 * calc.sin(a0)
    let prev = P(cx0, cy0)
    for j in range(1, 10) {
      let t = j / 9
      let x = cx0 + 26 * t * calc.cos(a0 + t * 2 * calc.pi)
      let y = cy0 + 20 * t * calc.sin(a0 + t * 2 * calc.pi)
      draw.line(prev, P(x, y), stroke: (paint: rgb("#b89ac8"), thickness: 1.6pt))
      prev = P(x, y)
    }
  }
  // 粗面内质网（核外弧形带 + 小点）
  for rr in (128, 140, 152) {
    let prev = P(642 + rr * calc.cos(200deg), 318 - rr * calc.sin(200deg))
    for i in range(1, 25) {
      let a = (200 + i * 6.5) * 1deg
      draw.line(prev, P(642 + rr * calc.cos(a), 318 - rr * calc.sin(a)), stroke: (paint: rgb("#c8c0d8"), thickness: 2.4pt))
      prev = P(642 + rr * calc.cos(a), 318 - rr * calc.sin(a))
    }
  }
  for i in range(18) {
    let a = (150 + i * 15) * 1deg
    disc(642 + 134 * calc.cos(a), 318 - 134 * calc.sin(a), 2.4, fill: rgb("#9a8aaa"))
  }

  // ================= 胞质细胞器（线粒体/高尔基/囊泡等，简化） =================
  // 线粒体（粉色椭圆 + 内嵴）
  for (cx, cy, ang) in ((430, 520, -30deg), (700, 600, 20deg), (720, 555, 40deg), (470, 140, 15deg)) {
    let rx = 38
    let ry = 20
    let ca = calc.cos(ang)
    let sa = calc.sin(ang)
    let pts = ()
    for i in range(20) {
      let a = i / 20 * 2 * calc.pi
      let ex = rx * calc.cos(a)
      let ey = ry * calc.sin(a)
      pts.push(P(cx + ex * ca - ey * sa, cy + ex * sa + ey * ca))
    }
    draw.line(..pts, close: true, fill: rgb("#e8c8d8"), stroke: rgb("#b08aa0"), th: 1.2pt)
    // 内嵴
    for j in range(-2, 3) {
      let p = j * 12
      L(cx + p * ca - 8 * sa, cy + p * sa + 8 * ca, cx + p * ca + 8 * sa, cy + p * sa - 8 * ca, fill: rgb("#c89ab0"), th: 1.6pt)
    }
  }
  // 高尔基体（灰蓝弯条）
  for k in range(4) {
    let prev = P(520 + k * 10, 460)
    for i in range(1, 12) {
      let t = i / 11
      let x = 520 + k * 10 + t * 70
      let y = 460 - 20 * calc.sin(t * calc.pi) + k * 8
      draw.line(prev, P(x, y), stroke: (paint: rgb("#b0b0c8"), thickness: 3pt))
      prev = P(x, y)
    }
  }
  // 囊泡/溶酶体（小圆）
  for (cx, cy, r) in ((360, 430, 12), (380, 415, 8), (400, 445, 9), (740, 480, 16), (770, 490, 10), (880, 420, 12), (900, 470, 9), (760, 440, 8), (850, 620, 18), (800, 650, 10)) {
    disc(cx, cy, r, fill: rgb("#e8e8f0"), stroke: rgb("#b8b8c8"), th: 1pt)
  }
  // 蓝圈囊泡（双层环）
  for (cx, cy, r) in ((410, 470, 14), (750, 405, 18), (890, 405, 14)) {
    disc(cx, cy, r, fill: rgb("#e8f0f8"), stroke: rgb("#6a8ab0"), th: 1.6pt)
    disc(cx, cy, r * 0.6, fill: rgb("#c8d8ec"))
  }
  // 绿色内质网/膜囊
  for (cx, cy) in ((880, 520, ),) { disc(cx, cy, 24, fill: rgb("#d8ecd8"), stroke: rgb("#8ab89a"), th: 1.4pt) }

  // ================= 营养保健品小三角（蓝） =================
  for (x, y, a, c) in (
    (330, 110, 0deg, rgb("#7ab8e0")), (350, 100, 60deg, rgb("#1a4a8a")), (368, 118, 120deg, rgb("#1a4a8a")),
    (360, 140, 30deg, rgb("#7ab8e0")), (392, 132, 0deg, rgb("#1a4a8a")), (388, 155, 90deg, rgb("#7ab8e0")),
    (400, 300, 0deg, rgb("#1a4a8a")), (412, 320, 50deg, rgb("#7ab8e0")), (415, 280, 120deg, rgb("#7ab8e0")), (430, 305, 20deg, rgb("#1a4a8a")),
    (395, 440, 0deg, rgb("#1a4a8a")), (410, 460, 60deg, rgb("#1a4a8a")), (420, 435, 120deg, rgb("#7ab8e0")),
    (430, 470, 30deg, rgb("#1a4a8a")), (445, 455, 90deg, rgb("#7ab8e0")), (415, 490, 0deg, rgb("#7ab8e0")),
    (596, 660, 30deg, rgb("#1a4a8a")), (640, 610, 0deg, rgb("#1a4a8a")), (670, 660, 60deg, rgb("#7ab8e0")),
    (690, 625, 0deg, rgb("#1a4a8a")), (720, 640, 90deg, rgb("#1a4a8a")), (450, 560, 0deg, rgb("#1a4a8a")),
  ) {
    tri(x, y, ang: a, fill: c)
  }

  // ================= 左侧四个效应框 + 图标 + 括号 =================
  obox(15, 185, 175, 222, [炎症], blue)
  obox(15, 250, 175, 288, [迁移], blue)
  obox(15, 318, 175, 355, [自噬], blue)
  obox(15, 385, 175, 425, [血管生成], blue)
  // 图标
  for (cx, cy, r, c) in ((210, 200, 12, rgb("#8a5a9a")), (228, 195, 10, rgb("#a87ab8")), (220, 215, 10, rgb("#7a4a8a")), (238, 212, 9, rgb("#b08ac0"))) {
    disc(cx, cy, r, fill: c)
  }
  // 迁移（蓝色不规则细胞）
  fpg(P(205, 260), P(240, 250), P(255, 262), P(246, 282), P(215, 286), P(200, 276), fill: rgb("#9ac0e0"))
  // 自噬（蓝环内紫色颗粒）
  disc(215, 338, 18, fill: rgb("#e8f0f8"), stroke: rgb("#6a8ab0"), th: 2pt)
  for (dx, dy) in ((-5, -4), (4, -2), (0, 5), (-6, 4), (7, 5)) { disc(215 + dx, 338 + dy, 3.4, fill: rgb("#7a4a8a")) }
  // 血管生成（红蓝血管分支）
  for pts in (((205, 408), (240, 395), (270, 412), (255, 425)), ((220, 402), (225, 420), (240, 430))) {
    for i in range(pts.len() - 1) {
      L(pts.at(i).at(0), pts.at(i).at(1), pts.at(i + 1).at(0), pts.at(i + 1).at(1), fill: rgb("#c06a6a"), th: 2.4pt)
    }
  }
  L(220, 405, 245, 385, fill: rgb("#5a7ab0"), th: 2pt)
  // 左括号
  let lb = ((258, 180), (270, 186), (270, 430), (258, 436))
  for i in range(lb.len() - 1) { L(lb.at(i).at(0), lb.at(i).at(1), lb.at(i + 1).at(0), lb.at(i + 1).at(1), fill: ink, th: 1.3pt) }
  // 浅蓝光束（进入细胞）
  fpg(P(272, 270), P(272, 340), P(470, 318), P(470, 300), fill: rgb("#8ac0e8").transparentize(50%), stroke: none)
  fpg(P(372, 420), P(372, 520), P(480, 490), P(480, 470), fill: rgb("#8ac0e8").transparentize(55%), stroke: none)

  // ================= 右侧三个 DNA/凋亡框 + 图标 + 括号 =================
  obox(975, 225, 1235, 258, [DNA 双链断裂], purple)
  obox(975, 290, 1235, 323, [DNA 片段化], purple)
  obox(975, 365, 1235, 398, [凋亡], purple)
  // 断链图标
  dsdna(905, 242)
  // DNA 碎片图标
  for (dx, dy, a) in ((-22, -8, 20deg), (-4, -14, -15deg), (14, -6, 35deg), (-16, 8, -30deg), (4, 6, 10deg), (22, 12, -10deg), (-8, 20, 40deg), (12, 22, -25deg), (30, -8, 15deg)) {
    let ca = calc.cos(a)
    let sa = calc.sin(a)
    let cx = 905 + dx
    let cy = 306 + dy
    L(cx - 8 * ca, cy - 8 * sa, cx + 8 * ca, cy + 8 * sa, fill: rgb("#6a3a6a"), th: 3pt)
    L(cx - 7 * ca + 4 * sa, cy - 7 * sa - 4 * ca, cx + 7 * ca + 4 * sa, cy + 7 * sa - 4 * ca, fill: rgb("#8a5a8a"), th: 2pt)
  }
  // 凋亡细胞图标（紫灰团 + 小泡）
  disc(905, 382, 22, fill: rgb("#9a8aaa"))
  for i in range(7) {
    let a = (i * 51 + 10) * 1deg
    disc(905 + 24 * calc.cos(a), 382 + 24 * calc.sin(a), 6, fill: rgb("#b0a0c0"))
  }
  disc(905, 382, 10, fill: rgb("#7a6a8a"))
  // 右括号
  let rb = ((890, 220), (900, 226), (900, 400), (890, 406))
  for i in range(rb.len() - 1) { L(rb.at(i).at(0), rb.at(i).at(1), rb.at(i + 1).at(0), rb.at(i + 1).at(1), fill: ink, th: 1.3pt) }
  // 紫色扇形光束（核 → 右侧）
  fpg(P(700, 322), P(885, 302), P(885, 350), fill: purple.transparentize(72%), stroke: none)
  // 黑色箭头（核 → 右）
  L(700, 325, 888, 325, fill: ink, th: 1.6pt)
  L(880, 319, 888, 325, fill: ink, th: 1.6pt)
  L(880, 331, 888, 325, fill: ink, th: 1.6pt)

  // ================= 右下：ROS production 框与图标 =================
  obox(1040, 555, 1235, 590, [ROS 生成], purple)
  // 紫色扇形光束
  fpg(P(675, 555), P(890, 548), P(890, 592), fill: purple.transparentize(72%), stroke: none)
  // 箭头
  L(675, 568, 888, 568, fill: ink, th: 1.6pt)
  L(880, 562, 888, 568, fill: ink, th: 1.6pt)
  L(880, 574, 888, 568, fill: ink, th: 1.6pt)
  // ROS 齿状圆环簇
  for (cx, cy, r) in ((950, 545, 18), (985, 560, 20), (945, 585, 16), (975, 590, 14)) {
    for i in range(10) {
      let a = i * 36deg
      L(cx + r * calc.cos(a), cy + r * calc.sin(a), cx + (r + 7) * calc.cos(a), cy + (r + 7) * calc.sin(a), fill: rgb("#7a6a8a"), th: 2pt)
    }
    disc(cx, cy, r * 0.7, fill: rgb("#e8e0f0"), stroke: rgb("#7a6a8a"), th: 1.4pt)
    disc(cx, cy, r * 0.3, fill: rgb("#a898b8"))
  }
})
