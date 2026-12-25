// =====================================================================
// 图 3.5  Amblyospora / Duboscqia / Parathelohania 在蚊与剑水蚤间的生活史
// 原图 1250 x 1102 px；坐标沿用原图像素（左上原点，y 向下）。
// 上：成蚊（经卵传播给子代幼虫）；左：感染幼虫；下左：剑水蚤（水平传播）；
// 下右：死亡幼虫与减数孢子。
// =====================================================================
#set page(width: 16cm, height: 14.106cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1102
#let u = 16cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 7.5pt, fill: black, bold: false, italic: false, anchor: "center") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: if bold { "bold" } else { "regular" }, style: if italic { "italic" } else { "normal" }, body), anchor: anchor)
#let circ(x, y, r, fill: none, stroke: none, sw: 1pt) = draw.circle(
  P(x, y), radius: r * u, fill: fill, stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke })
#let ell(x, y, rx, ry, fill: none, stroke: none, sw: 1pt, angle: 0deg) = draw.circle(
  P(x, y), radius: (rx * u, ry * u), fill: fill, stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke }, angle: angle)

// Catmull-Rom 平滑采样
#let smooth(pts, closed: true, n: 8) = {
  let m = pts.len()
  let out = ()
  let idx(i) = if closed { calc.rem(i + m, m) } else { calc.max(0, calc.min(m - 1, i)) }
  for i in (if closed { range(m) } else { range(m - 1) }) {
    let p0 = pts.at(idx(i - 1))
    let p1 = pts.at(idx(i))
    let p2 = pts.at(idx(i + 1))
    let p3 = pts.at(idx(i + 2))
    for k in range(n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let a0 = -0.5 * t3 + t2 - 0.5 * t
      let a1 = 1.5 * t3 - 2.5 * t2 + 1
      let a2 = -1.5 * t3 + 2 * t2 + 0.5 * t
      let a3 = 0.5 * t3 - 0.5 * t2
      out.push((
        a0 * p0.at(0) + a1 * p1.at(0) + a2 * p2.at(0) + a3 * p3.at(0),
        a0 * p0.at(1) + a1 * p1.at(1) + a2 * p2.at(1) + a3 * p3.at(1),
      ))
    }
  }
  if not closed { out.push(pts.at(m - 1)) }
  out
}
#let blob(pts, fill: none, stroke: 1.2pt + rgb("#4a3a1c"), n: 8) = draw.line(
  ..smooth(pts, n: n).map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
#let curve(pts, stroke: 1.2pt + rgb("#4a3a1c")) = draw.line(
  ..smooth(pts, closed: false, n: 8).map(p => P(p.at(0), p.at(1))), stroke: stroke)

// 粗红弧形箭头
#let red-arrow(pts, w: 12, head: 34) = {
  let sm = smooth(pts, closed: false, n: 12)
  draw.line(..sm.map(p => P(p.at(0), p.at(1))), stroke: w * u + rgb("#e05a55"), line-cap: "round")
  let e = sm.last()
  let b = sm.at(sm.len() - 4)
  let a = calc.atan2(e.at(1) - b.at(1), e.at(0) - b.at(0))
  let p1 = (e.at(0) - calc.cos(a - 0.5rad) * head, e.at(1) - calc.sin(a - 0.5rad) * head)
  let p2 = (e.at(0) - calc.cos(a + 0.5rad) * head, e.at(1) - calc.sin(a + 0.5rad) * head)
  let tip = (e.at(0) + calc.cos(a) * head * 0.25, e.at(1) + calc.sin(a) * head * 0.25)
  draw.line(P(tip.at(0), tip.at(1)), P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)), close: true, fill: rgb("#e05a55"), stroke: 2 * u + rgb("#e05a55"))
}

// 蚊幼虫（头朝上）：cx 为体轴 x，y0 为头顶；scale 缩放；body 主色
#let larva(cx, y0, sc: 1.0, body: rgb("#c99a4a"), dark: rgb("#a87a2e"), dead: false) = {
  // 口刷（头前向两侧散开的刚毛）
  for k in range(9) {
    let a = (-70 + k * 17) * 1deg
    let bx = cx + calc.sin(a) * 26 * sc
    let by = y0 + 6 * sc
    draw.line(P(bx, by), P(cx + calc.sin(a) * 62 * sc, y0 - 14 * sc + calc.cos(a) * 18 * sc), stroke: 1.4 * sc * u + rgb("#3a3018"))
  }
  // 触角
  draw.line(P(cx - 6 * sc, y0 + 22 * sc), P(cx - 26 * sc, y0 - 6 * sc), stroke: 2 * sc * u + rgb("#3a3018"))
  draw.line(P(cx + 6 * sc, y0 + 22 * sc), P(cx + 24 * sc, y0 - 8 * sc), stroke: 2 * sc * u + rgb("#3a3018"))
  // 头
  ell(cx, y0 + 26 * sc, 26 * sc, 22 * sc, fill: body, stroke: rgb("#5e4212"), sw: 1.4pt)
  circ(cx - 10 * sc, y0 + 24 * sc, 5 * sc, fill: rgb("#3a3018"))
  circ(cx + 10 * sc, y0 + 24 * sc, 5 * sc, fill: rgb("#3a3018"))
  // 胸部（较宽）与腹节（逐节变细）
  let segs = ((50, 30), (80, 30), (112, 27), (144, 26), (176, 25), (206, 24), (236, 22), (266, 22))
  // 主体轮廓
  blob(((cx - 34 * sc, y0 + 146 * sc), (cx - 30 * sc, y0 + 60 * sc), (cx - 28 * sc, y0 + 40 * sc), (cx, y0 + 34 * sc), (cx + 28 * sc, y0 + 40 * sc), (cx + 30 * sc, y0 + 60 * sc), (cx + 34 * sc, y0 + 146 * sc), (cx + 28 * sc, y0 + 196 * sc), (cx + 20 * sc, y0 + 250 * sc), (cx, y0 + 276 * sc), (cx - 20 * sc, y0 + 250 * sc), (cx - 28 * sc, y0 + 196 * sc)),
    fill: body, stroke: 1.5pt + rgb("#5e4212"))
  // 体节横带与两侧刚毛
  for s in segs {
    let yy = y0 + s.at(0) * sc
    let half = s.at(1) * sc
    draw.line(P(cx - half * 0.94, yy), P(cx + half * 0.94, yy), stroke: 1.4 * sc * u + rgb("#6e4a14"))
    ell(cx, yy + 8 * sc, half * 0.6, 5 * sc, fill: dark, stroke: none)
    if s.at(0) > 44 and s.at(0) < 260 {
      for side in (-1, 1) {
        for k in range(5) {
          let a = (-24 + k * 12) * 1deg
          let sx = cx + side * half * 0.95
          let sy = yy + 6 * sc
          draw.line(P(sx, sy), P(sx + side * (16 + k * 2) * sc, sy + calc.tan(a) * 12 * sc + (k - 2) * 4 * sc), stroke: 0.9 * sc * u + rgb("#4a3a1c"))
        }
      }
    }
  }
  // 呼吸管（第 8 腹节背侧向右上伸出）
  draw.line(P(cx + 12 * sc, y0 + 236 * sc), P(cx + 44 * sc, y0 + 206 * sc), stroke: 6 * sc * u + rgb("#7a5a22"))
  draw.line(P(cx + 12 * sc, y0 + 236 * sc), P(cx + 44 * sc, y0 + 206 * sc), stroke: 3 * sc * u + rgb("#c99a4a"))
  // 肛突（尾部 4 叶 + 刚毛）
  for k in range(4) {
    let bx = cx + (k - 1.5) * 10 * sc
    ell(bx, y0 + 286 * sc, 7 * sc, 15 * sc, fill: body, stroke: rgb("#5e4212"), sw: 1.2pt, angle: (k - 1.5) * 10deg)
  }
  for k in range(9) {
    let a = (-40 + k * 10) * 1deg
    draw.line(P(cx + (k - 4) * 5 * sc, y0 + 300 * sc), P(cx + calc.sin(a) * 44 * sc, y0 + 326 * sc), stroke: 0.9 * sc * u + rgb("#4a3a1c"))
  }
}

// 剑水蚤（copepod）：浅蓝半透明，长第一触角
#let copepod(cx, cy, sc: 1.0) = {
  let blue = rgb("#b4d4e2")
  let blue-d = rgb("#7fa8bc")
  // 第一触角（左右长伸）
  for side in (-1, 1) {
    let pts = ((cx + side * 24 * sc, cy - 56 * sc), (cx + side * 70 * sc, cy - 74 * sc), (cx + side * 116 * sc, cy - 78 * sc), (cx + side * 150 * sc, cy - 68 * sc), (cx + side * 168 * sc, cy - 62 * sc))
    curve(pts, stroke: 4 * sc * u + rgb("#3f6478"))
    curve(pts, stroke: 2 * sc * u + blue)
    for k in range(7) {
      let t = (k + 1) / 8
      let bx = cx + side * (24 + t * 144) * sc
      let by = cy + (-56 - t * 14) * sc
      draw.line(P(bx, by), P(bx + side * 4 * sc, by - 16 * sc), stroke: 1 * sc * u + rgb("#3f6478"))
    }
  }
  // 尾叉刚毛（底部）
  for k in range(6) {
    let a = (60 + k * 12) * 1deg
    draw.line(P(cx + (k - 2.5) * 4 * sc, cy + 124 * sc), P(cx + (k - 2.5) * 10 * sc + calc.sin(a) * 8 * sc, cy + 168 * sc), stroke: 1.1 * sc * u + rgb("#3f6478"))
  }
  // 体（头胸部 + 分节腹部）
  blob(((cx - 34 * sc, cy - 62 * sc), (cx, cy - 82 * sc), (cx + 34 * sc, cy - 62 * sc), (cx + 40 * sc, cy - 10 * sc), (cx + 30 * sc, cy + 44 * sc), (cx + 16 * sc, cy + 78 * sc), (cx + 12 * sc, cy + 118 * sc), (cx, cy + 130 * sc), (cx - 12 * sc, cy + 118 * sc), (cx - 16 * sc, cy + 78 * sc), (cx - 30 * sc, cy + 44 * sc), (cx - 40 * sc, cy - 10 * sc)),
    fill: blue, stroke: 1.6pt + rgb("#3f6478"))
  // 头胸甲高光与内部橙红色消化道
  ell(cx - 8 * sc, cy - 24 * sc, 20 * sc, 32 * sc, fill: rgb("#d8eef6"), stroke: none, angle: 12deg)
  ell(cx, cy - 8 * sc, 14 * sc, 30 * sc, fill: rgb("#e89a6a"), stroke: rgb("#b85e34"), sw: 1pt, angle: 8deg)
  // 腹节横线
  for k in range(4) {
    draw.line(P(cx - 14 * sc, cy + (64 + k * 14) * sc), P(cx + 14 * sc, cy + (64 + k * 14) * sc), stroke: 1.2 * sc * u + rgb("#3f6478"))
  }
  // 游泳足（4 对短枝）
  for k in range(4) {
    let yy = cy + (18 + k * 14) * sc
    for side in (-1, 1) {
      draw.line(P(cx + side * 32 * sc, yy), P(cx + side * 54 * sc, yy + 12 * sc), stroke: 4 * sc * u + rgb("#3f6478"))
      draw.line(P(cx + side * 32 * sc, yy), P(cx + side * 54 * sc, yy + 12 * sc), stroke: 2 * sc * u + blue)
    }
  }
  // 眼点
  circ(cx, cy - 64 * sc, 4 * sc, fill: rgb("#b84a3a"))
}

#context canvas({
  draw.rect((0pt, 0pt), (16cm, -14.106cm), fill: white, stroke: none)

  // ===================== 标题：三个属名（左上，斜体粗体） =====================
  T(140, 26, [Amblyospora], size: 9pt, bold: true, italic: true)
  T(118, 60, [Duboscqia], size: 9pt, bold: true, italic: true)
  T(140, 96, [Parathelohania], size: 9pt, bold: true, italic: true)

  // ===================== 成蚊（顶部中央） =====================
  // 翅（灰白半透明，带脉）
  blob(((560, 148), (610, 110), (676, 108), (740, 128), (782, 160), (730, 172), (664, 166), (600, 164)),
    fill: rgb("#cfd2d0"), stroke: 1.2pt + rgb("#4a4a44"))
  blob(((590, 158), (650, 132), (724, 140), (772, 166), (720, 178), (648, 176)),
    fill: rgb("#e4e6e2"), stroke: 1pt + rgb("#5a5a52"))
  for k in range(4) {
    curve(((600, 150 + k * 5), (660, 128 + k * 5), (720, 140 + k * 5), (772, 162 + k * 3)), stroke: 0.8pt + rgb("#6a6a62"))
  }
  // 腹部（棕黄，白环）
  blob(((640, 150), (690, 138), (738, 140), (748, 156), (720, 172), (672, 176), (642, 166)),
    fill: rgb("#8a6a44"), stroke: 1.2pt + rgb("#3a2e1c"))
  for x in (668, 692, 716, 736) {
    draw.line(P(x, 144), P(x + 2, 172), stroke: 3pt + rgb("#eae6da"))
  }
  // 胸（深褐）
  blob(((596, 138), (612, 114), (646, 108), (668, 124), (668, 154), (646, 170), (612, 168), (596, 154)),
    fill: rgb("#3a2e22"), stroke: 1.2pt + rgb("#1c1610"))
  // 头
  circ(586, 146, 17, fill: rgb("#3a2e22"), stroke: rgb("#1c1610"), sw: 1.2pt)
  // 触角与口器（长喙向左下）
  draw.line(P(580, 142), P(556, 118), stroke: 1.6pt + rgb("#1c1610"))
  draw.line(P(582, 154), P(560, 176), stroke: 1.6pt + rgb("#1c1610"))
  draw.line(P(576, 152), P(520, 210), stroke: 2.6pt + rgb("#1c1610"))
  draw.line(P(586, 158), P(548, 210), stroke: 1.8pt + rgb("#1c1610"))
  // 六条长腿（黑白相间）
  let legs = (
    ((604, 140), (560, 98), (532, 40), (522, 22)),
    ((612, 144), (582, 176), (560, 232), (548, 286)),
    ((626, 152), (668, 190), (712, 238), (752, 268)),
    ((642, 156), (700, 184), (758, 214), (800, 238)),
    ((650, 160), (720, 204), (776, 258), (792, 284)),
    ((618, 162), (640, 216), (662, 264), (676, 292)),
  )
  for lg in legs {
    let sm = smooth(lg, closed: false, n: 8)
    draw.line(..sm.map(p => P(p.at(0), p.at(1))), stroke: 4pt + rgb("#1c1610"))
    // 白色关节环
    for i in range(4) {
      let p = sm.at(int(i / 4 * (sm.len() - 1)))
      circ(p.at(0), p.at(1), 3, fill: rgb("#f2f0e8"))
    }
  }
  T(655, 38, [感染的], size: 8.5pt, bold: true)
  T(655, 62, [雌蚊], size: 8.5pt, bold: true)
  T(655, 86, [], size: 8.5pt, bold: true)

  // ===================== 左、右幼虫 =====================
  larva(216, 198, sc: 1.0)
  T(105, 250, [感染的], size: 8.5pt, bold: true)
  T(105, 274, [幼虫], size: 8.5pt, bold: true)
  larva(1130, 208, sc: 1.0)
  T(1172, 148, [感染的], size: 8.5pt, bold: true)
  T(1172, 172, [幼虫], size: 8.5pt, bold: true)
  T(1172, 196, [后代], size: 8.5pt, bold: true)

  // ===================== 中央：二核孢子 =====================
  circ(655, 322, 36, fill: rgb("#6fb0a8"), stroke: rgb("#1f4e48"), sw: 1.5pt)
  circ(646, 322, 12, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 1pt)
  circ(664, 322, 12, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 1pt)
  T(655, 382, [双核孢子], size: 8.5pt, bold: true)

  // ===================== 虚线分界 =====================
  draw.line(P(195, 514), P(690, 514), stroke: (paint: rgb("#1c1c1c"), thickness: 2.2pt, dash: (4pt, 4pt)))
  draw.line(P(690, 514), P(1048, 274), stroke: (paint: rgb("#1c1c1c"), thickness: 2.2pt, dash: (4pt, 4pt)))
  draw.line(P(692, 514), P(692, 982), stroke: (paint: rgb("#1c1c1c"), thickness: 2.2pt, dash: (4pt, 4pt)))
  // 灰色点线：右幼虫 → 二核孢子
  let dots = smooth(((1040, 392), (960, 412), (860, 420), (760, 410), (690, 400)), closed: false, n: 8)
  for i in range(int(dots.len() / 5)) {
    let p = dots.at(i * 5)
    circ(p.at(0), p.at(1), 3.4, fill: rgb("#8a8a8a"))
  }
  // 灰色箭头头
  draw.line(P(672, 408), P(692, 396), P(688, 416), close: true, fill: rgb("#8a8a8a"), stroke: none)

  // ===================== 底部中央：单核孢子 =====================
  circ(452, 712, 36, fill: rgb("#6fb0a8"), stroke: rgb("#1f4e48"), sw: 1.5pt)
  circ(452, 712, 15, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 1pt)
  T(455, 662, [单核孢子], size: 8.5pt, bold: true)

  // ===================== 左下：感染剑水蚤 =====================
  copepod(452, 888, sc: 1.0)
  T(338, 880, [感染的], size: 8.5pt, bold: true)
  T(338, 904, [桡足类], size: 8.5pt, bold: true)

  // ===================== 右下：减数孢子与死亡幼虫 =====================
  // 减数孢子（椭圆形多层包被，内部螺旋带）
  ell(965, 730, 38, 46, fill: rgb("#d8b98c"), stroke: rgb("#6e5230"), sw: 1.5pt)
  ell(965, 730, 31, 39, fill: rgb("#e8d4a8"), stroke: rgb("#8a6a3c"), sw: 1pt)
  ell(965, 730, 24, 32, fill: rgb("#c9b26a"), stroke: none)
  for k in range(4) {
    draw.arc(P(965, 730), radius: (20 - k * 3) * u, start: (30 + k * 40) * 1deg, stop: (300 + k * 40) * 1deg, stroke: 3pt + rgb("#6a9a8c"))
  }
  ell(965, 730, 8, 11, fill: rgb("#e8c05a"), stroke: rgb("#8a6a2c"), sw: 0.9pt)
  T(956, 676, [减数孢子], size: 8.5pt, bold: true)

  // 死亡幼虫（灰褐色，头朝左，横卧）
  // 头（左）
  ell(876, 884, 30, 26, fill: rgb("#8f8f8a"), stroke: rgb("#3f3f3a"), sw: 1.5pt)
  for k in range(8) {
    let a = (150 + k * 18) * 1deg
    draw.line(P(858, 890), P(858 + calc.cos(a) * 34, 890 + calc.sin(a) * 22), stroke: 1.2pt + rgb("#3f3f3a"))
  }
  // 体节（向右渐细，略微弯曲）
  let dseg = ((895, 884, 30, 24), (932, 882, 30, 26), (968, 880, 28, 26), (1002, 876, 26, 24), (1034, 872, 24, 22), (1064, 870, 22, 20), (1092, 872, 18, 18))
  for s in dseg {
    ell(s.at(0), s.at(1), s.at(2), s.at(3), fill: rgb("#9a9a94"), stroke: rgb("#3f3f3a"), sw: 1.4pt)
    // 体节下方刚毛
    for k in range(4) {
      let bx = s.at(0) - 12 + k * 8
      draw.line(P(bx, s.at(1) + s.at(3)), P(bx - 4, s.at(1) + s.at(3) + 22), stroke: 1pt + rgb("#3f3f3a"))
    }
  }
  // 呼吸管（右端向上）
  draw.line(P(1104, 866), P(1120, 820), stroke: 6pt + rgb("#5a5a54"))
  draw.line(P(1104, 866), P(1120, 820), stroke: 3pt + rgb("#8f8f8a"))
  // 肛突
  for k in range(4) {
    draw.line(P(1130, 868 + k * 4), P(1158, 858 + k * 12), stroke: 3pt + rgb("#5a5a54"))
  }
  T(992, 938, [幼虫], size: 8.5pt, bold: true)
  T(992, 962, [死亡], size: 8.5pt, bold: true)

  // ===================== 红色箭头与蓝色传播方式文字 =====================
  red-arrow(((258, 202), (330, 110), (430, 72), (520, 72)), w: 12, head: 32)
  red-arrow(((792, 52), (870, 70), (960, 120), (1052, 240)), w: 12, head: 34)
  red-arrow(((1136, 470), (1150, 560), (1120, 650), (1052, 738)), w: 12, head: 32)
  red-arrow(((890, 940), (790, 990), (650, 1000), (515, 992)), w: 12, head: 32)
  red-arrow(((270, 782), (242, 700), (240, 600), (196, 492)), w: 12, head: 34)
  T(925, 30, [经卵], size: 9.5pt, bold: true, fill: rgb("#4a6a9a"))
  T(925, 58, [传播], size: 9.5pt, bold: true, fill: rgb("#4a6a9a"))
  T(120, 752, [水平], size: 9.5pt, bold: true, fill: rgb("#4a6a9a"))
  T(120, 780, [传播], size: 9.5pt, bold: true, fill: rgb("#4a6a9a"))
  T(700, 1030, [水平], size: 9.5pt, bold: true, fill: rgb("#4a6a9a"))
  T(700, 1058, [传播], size: 9.5pt, bold: true, fill: rgb("#4a6a9a"))
})
