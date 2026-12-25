// =====================================================================
// 图 2.15  簇虫（Gregarina 类）生活史示意图（中央为分节蠕虫宿主）
// 原图 1245 x 1232 px；坐标沿用原图像素（左上原点，y 向下）。
// 1 单配子母细胞 → 2 联体 → 3 配子囊 → 4–6 孢子形成 → 7 孢子
// → 8–10 滋养体发育 → 11 卵囊 → 回到 1
// =====================================================================
#set page(width: 16cm, height: 15.834cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1245
#let H = 1232
#let u = 16cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 8pt, fill: black, bold: false, anchor: "center") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: if bold { "bold" } else { "regular" }, body), anchor: anchor)
#let circ(x, y, r, fill: none, stroke: none, sw: 0.9pt) = draw.circle(
  P(x, y), radius: r * u, fill: fill, stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke })
#let ell(x, y, rx, ry, fill: none, stroke: none, sw: 0.9pt, angle: 0deg) = draw.circle(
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
#let blob(pts, fill: none, stroke: 1pt + rgb("#333333"), n: 8) = draw.line(
  ..smooth(pts, n: n).map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
#let curve(pts, stroke: 1pt + rgb("#333333")) = draw.line(
  ..smooth(pts, closed: false, n: 8).map(p => P(p.at(0), p.at(1))), stroke: stroke)

// 开口箭头
#let open-arrow(pts, size: 18, stroke: 1.6pt + rgb("#111111")) = {
  let sm = smooth(pts, closed: false, n: 8)
  draw.line(..sm.map(p => P(p.at(0), p.at(1))), stroke: stroke)
  let e = sm.last()
  let b = sm.at(sm.len() - 3)
  let ang = calc.atan2(e.at(1) - b.at(1), e.at(0) - b.at(0))
  for da in (-0.46rad, 0.46rad) {
    let a = ang + da
    draw.line(P(e.at(0), e.at(1)), P(e.at(0) - calc.cos(a) * size, e.at(1) - calc.sin(a) * size), stroke: stroke)
  }
}

// 细点颗粒（灰蓝/棕）
#let stipple(cx, cy, rx, ry, n: 60, col: rgb("#8a8a90"), r: 1.5) = {
  for i in range(n) {
    let a = i * 2.39996
    let rr = 0.05 + 0.9 * calc.fract(i * 0.618)
    circ(cx + calc.cos(a) * rx * rr, cy + calc.sin(a) * ry * rr, r * (0.6 + 0.6 * calc.fract(i * 0.37)), fill: col)
  }
}
// 灰蓝色孢子/内含物椭圆
#let spore(cx, cy, rx, ry, ang) = {
  ell(cx, cy, rx, ry, fill: rgb("#a9b4c4"), stroke: rgb("#4a5464"), sw: 0.9pt, angle: ang)
  ell(cx - rx * 0.15, cy - ry * 0.15, rx * 0.6, ry * 0.6, fill: rgb("#c4cedc"), stroke: none, angle: ang)
}
// 配子母细胞（纺锤形，纵向肌丝，中央圆核）
#let gamont(cx, cy, len, wid, ang, knob: true) = {
  let r = ang / 1deg * calc.pi / 180
  let tr(dx, dy) = (cx + dx * calc.cos(r) - dy * calc.sin(r), cy + dx * calc.sin(r) + dy * calc.cos(r))
  // 纺锤形轮廓（长轴为局部 y）
  let b = ((0, -len * 0.5), (wid * 0.5, -len * 0.3), (wid * 0.62, 0), (wid * 0.5, len * 0.3), (wid * 0.12, len * 0.5), (-wid * 0.12, len * 0.5), (-wid * 0.5, len * 0.3), (-wid * 0.62, 0), (-wid * 0.5, -len * 0.3))
  blob(b.map(p => tr(p.at(0), p.at(1))), fill: rgb("#d8b98c"), stroke: 1pt + rgb("#6e5230"))
  // 纵向肌丝
  for k in range(5) {
    let off = (k - 2) * wid * 0.16
    curve((tr(off, -len * 0.44), tr(off * 1.25, 0), tr(off * 0.9, len * 0.42)), stroke: 0.7pt + rgb("#a9895e"))
  }
  // 中央蓝色细胞核（含 2 个小点）
  let n = tr(0, -len * 0.1)
  ell(n.at(0), n.at(1), wid * 0.3, wid * 0.3, fill: rgb("#a9c0d4"), stroke: rgb("#5a7084"), sw: 0.8pt)
  circ(n.at(0) - wid * 0.08, n.at(1) - wid * 0.05, 2.2, fill: rgb("#4a6478"))
  circ(n.at(0) + wid * 0.08, n.at(1) + wid * 0.05, 2.2, fill: rgb("#4a6478"))
  // 前端球状附着器
  if knob {
    let k = tr(0, -len * 0.56)
    circ(k.at(0), k.at(1), wid * 0.26, fill: rgb("#d8b98c"), stroke: rgb("#6e5230"), sw: 0.9pt)
  }
}

#context canvas({
  draw.rect((0pt, 0pt), (16cm, -15.834cm), fill: white, stroke: none)

  // ===================== 中央：分节蠕虫宿主 =====================
  let spine = ((300, 420), (352, 466), (414, 520), (486, 584), (560, 650), (634, 716), (704, 778), (768, 830), (822, 866), (858, 880))
  let sp = smooth(spine, closed: false, n: 12)
  // 足量采样：按弧长近似等距取 22 个体节
  let segs = 26
  let total = sp.len()
  for i in range(segs) {
    let fi = (i + 0.5) / segs * (total - 1)
    let j = int(fi)
    let p = sp.at(j)
    let q = sp.at(calc.min(j + 2, total - 1))
    let dx = q.at(0) - p.at(0)
    let dy = q.at(1) - p.at(1)
    let l = calc.sqrt(dx * dx + dy * dy)
    if l < 0.001 { continue }
    let tx = dx / l
    let ty = dy / l
    let nx = -ty
    let ny = tx
    // 每个体节：中央浅黄绿腹板 + 两侧粉红侧板
    let w = 34
    let h = 27
    // 侧向刚毛（黑褐色，分成两簇）
    for side in (-1, 1) {
      for k in range(4) {
        let ox = p.at(0) + nx * side * w * 0.9 + tx * (k - 1.5) * 5
        let oy = p.at(1) + ny * side * w * 0.9 + ty * (k - 1.5) * 5
        draw.line(P(ox, oy), P(ox + nx * side * (16 + k * 5) + tx * (k - 2) * 4, oy + ny * side * (16 + k * 5) + ty * (k - 2) * 4), stroke: 1.4pt + rgb("#2e2a24"))
      }
      // 疣足肉突（粉褐）
      ell(p.at(0) + nx * side * w * 0.72, p.at(1) + ny * side * w * 0.72, 12, 8, fill: rgb("#cfa8a0"), stroke: rgb("#6e5048"), sw: 0.7pt, angle: calc.atan2(dy, dx))
    }
    // 体节轮廓
    let ang = calc.atan2(dy, dx)
    ell(p.at(0), p.at(1), h, w * 0.86, fill: rgb("#eee4c8"), stroke: rgb("#6e5c40"), sw: 0.9pt, angle: ang + 90deg)
    // 背板粉红带
    ell(p.at(0), p.at(1), h * 0.86, w * 0.34, fill: rgb("#e0b0a4"), stroke: none, angle: ang + 90deg)
    // 腹板淡黄
    ell(p.at(0) - nx * 4, p.at(1) - ny * 4, h * 0.52, w * 0.2, fill: rgb("#e8d88c"), stroke: none, angle: ang + 90deg)
    // 节间细线
    draw.line(P(p.at(0) + nx * w * 0.86, p.at(1) + ny * w * 0.86), P(p.at(0) - nx * w * 0.86, p.at(1) - ny * w * 0.86), stroke: 0.8pt + rgb("#7e6a4c"))
  }
  // 头部（左上端）：淡绿头节 + 5 条黑色触须
  let hp = sp.at(0)
  ell(hp.at(0) - 14, hp.at(1) - 14, 32, 26, fill: rgb("#cfd09c"), stroke: rgb("#5c5c38"), sw: 1pt, angle: -38deg)
  let heads = ((286, 396, 236, 342), (292, 388, 258, 318), (302, 382, 296, 312), (314, 384, 342, 322), (326, 396, 376, 344), (276, 408, 218, 384))
  for h in heads {
    curve(((h.at(0), h.at(1)), ((h.at(0) + h.at(2)) / 2 - 6, (h.at(1) + h.at(3)) / 2 - 14), (h.at(2), h.at(3))), stroke: 1.8pt + rgb("#1e1c18"))
  }
  // 尾部（右端）：两根长触须
  let tp = sp.at(total - 1)
  curve(((tp.at(0), tp.at(1)), (tp.at(0) + 18, tp.at(1) - 40), (tp.at(0) + 36, tp.at(1) - 78)), stroke: 2pt + rgb("#1e1c18"))
  curve(((tp.at(0) + 6, tp.at(1) + 4), (tp.at(0) + 40, tp.at(1) - 26), (tp.at(0) + 66, tp.at(1) - 60)), stroke: 2pt + rgb("#1e1c18"))

  // ===================== 各发育阶段 =====================
  // 1：单个配子母细胞（右上偏中，斜置）
  gamont(862, 258, 350, 92, 14deg)
  T(946, 182, [1], size: 11pt, bold: true)

  // 2：两个配子母细胞联体（右上，扭转成对，上下各带球状端）
  gamont(1004, 430, 300, 78, -52deg)
  gamont(1078, 610, 300, 78, 52deg)
  // 两虫体在中部交叠处的接合线
  curve(((1036, 500), (1046, 522), (1054, 546), (1058, 568)), stroke: 1.4pt + rgb("#6e5230"))
  T(1170, 378, [2], size: 11pt, bold: true)

  // 3：配子囊（左右两瓣，多层同心褶皱）
  let g3x = 1068
  let g3y = 806
  blob(((g3x - 140, g3y + 30), (g3x - 120, g3y - 28), (g3x - 66, g3y - 62), (g3x - 10, g3y - 48), (g3x - 2, g3y - 4), (g3x - 8, g3y + 56), (g3x - 60, g3y + 82), (g3x - 116, g3y + 68)),
    fill: rgb("#d8b98c"), stroke: 1.2pt + rgb("#6e5230"))
  blob(((g3x + 2, g3y - 40), (g3x + 50, g3y - 68), (g3x + 108, g3y - 60), (g3x + 142, g3y - 14), (g3x + 136, g3y + 40), (g3x + 92, g3y + 76), (g3x + 34, g3y + 70), (g3x + 2, g3y + 30)),
    fill: rgb("#d8b98c"), stroke: 1.2pt + rgb("#6e5230"))
  // 两侧尖突
  blob(((g3x - 140, g3y + 30), (g3x - 176, g3y + 42), (g3x - 140, g3y + 50)), fill: rgb("#d8b98c"), stroke: 1.2pt + rgb("#6e5230"))
  blob(((g3x + 134, g3y - 10), (g3x + 170, g3y - 22), (g3x + 142, g3y - 34)), fill: rgb("#d8b98c"), stroke: 1.2pt + rgb("#6e5230"))
  // 同心褶皱
  for k in range(4) {
    let s = 1 - k * 0.2
    curve(((g3x - 10 - 104 * s, g3y + 26), (g3x - 60, g3y + 10 - 40 * s), (g3x - 100 * s, g3y - 10), (g3x - 40, g3y - 30 * s)), stroke: 1.4pt + rgb("#a9895e"))
    curve(((g3x + 10 + 104 * s, g3y - 6), (g3x + 60, g3y - 36 * s), (g3x + 100 * s, g3y - 20), (g3x + 60, g3y + 10 * s)), stroke: 1.4pt + rgb("#a9895e"))
  }
  T(1084, 934, [3], size: 11pt, bold: true)

  // 4：两瓣孢子囊（灰蓝两半，外包棕膜）
  let g4x = 820
  let g4y = 1044
  ell(g4x, g4y, 104, 138, fill: rgb("#d8b98c"), stroke: rgb("#6e5230"), sw: 1.4pt, angle: -24deg)
  ell(g4x - 20, g4y - 24, 82, 70, fill: rgb("#a9b4c4"), stroke: rgb("#4a5464"), sw: 1pt, angle: -28deg)
  ell(g4x + 26, g4y + 38, 78, 64, fill: rgb("#a9b4c4"), stroke: rgb("#4a5464"), sw: 1pt, angle: -20deg)
  ell(g4x - 26, g4y - 34, 52, 40, fill: rgb("#bfc9d8"), stroke: none, angle: -30deg)
  ell(g4x + 18, g4y + 26, 50, 40, fill: rgb("#bfc9d8"), stroke: none, angle: -24deg)
  stipple(g4x - 20, g4y - 22, 66, 54, n: 26, col: rgb("#6f7a8a"), r: 2.4)
  stipple(g4x + 26, g4y + 38, 62, 50, n: 26, col: rgb("#6f7a8a"), r: 2.4)
  T(780, 1192, [4], size: 11pt, bold: true)

  // 5：充满孢子的卵圆囊
  let g5x = 530
  let g5y = 1090
  ell(g5x, g5y, 108, 140, fill: rgb("#e2cfa8"), stroke: rgb("#6e5230"), sw: 1.6pt, angle: 6deg)
  ell(g5x, g5y, 96, 128, fill: rgb("#d8c4a0"), stroke: rgb("#8a7048"), sw: 0.9pt, angle: 6deg)
  for row in range(11) {
    for col in range(8) {
      let x = g5x - 78 + col * 23 + calc.rem(row, 2) * 11
      let y = g5y - 120 + row * 23
      let dx = (x - g5x) / 90
      let dy = (y - g5y) / 122
      if dx * dx + dy * dy < 0.95 {
        ell(x, y, 11, 8, fill: rgb("#a9b4c4"), stroke: rgb("#4a5464"), sw: 0.8pt, angle: (row * 17 + col * 23) * 1deg)
      }
    }
  }
  T(424, 1208, [5], size: 11pt, bold: true)

  // 6：圆形孢子（灰蓝颗粒，带深色卵形孔）
  let g6x = 318
  let g6y = 888
  circ(g6x, g6y, 54, fill: rgb("#b8c2d0"), stroke: rgb("#4a5464"), sw: 1.4pt)
  circ(g6x, g6y, 46, fill: rgb("#c9d2de"), stroke: none)
  stipple(g6x, g6y, 44, 44, n: 40, col: rgb("#7f8a9a"), r: 1.6)
  ell(g6x + 22, g6y - 14, 12, 20, fill: rgb("#4a5464"), stroke: none, angle: -18deg)
  T(246, 948, [6], size: 11pt, bold: true)

  // 7：船形子孢子（楔形，深色纵缝）
  let g7 = ((158, 1030), (186, 1018), (226, 1044), (270, 1080), (308, 1104), (300, 1112), (250, 1100), (202, 1074), (166, 1046))
  blob(g7, fill: rgb("#b8c2d0"), stroke: 1.4pt + rgb("#4a5464"))
  blob(((190, 1034), (224, 1054), (266, 1084), (288, 1098), (266, 1092), (224, 1068), (194, 1044)), fill: rgb("#5a6474"))
  stipple(232, 1064, 46, 22, n: 18, col: rgb("#7f8a9a"), r: 1.4)
  T(216, 1122, [7], size: 11pt, bold: true)

  // 8：含核与新月形虫体的细胞
  let g8x = 110
  let g8y = 838
  circ(g8x, g8y, 48, fill: rgb("#b8c2d0"), stroke: rgb("#4a5464"), sw: 1.4pt)
  stipple(g8x, g8y, 42, 42, n: 36, col: rgb("#7f8a9a"), r: 1.5)
  ell(g8x + 14, g8y - 14, 17, 15, fill: rgb("#4a5464"), stroke: none)
  blob(((g8x - 34, g8y + 22), (g8x - 12, g8y - 8), (g8x + 4, g8y - 26), (g8x + 8, g8y - 8), (g8x - 10, g8y + 20), (g8x - 26, g8y + 34)),
    fill: rgb("#6a7484"), stroke: 1pt + rgb("#3a4454"))
  T(46, 902, [8], size: 11pt, bold: true)

  // 9：含两个灰蓝内含物的圆形细胞
  let g9x = 70
  let g9y = 576
  circ(g9x, g9y, 60, fill: rgb("#dcc9a4"), stroke: rgb("#5e4a2c"), sw: 1.4pt)
  stipple(g9x, g9y, 54, 54, n: 60, col: rgb("#a08a64"), r: 1.6)
  spore(g9x + 16, g9y - 22, 28, 20, -24deg)
  spore(g9x + 20, g9y + 24, 16, 22, 6deg)
  T(16, 692, [9], size: 11pt, bold: true)

  // 10：含四个灰蓝内含物的较大圆形细胞
  let g10x = 198
  let g10y = 302
  circ(g10x, g10y, 88, fill: rgb("#dcc9a4"), stroke: rgb("#5e4a2c"), sw: 1.5pt)
  stipple(g10x, g10y, 80, 80, n: 110, col: rgb("#a08a64"), r: 1.7)
  spore(g10x - 26, g10y - 36, 28, 22, -16deg)
  spore(g10x + 38, g10y - 20, 28, 26, 10deg)
  spore(g10x - 30, g10y + 36, 28, 22, 14deg)
  spore(g10x + 26, g10y + 42, 28, 20, 6deg)
  T(86, 348, [10], size: 11pt, bold: true)

  // 11：卵囊（圆形厚壁，内含 4 条弯曲的灰蓝孢子）
  let g11x = 548
  let g11y = 104
  circ(g11x, g11y, 104, fill: rgb("#f2e2c4"), stroke: rgb("#5e4a2c"), sw: 1.8pt)
  circ(g11x, g11y, 90, fill: rgb("#e8d4b0"), stroke: rgb("#8a7048"), sw: 1pt)
  let spor = (
    ((g11x - 66, g11y - 48), (g11x - 36, g11y - 76), (g11x - 12, g11y - 42), (g11x - 22, g11y + 8), (g11x - 46, g11y + 34), (g11x - 66, g11y + 8)),
    ((g11x - 8, g11y - 80), (g11x + 44, g11y - 78), (g11x + 58, g11y - 22), (g11x + 36, g11y + 18), (g11x + 4, g11y + 10), (g11x - 8, g11y - 30)),
    ((g11x + 42, g11y - 42), (g11x + 78, g11y - 10), (g11x + 78, g11y + 40), (g11x + 54, g11y + 66), (g11x + 34, g11y + 40), (g11x + 40, g11y + 2)),
    ((g11x - 28, g11y + 4), (g11x + 12, g11y - 4), (g11x + 32, g11y + 34), (g11x + 22, g11y + 72), (g11x - 8, g11y + 78), (g11x - 28, g11y + 48)),
  )
  for s in spor {
    blob(s, fill: rgb("#a9b4c4"), stroke: 1.2pt + rgb("#4a5464"))
    stipple(s.at(0).at(0) + 16, s.at(0).at(1) + 12, 26, 40, n: 16, col: rgb("#7f8a9a"), r: 1.5)
  }
  T(392, 76, [11], size: 11pt, bold: true)

  // ===================== 阶段间箭头 =====================
  open-arrow(((958, 300), (976, 326), (992, 348), (1004, 368)), size: 18)
  open-arrow(((1120, 660), (1122, 694), (1122, 726), (1118, 756)), size: 18)
  open-arrow(((1000, 962), (976, 996), (948, 1024), (918, 1048)), size: 18)
  open-arrow(((704, 1158), (674, 1156), (644, 1156), (616, 1158)), size: 18)
  open-arrow(((398, 1128), (374, 1126), (350, 1122), (326, 1116)), size: 18)
  open-arrow(((152, 1004), (142, 974), (132, 944), (124, 916)), size: 18)
  open-arrow(((258, 842), (236, 840), (212, 840), (190, 842)), size: 18)
  open-arrow(((76, 788), (72, 762), (68, 736), (66, 712)), size: 18)
  open-arrow(((80, 510), (86, 482), (94, 452), (104, 424)), size: 18)
  open-arrow(((288, 196), (316, 160), (346, 132), (378, 112)), size: 18)
  open-arrow(((668, 86), (692, 86), (714, 88), (734, 92)), size: 18)
})
