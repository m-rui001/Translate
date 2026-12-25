// 图 14.3 基于 DNA 方法研究寄生虫的多种应用（多样性、系统发育、分布、生活史）
// 原图 1250 × 1037 px。五个半透明浅蓝大圆（DIVERSITY / PHYLOGENY / 中心圆 /
// DISTRIBUTION / LIFE HISTORY）相互叠加，重叠处颜色自然加深（与原图叠色一致）。
// 圆内寄生虫、DNA 双螺旋、进化树、生活史宿主（螺、鱼、鸟）与河道均为显式矢量手绘。
#set page(width: 13.0cm, height: 10.785cm, margin: 0pt)
#set text(font: ("Segoe UI", "Arial"), size: 7.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1037
#let u = 13.0cm / W
#let P(x, y) = (x * u, -(y * u))
#let px = 13.0cm / W // 1 原图像素对应的长度（用于按 px 给线宽）

// 调色板（由原图取样）
#let INK = rgb("#1b1b1b")       // 近黑描边
#let TEAL = rgb("#1bb7b2")      // 青绿色（虫体/液体）
#let BLUE = rgb("#4a5a9a")      // 深蓝（孢子/卵）
#let PURPLE = rgb("#6a5a9a")
#let YELLOW = rgb("#f5c26b")
#let RIVER = rgb("#7bcdce")     // 河道
#let RUNG = rgb("#d4695f")      // DNA 碱基对横档（红）
#let CIPHYL = rgb(58, 170, 195).transparentize(68%) // 大圆：0.32 不透明度，重叠自然变深

// 文字：居中锚点，坐标为原图文字上缘
#let T(x, y, body, size: 10pt, fill: INK) = draw.content(
  P(x, y), text(size: size, weight: "bold", fill: fill, body), anchor: "north",
)

// 旋转椭圆：rx/ry 半径，ang 旋转角（度），fill 填充，th 描边线宽（px）
#let ell(cx, cy, rx, ry, ang: 0, fill: white, th: 1.3pt, stroke: INK) = {
  let rad = ang * 1deg
  let pts = range(0, 48).map(i => {
    let t = i / 48 * 2 * calc.pi
    let ex = rx * calc.cos(t)
    let ey = ry * calc.sin(t)
    (cx + ex * calc.cos(rad) - ey * calc.sin(rad), cy + ex * calc.sin(rad) + ey * calc.cos(rad))
  })
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: (paint: stroke, thickness: th))
}

// 旋转矩形（细菌/棒状体）：中心 (cx,cy)，长 L、宽 Wd，旋转角 ang（度）
#let rod(cx, cy, L, Wd, ang: 0, fill: white, th: 1.2pt, stroke: INK) = {
  let rad = ang * 1deg
  let c = calc.cos(rad)
  let s = calc.sin(rad)
  let pts = ((-L / 2, -Wd / 2), (L / 2, -Wd / 2), (L / 2, Wd / 2), (-L / 2, Wd / 2)).map(q => (
    cx + q.at(0) * c - q.at(1) * s,
    cy + q.at(0) * s + q.at(1) * c,
  ))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: (paint: stroke, thickness: th))
}

// Catmull-Rom 样条采样：把少量控制点变成平滑折线（供虫体/箭头使用）
#let cr(pts, n: 8) = {
  let out = ()
  let k = pts.len()
  for i in range(0, k - 1) {
    let p0 = pts.at(if i == 0 { 0 } else { i - 1 })
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = pts.at(if i + 2 < k { i + 2 } else { k - 1 })
    for j in range(0, n) {
      let t = j / n
      let t2 = t * t
      let t3 = t2 * t
      let f = (q, a, b, c, d) => 0.5 * (2 * b + (-a + c) * t + (2 * a - 5 * b + 4 * c - d) * t2 + (-a + 3 * b - 3 * c + d) * t3)
      out.push((
        f(0, p0.at(0), p1.at(0), p2.at(0), p3.at(0)),
        f(0, p0.at(1), p1.at(1), p2.at(1), p3.at(1)),
      ))
    }
  }
  out.push(pts.last())
  out
}

// 波浪虫体：黑色外轮廓 + 青色内部（粗描边近似虫体并体现在描线）
#let worm(pts, w: 8, col: TEAL, outline: 3.2) = {
  let pl = cr(pts)
  draw.line(..pl.map(p => P(p.at(0), p.at(1))), stroke: (paint: INK, thickness: (w + outline) * px, cap: "round", join: "round"))
  draw.line(..pl.map(p => P(p.at(0), p.at(1))), stroke: (paint: col, thickness: w * px, cap: "round", join: "round"))
}

// 纤毛虫/带刺椭圆：椭圆外缘放射状短刺（每 13° 一根）
#let ciliate(cx, cy, rx, ry, ang: 0, fill: white, n: 26, sp: 5) = {
  ell(cx, cy, rx, ry, ang: ang, fill: fill, th: 1.2pt)
  let rad = ang * 1deg
  for i in range(0, n) {
    let t = i / n * 2 * calc.pi
    let ex = rx * calc.cos(t)
    let ey = ry * calc.sin(t)
    let bx = cx + ex * calc.cos(rad) - ey * calc.sin(rad)
    let by = cy + ex * calc.sin(rad) + ey * calc.cos(rad)
    // 放疗方向（椭圆法向近似）
    let nx = calc.cos(t) / rx
    let ny = calc.sin(t) / ry
    let nl = calc.sqrt(nx * nx + ny * ny)
    let dx = (nx / nl) * calc.cos(rad) - (ny / nl) * calc.sin(rad)
    let dy = (nx / nl) * calc.sin(rad) + (ny / nl) * calc.cos(rad)
    draw.line(P(bx, by), P(bx + dx * sp, by + dy * sp), stroke: (paint: INK, thickness: 0.95pt, cap: "round"))
  }
}

// 拓扑箭头（弯曲）：控制点 + 末端空心三角
#let curve-arrow(pts, tri, w: 1.5pt) = {
  let pl = cr(pts)
  draw.line(..pl.map(p => P(p.at(0), p.at(1))), stroke: (paint: INK, thickness: w, cap: "round"))
  draw.line(..tri.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: INK, thickness: w))
}

// 虾形小图标（青色甲壳类）：头在 (x,y)，朝向 ang 方向水平，体长约 80px
#let shrimp(x, y, flip: false) = {
  // 体躯主弧（黑边 + 青芯）
  let body = ((x, y), (x + 18, y - 10), (x + 40, y - 8), (x + 55, y + 2), (x + 58, y + 16), (x + 45, y + 26))
  worm(body, w: 13, col: TEAL, outline: 3)
  // 头部小圆 + 眼
  ell(x + 2, y - 2, 9, 7, ang: -20, fill: TEAL, th: 1.2pt)
  ell(x - 1, y - 5, 3.5, 3.5, ang: 0, fill: white, th: 0.9pt)
  ell(x - 1, y - 5, 1.6, 1.6, ang: 0, fill: INK, th: 0.3pt, stroke: INK)
  // 触角（两条弯须）
  draw.line(..cr(((x - 10, y - 8), (x - 26, y - 16), (x - 40, y - 24))).map(p => P(p.at(0), p.at(1))), stroke: (paint: INK, thickness: 1.0pt, cap: "round"))
  // 腹足（3 条弯曲小线）
  for k in range(0, 3) {
    draw.line(..cr(((x + 22 + k * 10, y + 4), (x + 20 + k * 10, y + 18), (x + 26 + k * 10, y + 26))).map(p => P(p.at(0), p.at(1))), stroke: (paint: INK, thickness: 1.0pt, cap: "round"))
  }
  // 尾扇（浅灰三角）
  draw.line(..((x + 40, y + 22), (x + 64, y + 28), (x + 48, y + 36)).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#e8ecec"), stroke: (paint: INK, thickness: 1.0pt))
}

#context canvas({
  // 白色满幅底板
  draw.rect((0pt, 0pt), (13.0cm, -10.785cm), fill: white, stroke: none)

  // ───────────── 五个半透明大圆（位置/半径由原图外弧最小二乘拟合） ─────────────
  draw.circle(P(227.5, 227), radius: 224.5 * u, fill: CIPHYL, stroke: none)   // 左上：DIVERSITY
  draw.circle(P(1021.5, 227), radius: 224.5 * u, fill: CIPHYL, stroke: none)  // 右上：PHYLOGENY
  draw.circle(P(630, 518), radius: 334 * u, fill: CIPHYL, stroke: none)       // 中央大圆（DNA 与虫体）
  draw.circle(P(241, 808), radius: 236 * u, fill: CIPHYL, stroke: none)       // 左下：DISTRIBUTION
  draw.circle(P(1020.5, 809), radius: 224 * u, fill: CIPHYL, stroke: none)    // 右下：LIFE HISTORY

  // ───────────── DISTRIBUTION 圆内的河道（粗圆头描线组成，宽 ≈40px） ─────────────
  let river = (pts) => draw.line(
    ..cr(pts).map(p => P(p.at(0), p.at(1))),
    stroke: (paint: RIVER, thickness: 40 * px, cap: "round", join: "round"),
  )
  river(((5, 762), (45, 738), (85, 712), (120, 682), (150, 654), (178, 646), (212, 648), (245, 663), (278, 684), (315, 697), (360, 702), (405, 703), (440, 698))) // 上部大弧
  river(((5, 762), (40, 775), (68, 800), (78, 838), (78, 880), (84, 920), (100, 955), (125, 985), (160, 1005)))                                  // 左侧下行
  river(((98, 808), (145, 848), (195, 888), (240, 925), (280, 958), (310, 982)))                                                                // 左下斜行
  river(((150, 1005), (190, 1008), (225, 996), (262, 972), (300, 940), (340, 908), (385, 885), (430, 874), (478, 872)))                          // 底部→右侧分支
  river(((255, 952), (285, 918), (325, 895), (365, 880), (410, 874), (450, 872)))                                                               // 与右支汇合的岔道

  // ═════════════ 左上圆：DIVERSITY ═════════════
  // 1) 青色小虾
  shrimp(268, 64)
  // 2) 各类卵/孢子（旋转椭圆）
  ell(158, 83, 32, 17, ang: -20, fill: TEAL, th: 1.4pt)
  ell(146, 75, 8, 6.5, ang: -20, fill: white, th: 1.0pt)
  ell(164, 88, 8, 6.5, ang: -20, fill: white, th: 1.0pt)
  ell(73, 95, 18, 11, ang: 45, fill: BLUE, th: 1.3pt)
  ell(77, 90, 5, 5, ang: 0, fill: white, th: 0.8pt)
  ell(365, 123, 29, 15, ang: 5, fill: white, th: 1.4pt)
  ell(362, 117, 6, 6, ang: 0, fill: TEAL, th: 0.8pt)
  ell(373, 125, 6, 6, ang: 0, fill: TEAL, th: 0.8pt)
  ell(270, 126, 19, 12, ang: -25, fill: white, th: 1.2pt)
  ell(261, 131, 3.6, 3.6, ang: 0, fill: TEAL, th: 0.5pt)
  ell(272, 122, 3.6, 3.6, ang: 0, fill: BLUE, th: 0.5pt)
  ell(279, 128, 3.6, 3.6, ang: 0, fill: PURPLE, th: 0.5pt)
  ell(281, 121, 2.4, 2.4, ang: 0, fill: YELLOW, th: 0.4pt)
  // 3) 纤毛虫与白/青团块
  ciliate(194, 161, 22, 16, ang: 0, fill: white, n: 28, sp: 5)
  ell(373, 171, 20, 13, ang: 0, fill: white, th: 1.3pt)
  ell(377, 176, 10, 6, ang: 0, fill: TEAL, th: 0.9pt)
  ciliate(135, 250, 23, 15, ang: -8, fill: TEAL, n: 28, sp: 5)
  ciliate(290, 268, 22, 17, ang: 15, fill: white, n: 28, sp: 5)
  // 4) 白色幼虫（青色三角尾 + 波浪体内线 + 青色眼点）
  ell(198, 290, 24, 23, ang: 10, fill: white, th: 1.3pt)
  draw.line(..cr(((213, 288), (222, 300), (216, 315), (224, 324))).map(p => P(p.at(0), p.at(1))), stroke: (paint: INK, thickness: 1.2pt, cap: "round"))
  draw.line(P(213, 288), P(216, 315), stroke: (paint: INK, thickness: 1.2pt, cap: "round"))
  for k in range(0, 3) {
    draw.line(..cr(((188 + k * 6, 274), (180 + k * 6, 286), (190 + k * 6, 296))).map(p => P(p.at(0), p.at(1))), stroke: (paint: INK, thickness: 1.0pt, cap: "round"))
  }
  draw.line(..((172, 295), (184, 280), (187, 312)).map(p => P(p.at(0), p.at(1))), close: true, fill: TEAL, stroke: (paint: INK, thickness: 1.0pt))
  ell(213, 287, 5, 5, ang: 0, fill: TEAL, th: 1.0pt)
  // 5) 两条弯曲青虫
  worm(((50, 233), (52, 250), (45, 268), (38, 282), (42, 292), (58, 288), (66, 276), (68, 294), (78, 302), (91, 296)), w: 8)
  worm(((352, 208), (341, 226), (346, 242), (365, 252), (390, 252), (408, 240), (414, 224), (404, 215), (390, 224), (392, 245), (402, 262), (396, 283), (375, 290), (350, 290), (338, 305), (340, 324)), w: 8)
  // 6) 底部两个卵
  ell(139, 355, 17, 28, ang: 12, fill: TEAL, th: 1.4pt)
  ell(134, 345, 6, 8, ang: 12, fill: white, th: 0.9pt)
  ell(146, 353, 6, 8, ang: 12, fill: white, th: 0.9pt)
  ell(255, 392, 25, 17, ang: -28, fill: white, th: 1.4pt)
  ell(267, 379, 4.5, 4.5, ang: 0, fill: YELLOW, th: 0.6pt)
  ell(262, 390, 4.5, 4.5, ang: 0, fill: PURPLE, th: 0.6pt)
  ell(252, 388, 4.5, 4.5, ang: 0, fill: BLUE, th: 0.6pt)
  ell(242, 400, 4.5, 4.5, ang: 0, fill: TEAL, th: 0.6pt)
  // 7) 散布的棒状细菌
  for it in (
    (346, 67, 22, 7, 0, white), (34, 139, 16, 6, 80, white), (88, 149, 30, 8, 80, white),
    (130, 141, 12, 5, 65, white), (52, 156, 22, 7, 0, white), (62, 172, 14, 6, 40, white),
    (96, 173, 24, 7, -50, white), (104, 196, 16, 5, -15, white), (71, 200, 14, 5, -10, white),
    (26, 205, 14, 5, 85, white), (352, 142, 26, 8, 65, white), (421, 185, 22, 6, 0, white),
    (428, 201, 18, 5, 5, white), (216, 281, 16, 5, -20, white), (250, 356, 26, 8, -18, TEAL),
    (350, 355, 26, 7, 80, white), (93, 338, 24, 6, 0, white), (179, 375, 12, 5, 85, white),
    (226, 356, 12, 5, -55, white),
  ) {
    rod(it.at(0), it.at(1), it.at(2), it.at(3), ang: it.at(4), fill: it.at(5), th: 1.2pt)
  }

  // ═════════════ 右上圆：PHYLOGENY ═════════════
  // 1) 系统发育树：白底黑框叶节点 + 黑折线
  let bar(x0, y0, x1, y1) = draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: INK, thickness: 1.3pt))
  let seg(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: INK, thickness: 1.3pt))
  bar(1056, 141, 1140, 151)
  bar(1056, 156, 1140, 166)
  bar(1056, 172, 1140, 182)
  bar(1145, 238, 1228, 248)
  bar(1145, 254, 1228, 264)
  bar(1145, 270, 1228, 280)
  bar(1062, 271, 1128, 290)
  bar(1062, 302, 1128, 321)
  // 树的枝干（根在左，向右分叉）
  seg(((997, 160), (997, 290)))
  seg(((997, 160), (1048, 160), (1048, 146), (1056, 146)))
  seg(((1048, 146), (1048, 177)))
  seg(((1048, 161), (1056, 161)))
  seg(((1048, 177), (1056, 177)))
  seg(((997, 290), (1038, 290), (1038, 258), (1136, 258)))
  seg(((1038, 258), (1038, 312)))
  seg(((1136, 243), (1136, 275)))
  seg(((1136, 243), (1145, 243)))
  seg(((1136, 258), (1145, 258)))
  seg(((1136, 275), (1145, 275)))
  seg(((1038, 281), (1055, 281), (1055, 312)))
  seg(((1055, 281), (1062, 281)))
  seg(((1055, 312), (1062, 312)))
  // 2) 放大镜：黑框圆 + 青色手柄
  draw.line(..((940, 284), (949, 274), (997, 324), (981, 334)).map(p => P(p.at(0), p.at(1))), close: true, fill: TEAL, stroke: (paint: INK, thickness: 1.4pt))
  draw.line(P(932, 288), P(945, 276), stroke: (paint: INK, thickness: 3.0pt, cap: "round"))
  draw.circle(P(915, 268), radius: 31 * u, fill: white, stroke: (paint: INK, thickness: 1.5pt))
  // 3) 穿过放大镜的青色线虫
  worm(((906, 207), (896, 226), (878, 234), (860, 241), (851, 254), (850, 270), (860, 283), (878, 292), (893, 303), (901, 315), (895, 325)), w: 8)
  worm(((862, 275), (880, 270), (900, 262), (922, 254), (938, 262), (942, 275), (932, 287), (912, 291), (893, 288), (876, 280), (862, 275)), w: 8)
  // 4) 右下白色卵（两个青色卵裂球）
  ell(832, 452, 50, 37, ang: -12, fill: white, th: 1.5pt)
  ell(812, 438, 12, 10, ang: -20, fill: TEAL, th: 1.0pt)
  ell(836, 462, 12, 10, ang: -20, fill: TEAL, th: 1.0pt)
  // 5) 左侧白色大卵（4 个彩色卵裂球：青、蓝、黄、蓝）
  ell(648, 282, 68, 39, ang: 38, fill: white, th: 1.5pt)
  ell(612, 260, 11, 9, ang: 38, fill: TEAL, th: 1.0pt)
  ell(640, 244, 10, 9, ang: 38, fill: BLUE, th: 1.0pt)
  ell(680, 274, 11, 10, ang: 38, fill: YELLOW, th: 1.0pt)
  ell(652, 298, 10, 9, ang: 38, fill: BLUE, th: 1.0pt)

  // ═════════════ 中央大圆：DNA 双螺旋、裂体吸虫、卵与细菌 ═════════════
  // 1) DNA 双螺旋：两条正弦主链（粗黑）+ 红色碱基对横档
  let hx(y) = 624.5 - 54 * calc.cos(calc.pi * (y - 405) / 110)
  let hy(y) = 624.5 + 54 * calc.cos(calc.pi * (y - 405) / 110)
  for yy in range(0, 16).map(i => 418 + i * 14) {
    let a = hx(yy)
    let b = hy(yy)
    if calc.abs(a - b) > 13 {
      // 横档略缩进，避免压到两条粗主链
      let xa = if a < b { a + 7 } else { a - 7 }
      let xb = if a < b { b - 7 } else { b + 7 }
      draw.line(P(xa, yy), P(xb, yy), stroke: (paint: RUNG, thickness: 1.5pt))
    }
  }
  let s1 = range(0, 49).map(i => { let y = 405 + i / 48 * 240; (hx(y), y) })
  let s2 = range(0, 49).map(i => { let y = 405 + i / 48 * 240; (hy(y), y) })
  draw.line(..s1.map(p => P(p.at(0), p.at(1))), stroke: (paint: INK, thickness: 3.6pt, cap: "round", join: "round"))
  draw.line(..s2.map(p => P(p.at(0), p.at(1))), stroke: (paint: INK, thickness: 3.6pt, cap: "round", join: "round"))
  // 2) 左上白色裂体吸虫样虫体（波浪体内线 + 青色三角尾）
  ell(390, 533, 40, 34, ang: 15, fill: white, th: 1.4pt)
  for k in range(0, 3) {
    draw.line(..cr(((372 + k * 11, 506), (362 + k * 11, 524), (376 + k * 11, 540), (366 + k * 11, 558))).map(p => P(p.at(0), p.at(1))), stroke: (paint: INK, thickness: 1.3pt, cap: "round"))
  }
  draw.line(..((418, 546), (472, 541), (434, 574)).map(p => P(p.at(0), p.at(1))), close: true, fill: TEAL, stroke: (paint: INK, thickness: 1.2pt))
  // 3) 两条白色卵（青色分裂球）
  ell(640, 447, 45, 32, ang: 8, fill: white, th: 1.5pt)
  ell(628, 440, 11, 9, ang: 10, fill: TEAL, th: 1.0pt)
  ell(650, 452, 8, 6, ang: 10, fill: TEAL, th: 1.0pt)
  // 4) 右侧棒状细菌（白 / 青 / 深蓝）
  for it in (
    (758, 570, 45, 11, -20, white), (771, 620, 12, 42, 95, white), (799, 601, 26, 8, -35, TEAL),
    (742, 634, 18, 7, 8, BLUE), (450, 555, 34, 8, -15, TEAL), (437, 586, 12, 6, 80, white),
    (447, 546, 14, 5, 70, white),
  ) {
    rod(it.at(0), it.at(1), it.at(2), it.at(3), ang: it.at(4), fill: it.at(5), th: 1.2pt)
  }
  // 5) 中央下方两条青色线虫
  worm(((507, 662), (514, 680), (530, 695), (543, 712), (538, 730), (520, 742), (502, 752), (497, 770), (504, 786), (522, 788), (532, 780)), w: 8)
  worm(((625, 735), (607, 744), (600, 760), (612, 774), (632, 784), (638, 800), (625, 812), (605, 818), (600, 832)), w: 8)

  // ═════════════ 左下圆：DISTRIBUTION（河道上的寄生虫与细菌） ═════════════
  // 河道上部小图标
  ell(180, 655, 11, 7, ang: 45, fill: BLUE, th: 1.1pt)
  ell(182, 652, 3, 3, ang: 0, fill: white, th: 0.6pt)
  ciliate(135, 680, 16, 11, ang: 0, fill: white, n: 20, sp: 4)
  ell(243, 680, 19, 11, ang: -10, fill: white, th: 1.3pt)
  ell(239, 677, 5, 5, ang: 0, fill: TEAL, th: 0.7pt)
  ell(248, 684, 5, 5, ang: 0, fill: TEAL, th: 0.7pt)
  ell(270, 692, 14, 9, ang: -15, fill: white, th: 1.2pt)
  ell(265, 694, 2.6, 2.6, ang: 0, fill: TEAL, th: 0.4pt)
  ell(271, 689, 2.6, 2.6, ang: 0, fill: PURPLE, th: 0.4pt)
  ell(276, 694, 2.6, 2.6, ang: 0, fill: YELLOW, th: 0.4pt)
  ell(310, 700, 13, 8, ang: 0, fill: white, th: 1.2pt)
  ell(307, 698, 4, 4, ang: 0, fill: TEAL, th: 0.6pt)
  ell(314, 702, 4, 4, ang: 0, fill: TEAL, th: 0.6pt)
  shrimp(398, 690)
  // 河道左半部小图标
  ell(72, 750, 18, 12, ang: -30, fill: white, th: 1.3pt)
  ell(66, 753, 3.5, 3.5, ang: 0, fill: TEAL, th: 0.5pt)
  ell(76, 746, 3.5, 3.5, ang: 0, fill: BLUE, th: 0.5pt)
  ell(80, 756, 3.5, 3.5, ang: 0, fill: PURPLE, th: 0.5pt)
  ell(67, 742, 3.0, 3.0, ang: 0, fill: YELLOW, th: 0.5pt)
  ciliate(65, 800, 14, 10, ang: 0, fill: TEAL, n: 18, sp: 4)
  ciliate(108, 822, 18, 9, ang: 0, fill: white, n: 22, sp: 4)
  shrimp(86, 836)
  ell(90, 945, 14, 22, ang: 10, fill: TEAL, th: 1.3pt)
  ell(86, 938, 5, 7, ang: 10, fill: white, th: 0.8pt)
  ell(95, 947, 5, 7, ang: 10, fill: white, th: 0.8pt)
  ciliate(235, 965, 20, 15, ang: 0, fill: white, n: 26, sp: 5)
  ell(285, 985, 18, 12, ang: 0, fill: white, th: 1.2pt)
  ell(288, 987, 8, 5, ang: 0, fill: TEAL, th: 0.8pt)
  // 右侧分支上的小线虫
  worm(((398, 878), (402, 866), (412, 861), (420, 869), (415, 880), (405, 882)), w: 4, outline: 2)
  // 散布棒状细菌
  for it in (
    (345, 698, 20, 5, 60, white), (400, 698, 22, 5, 0, white), (85, 718, 10, 5, 85, white),
    (48, 755, 18, 5, 45, white), (170, 808, 22, 5, 5, white), (88, 865, 10, 5, 85, white),
    (82, 886, 18, 6, 0, white), (95, 906, 10, 5, 45, white), (155, 950, 22, 5, 0, white),
    (140, 975, 10, 5, 60, white), (170, 986, 10, 5, 60, white), (210, 942, 24, 5, -25, TEAL),
    (225, 955, 16, 5, 0, white), (300, 1010, 12, 5, 80, white), (195, 910, 24, 5, 70, white),
    (280, 892, 18, 5, 0, white), (355, 852, 12, 5, 30, white),
  ) {
    if it.at(0) < 350 { rod(it.at(0), it.at(1), it.at(2), it.at(3), ang: it.at(4), fill: it.at(5), th: 1.2pt) }
  }

  // ═════════════ 右下圆：LIFE HISTORY（螺→鱼→鸟→螺 循环） ═════════════
  // 1) 螺：青色腹足 + 白色螺壳（左端螺旋纹）
  // 腹足/头（粗描边曲线）
  let snailBody = ((918, 690), (950, 694), (995, 694), (1030, 688), (1050, 678), (1060, 664), (1056, 654))
  draw.line(..cr(snailBody).map(p => P(p.at(0), p.at(1))), stroke: (paint: INK, thickness: 25 * px, cap: "round", join: "round"))
  draw.line(..cr(snailBody).map(p => P(p.at(0), p.at(1))), stroke: (paint: TEAL, thickness: 20 * px, cap: "round", join: "round"))
  // 触角（两根）
  draw.line(P(1049, 657), P(1052, 625), stroke: (paint: INK, thickness: 1.3pt, cap: "round"))
  draw.line(P(1057, 654), P(1072, 630), stroke: (paint: INK, thickness: 1.3pt, cap: "round"))
  // 白色螺壳 + 螺旋纹
  ell(978, 656, 60, 24, ang: -12, fill: white, th: 1.5pt)
  for k in range(0, 4) {
    let sx = 926 + k * 7
    draw.line(..cr(((sx, 671 - k * 2), (sx + 4, 654 - k * 2), (sx + 16, 641 + k), (sx + 28, 649 + k))).map(p => P(p.at(0), p.at(1))), stroke: (paint: INK, thickness: 1.2pt, cap: "round"))
  }
  // 2) 鱼（青色体背 + 白色腹/头 + 白色尾鳍、背鳍）
  let fishBody = ((1072, 852), (1086, 840), (1110, 828), (1160, 826), (1210, 830), (1218, 850), (1200, 862), (1160, 868), (1115, 870), (1086, 865))
  draw.line(..fishBody.map(p => P(p.at(0), p.at(1))), close: true, fill: TEAL, stroke: (paint: INK, thickness: 1.5pt))
  // 白色头部与腹
  draw.line(..((1072, 852), (1088, 844), (1102, 850), (1106, 862), (1090, 866), (1076, 858)).map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: INK, thickness: 1.4pt))
  // 体侧白色亮线
  draw.line(..cr(((1110, 846), (1140, 842), (1175, 840), (1200, 838))).map(p => P(p.at(0), p.at(1))), stroke: (paint: white, thickness: 1.4pt, cap: "round"))
  // 尾鳍
  draw.line(..((1214, 850), (1245, 820), (1238, 846), (1248, 874), (1218, 858)).map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: INK, thickness: 1.4pt))
  // 背鳍
  draw.line(..((1118, 828), (1126, 812), (1158, 814), (1152, 829)).map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: INK, thickness: 1.3pt))
  // 腹鳍（两小三角）
  draw.line(..((1148, 868), (1152, 878), (1162, 868)).map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: INK, thickness: 1.2pt))
  draw.line(..((1174, 867), (1180, 876), (1188, 866)).map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: INK, thickness: 1.2pt))
  ell(1092, 846, 4, 4, ang: 0, fill: INK, th: 0.4pt, stroke: INK)
  // 3) 鸟（白头、青翅、黑喙、白腹）
  ell(888, 898, 40, 34, ang: -20, fill: white, th: 1.5pt)
  // 尾部（白色小三角，向左伸出）
  draw.line(..((828, 922), (848, 904), (850, 932)).map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: INK, thickness: 1.4pt))
  // 青翅
  let wing = ((832, 915), (848, 890), (872, 878), (898, 876), (906, 892), (892, 910), (862, 922))
  draw.line(..cr(((832, 915), (848, 890), (872, 878), (898, 876), (906, 892), (892, 910), (862, 922), (832, 915))).map(p => P(p.at(0), p.at(1))), close: true, fill: TEAL, stroke: (paint: INK, thickness: 1.3pt))
  // 翅上白色羽纹
  for k in range(0, 3) {
    draw.line(..cr(((864 + k * 8, 888 + k * 2), (874 + k * 8, 892 + k * 2), (880 + k * 8, 900 + k * 2))).map(p => P(p.at(0), p.at(1))), stroke: (paint: white, thickness: 1.1pt, cap: "round"))
  }
  // 头、眼、喙
  draw.circle(P(913, 858), radius: 27 * u, fill: white, stroke: (paint: INK, thickness: 1.5pt))
  draw.line(..((936, 860), (975, 870), (936, 877)).map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: INK, thickness: 1.4pt))
  ell(922, 850, 4, 4, ang: 0, fill: INK, th: 0.4pt, stroke: INK)
  // 腿与脚
  draw.line(P(888, 930), P(884, 954), stroke: (paint: INK, thickness: 1.5pt, cap: "round"))
  draw.line(P(902, 930), P(904, 954), stroke: (paint: INK, thickness: 1.5pt, cap: "round"))
  draw.line(P(872, 956), P(884, 954), stroke: (paint: INK, thickness: 1.5pt, cap: "round"))
  draw.line(P(904, 954), P(925, 956), stroke: (paint: INK, thickness: 1.5pt, cap: "round"))
  // 4) 三个弧形箭头（顺时针：螺→鱼→鸟→螺）
  curve-arrow(((1040, 688), (1062, 700), (1085, 722), (1098, 748)), ((1092, 752), (1105, 772), (1113, 752)))
  curve-arrow(((1128, 912), (1085, 935), (1035, 950), (995, 952)), ((996, 944), (978, 952), (996, 960)))
  curve-arrow(((887, 905), (880, 865), (883, 800), (892, 748)), ((884, 748), (895, 731), (903, 750)))

  // ───────────── 四个主题标题（最后绘制，压在图标/枝干之上，与原图层次一致） ─────────────
  T(224, 207, [多样性])
  T(1020, 207, [系统发育])
  T(250, 791, [分布])
  T(1014, 789, [生活史])
})
