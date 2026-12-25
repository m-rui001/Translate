// =====================================================================
// 图 5.14 —— G2 期阻滞（G2 block）与肿瘤持续低剂量率照射示意
// 原图：fig_5.14.png（934×909 px）
// 纯 CeTZ 手绘：上部两个细胞周期环与锁图标，下部肿瘤细胞团、
// 人体结肠癌示意、放射源盘与波浪箭头。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 934
#let H = 909
#let wcm = 14
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 环形扇区：屏幕坐标 y 向下，角度从 +x 顺时针增大
#let sector(cx, cy, outer, inner, start, stop, color) = {
  let n = 48
  let pts = ()
  for i in range(n + 1) {
    let a = (start + (stop - start) * i / n) * 1deg
    pts.push(P(cx + outer * calc.cos(a), cy + outer * calc.sin(a)))
  }
  for i in range(n + 1) {
    let a = (stop - (stop - start) * i / n) * 1deg
    pts.push(P(cx + inner * calc.cos(a), cy + inner * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: color, stroke: none)
}

// 细胞周期环：G1 深灰（右+下）、S 浅蓝（左）、G2 蓝（左上）、M 紫（上）
#let cell-cycle(cx, cy, outer, inner) = {
  sector(cx, cy, outer, inner, 305, 505, rgb("#5b5b5b"))  // G1: -55° → 145°
  sector(cx, cy, outer, inner, 148, 205, rgb("#bdd7ee"))  // S
  sector(cx, cy, outer, inner, 207, 255, rgb("#2e75b6"))  // G2
  sector(cx, cy, outer, inner, 258, 303, rgb("#b82d8a"))  // M
  draw.circle(P(cx, cy), radius: inner * u, fill: white, stroke: none)
}

// 环内一圈粉色细胞
#let ring-cells(cx, cy, r, n: 16) = {
  for i in range(n) {
    let a = i / n * 360deg
    let x = cx + r * calc.cos(a)
    let y = cy + r * calc.sin(a)
    draw.circle(P(x, y), radius: 10 * u, fill: rgb("#f4b6d2"), stroke: rgb("#d987b1"))
    draw.circle(P(x, y), radius: 4.5 * u, fill: rgb("#c65a9a"), stroke: none)
  }
}

#let px-drop(cx, cy, r, n: 16) = {
  for i in range(n) {
    let a = i / n * 360deg
    draw.circle(P(cx + r * calc.cos(a), cy + r * calc.sin(a)), radius: 10 * u, fill: rgb("#f4b6d2"), stroke: rgb("#d987b1"))
    draw.circle(P(cx + r * calc.cos(a), cy + r * calc.sin(a)), radius: 4.5 * u, fill: rgb("#c65a9a"), stroke: none)
  }
}

#context canvas({
  // 白色底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 上部：G2 block 锁图标圆 ----------
  draw.circle(P(329, 78), radius: 78 * u, fill: white, stroke: rgb("#9aa4b0"))
  T(329, 18, [G2 期阻滞], size: 11pt, weight: "bold")
  // 挂锁：锁身 + 锁梁
  draw.rect(P(306, 74), P(352, 116), fill: white, stroke: 1.3pt, radius: 3pt)
  draw.line(P(314, 74), P(314, 54), P(344, 54), P(344, 74), stroke: 1.3pt)
  draw.circle(P(329, 92), radius: 4.5 * u, fill: black, stroke: none)
  draw.rect(P(327, 92), P(331, 106), fill: black, stroke: none)

  // ---------- 左侧周期环 ----------
  cell-cycle(166, 236, 94, 58)
  ring-cells(166, 236, 46)
  T(166, 236, [细胞], size: 9pt, weight: "bold")
  T(160, 122, [M], size: 10pt, fill: rgb("#b82d8a"))
  T(40, 170, [G2], size: 10pt, fill: rgb("#2e75b6"))
  T(46, 330, [S], size: 10pt, fill: rgb("#6fa8dc"))
  T(296, 310, [G1], size: 10pt, fill: rgb("#444444"))

  // 中间箭头
  draw.line(P(294, 236), P(425, 236), stroke: 5pt)
  draw.line(P(425, 236), P(405, 220), stroke: 5pt)
  draw.line(P(425, 236), P(405, 252), stroke: 5pt)

  // ---------- 右侧阻塞周期环 ----------
  cell-cycle(620, 248, 94, 58)
  ring-cells(620, 248, 46)
  T(630, 132, [M], size: 10pt, fill: rgb("#b82d8a"))
  T(494, 314, [S], size: 10pt, fill: rgb("#6fa8dc"))
  T(746, 322, [G1], size: 10pt, fill: rgb("#444444"))
  // G2 圆与堆积细胞
  draw.circle(P(500, 214), radius: 22 * u, fill: white, stroke: rgb("#9bb7cc"))
  T(500, 214, [G2], size: 9pt, fill: rgb("#2e75b6"))
  for (dx, dy) in ((0, 0), (14, -8), (-10, 14), (10, 16), (26, 8), (0, 28), (-18, -6), (18, 26)) {
    draw.circle(P(536 + dx, 236 + dy), radius: 8 * u, fill: rgb("#f4b6d2"), stroke: rgb("#d987b1"))
    draw.circle(P(536 + dx, 236 + dy), radius: 3.5 * u, fill: rgb("#c65a9a"), stroke: none)
  }
  // 虚线指向
  for (x1, y1, x2, y2) in ((286, 62, 298, 190), (350, 132, 478, 202)) {
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: rgb("#666666"), thickness: 0.8pt, dash: (2pt, 2pt)))
  }

  // 左环到肿瘤的虚线
  for (x1, y1, x2, y2) in ((140, 332, 128, 488), (210, 326, 236, 490)) {
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: rgb("#666666"), thickness: 0.8pt, dash: (2pt, 2pt)))
  }

  // ---------- 左下：Tumor 细胞团 ----------
  draw.circle(P(152, 615), radius: 98 * u, fill: white, stroke: rgb("#222222"))
  let cells = (
    (120, 560, 26, rgb("#c06a9e")), (160, 552, 28, rgb("#8e3d70")), (195, 575, 26, rgb("#c06a9e")),
    (145, 600, 30, rgb("#a04c80")), (105, 600, 24, rgb("#8e3d70")), (190, 615, 27, rgb("#8e3d70")),
    (132, 648, 27, rgb("#c06a9e")), (172, 655, 26, rgb("#a04c80")), (155, 592, 28, rgb("#d391b8")),
  )
  for (x, y, r, col) in cells {
    draw.circle(P(x, y), radius: r * u, fill: col, stroke: rgb("#7a2f5c"))
    draw.circle(P(x - 4, y - 4), radius: r * 0.45 * u, fill: rgb("#6b2a52"), stroke: none)
  }
  draw.circle(P(172, 536), radius: 27 * u, fill: rgb("#e3c5db"), stroke: rgb("#8e6b83"))
  draw.circle(P(172, 536), radius: 17 * u, fill: rgb("#c792b8"), stroke: none)
  T(152, 738, [肿瘤], size: 10.5pt, weight: "bold")

  // 肿瘤到人体的虚线
  for (x1, y1, x2, y2) in ((224, 578, 342, 548), (230, 680, 342, 700)) {
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: rgb("#666666"), thickness: 0.8pt, dash: (2pt, 2pt)))
  }

  // ---------- 中下：人体结肠癌示意 ----------
  draw.rect(P(342, 542), P(618, 898), fill: rgb("#e8f3fa"), stroke: rgb("#333333"), radius: 2pt)
  // 躯干侧轮廓（浅蓝竖线）
  draw.line(P(366, 556), P(366, 884), stroke: (paint: rgb("#aacbe0"), thickness: 2pt))
  draw.line(P(594, 556), P(594, 884), stroke: (paint: rgb("#aacbe0"), thickness: 2pt))
  // 结肠（粉色管状）
  let colon = (
    (420, 570), (420, 610), (422, 660), (430, 700), (448, 726), (480, 738),
    (515, 740), (545, 730), (560, 706), (566, 680), (568, 748), (566, 790),
    (552, 820), (530, 840), (505, 852), (484, 852), (474, 836),
  )
  for i in range(colon.len() - 1) {
    let (x1, y1) = colon.at(i)
    let (x2, y2) = colon.at(i + 1)
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: rgb("#e08cb4"), thickness: 14pt, cap: "round", join: "round"))
  }
  // 肠袋纹理
  for i in range(0, colon.len(), step: 2) {
    let (x, y) = colon.at(i)
    draw.circle(P(x, y), radius: 6 * u, fill: rgb("#f2c3d8"), stroke: none)
  }
  T(474, 640, [结肠癌], size: 9.5pt, weight: "bold")
  // 黄色肿瘤细胞团（沿横结肠上缘）
  for (x, y) in ((420, 588), (456, 580), (498, 588), (444, 616), (482, 620), (520, 606), (470, 648), (508, 636)) {
    draw.circle(P(x, y), radius: 12 * u, fill: rgb("#f2d64b"), stroke: rgb("#333333"))
    draw.circle(P(x, y), radius: 5 * u, fill: rgb("#333333"), stroke: none)
  }
  // 中央红色肿瘤
  draw.circle(P(476, 594), radius: 18 * u, fill: rgb("#e06666"), stroke: rgb("#993333"))
  draw.circle(P(476, 594), radius: 8 * u, fill: rgb("#a93a3a"), stroke: none)

  // ---------- 右侧：放射源盘 ----------
  draw.circle(P(808, 528), radius: 48 * u, fill: rgb("#f2d64b"), stroke: 3pt)
  // 三叶草：三个黑色扇叶
  for k in range(3) {
    let a0 = (-90 + k * 120 - 30) * 1deg
    let a1 = (-90 + k * 120 + 30) * 1deg
    let pts = (P(808, 528), P(808 + 36 * calc.cos(a0), 528 + 36 * calc.sin(a0)))
    for j in range(1, 9) {
      let a = a0 + (a1 - a0) * j / 8
      pts.push(P(808 + 36 * calc.cos(a), 528 + 36 * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: rgb("#333333"), stroke: none)
  }
  draw.circle(P(808, 528), radius: 10 * u, fill: rgb("#333333"), stroke: none)
  // 外围紫色循环箭头
  draw.arc(P(808, 590), start: 200deg, stop: 340deg, radius: 62 * u, stroke: (paint: rgb("#7030a0"), thickness: 5pt))
  draw.arc(P(808, 466), start: 20deg, stop: 160deg, radius: 62 * u, stroke: (paint: rgb("#7030a0"), thickness: 5pt))
  // 波浪箭头（指向人体）
  for j in (0, 1, 2, 3, 4) {
    let y = 588 + j * 22
    let xs = (660, 676, 692, 708, 724, 740, 754)
    for i in range(xs.len() - 1) {
      let dy = if calc.rem(i, 2) == 0 { 0 } else { -5 }
      let dy2 = if calc.rem(i, 2) == 0 { -5 } else { 0 }
      draw.line(P(xs.at(i), y + dy), P(xs.at(i + 1), y + dy2), stroke: (paint: rgb("#f0c419"), thickness: 2pt))
    }
  }
  T(804, 624, [连续低剂量率], size: 8pt, weight: "bold")
  T(804, 644, [照射肿瘤体积], size: 8pt, weight: "bold")
})
