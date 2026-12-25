// =====================================================================
// 图 2.8  鱼体寄生纤毛虫（Cryptocaryon 类）生活史示意图
// 原图 1250 x 1662 px；坐标沿用原图像素（左上原点，y 向下）。
// 阶段 1 Theront → 2 Trophont → 3 Protomont → 4 Tomont & tomite
// =====================================================================
#set page(width: 14cm, height: 19.286cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1722
#let u = 14cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 10pt, fill: black, anchor: "center", bold: false) = draw.content(
  P(x, y), text(size: size, fill: fill, weight: if bold { "bold" } else { "regular" }, body), anchor: anchor)
#let circ(x, y, r, fill: none, stroke: none, sw: 0.9pt) = draw.circle(
  P(x, y), radius: r * u, fill: fill, stroke: if stroke == none { none } else { sw + stroke })
#let ell(x, y, rx, ry, fill: none, stroke: none, sw: 0.9pt, angle: 0deg) = draw.circle(
  P(x, y), radius: (rx * u, ry * u), fill: fill, stroke: if stroke == none { none } else { sw + stroke }, angle: angle)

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
#let blob(pts, fill: none, stroke: 1pt + rgb("#3f4a50"), n: 8) = draw.line(
  ..smooth(pts, n: n).map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
#let curve(pts, stroke: 1pt + rgb("#3f4a50")) = draw.line(
  ..smooth(pts, closed: false, n: 8).map(p => P(p.at(0), p.at(1))), stroke: stroke)

// 开口箭头
#let open-arrow(pts, size: 24, stroke: 2.4pt + rgb("#222222")) = {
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

// 纤毛：沿椭圆参数方程均匀分布（密集细短线）
#let cilia(cx, cy, rx, ry, ang: 0deg, len: 11, n: 110, col: rgb("#454545"), sw: 0.65pt) = {
  let r = ang / 1deg * calc.pi / 180
  for i in range(n) {
    let t = i / n * 2 * calc.pi
    let lx = rx * calc.cos(t)
    let ly = ry * calc.sin(t)
    let x = cx + lx * calc.cos(r) - ly * calc.sin(r)
    let y = cy + lx * calc.sin(r) + ly * calc.cos(r)
    let nx = (lx / rx) * calc.cos(r) - (ly / ry) * calc.sin(r)
    let ny = (lx / rx) * calc.sin(r) + (ly / ry) * calc.cos(r)
    let nl = calc.sqrt(nx * nx + ny * ny)
    if nl > 0.001 {
      draw.line(P(x, y), P(x + nx / nl * len, y + ny / nl * len), stroke: sw + col)
    }
  }
}

// 褐色虫体（含 2~3 个红色核的 tomite/theront 形态）
#let brown-cell(cx, cy, rx, ry, ang: 0deg, nuclei: 2) = {
  ell(cx, cy, rx, ry, fill: rgb("#9a6a36"), stroke: rgb("#5e3f1c"), sw: 0.9pt, angle: ang)
  ell(cx - rx * 0.14, cy - ry * 0.16, rx * 0.58, ry * 0.5, fill: rgb("#b07e44"), stroke: none, angle: ang)
  let r = ang / 1deg * calc.pi / 180
  for k in range(nuclei) {
    let off = (k - (nuclei - 1) / 2) * rx * 0.62
    let nx = cx + off * calc.cos(r)
    let ny = cy + off * calc.sin(r)
    ell(nx, ny, rx * 0.26, ry * 0.34, fill: rgb("#d95a3c"), stroke: rgb("#f2c0a8"), sw: 0.8pt, angle: ang)
    ell(nx, ny, rx * 0.11, ry * 0.15, fill: rgb("#e98a70"), stroke: none, angle: ang)
  }
}

#context canvas({
  draw.rect((0pt, 0pt), (14cm, -18.614cm), fill: white, stroke: none)

  // ===================== 顶部：鱼（海水真鲷类） =====================
  // --- 背鳍（硬棘与鳍膜，位于体背上方）---
  let dorsal = ((360, 130), (400, 62), (440, 90), (478, 38), (510, 78), (548, 30), (578, 74), (618, 34), (646, 80), (684, 48), (712, 96), (752, 72), (778, 120), (812, 112), (834, 148), (858, 150), (846, 178))
  blob(dorsal, fill: rgb("#cfd8dc"), stroke: 1.2pt + rgb("#4a565c"))
  let spines = ((360, 130), (400, 62), (440, 90), (478, 38), (510, 78), (548, 30), (578, 74), (618, 34), (646, 80), (684, 48), (712, 96), (752, 72), (778, 120), (812, 112), (834, 148), (858, 150))
  for i in range(0, spines.len() - 1) {
    let a = spines.at(i)
    let b = spines.at(i + 1)
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1) + 6), stroke: 1pt + rgb("#525f66"))
  }

  // --- 尾鳍（叉形，带鳍条）---
  let tail = ((880, 292), (960, 250), (1032, 196), (1084, 188), (1074, 250), (1024, 300), (1068, 338), (1082, 402), (1034, 412), (962, 360), (888, 336), (864, 316))
  blob(tail, fill: rgb("#d5dde0"), stroke: 1.3pt + rgb("#465258"))
  for k in range(9) {
    let t = (k + 0.5) / 9
    let y1 = 262 + t * 88
    let y2 = 196 + t * 210
    draw.line(P(896, y1), P(1068, y2), stroke: 0.8pt + rgb("#5a676e"))
  }

  // --- 臀鳍、腹鳍、胸鳍 ---
  blob(((608, 392), (650, 430), (700, 474), (760, 512), (790, 490), (760, 444), (720, 410), (680, 380)),
    fill: rgb("#cfd8dc"), stroke: 1.2pt + rgb("#465258"))
  for k in range(6) { draw.line(P(628 + k * 20, 402 + k * 4), P(680 + k * 20, 470 + k * 5), stroke: 0.8pt + rgb("#5a676e")) }

  // --- 鱼体 ---
  let body = (
    (112, 300), (128, 255), (162, 212), (214, 176), (282, 150), (356, 132),
    (440, 126), (530, 132), (620, 146), (702, 170), (770, 200), (826, 236),
    (866, 274), (892, 300), (892, 336), (860, 368), (806, 392), (740, 408),
    (664, 420), (580, 434), (494, 442), (412, 438), (340, 420), (284, 396),
    (232, 370), (186, 344), (144, 326),
  )
  blob(body, fill: rgb("#aabcc6"), stroke: 1.5pt + rgb("#3c474d"))
  // 背部深蓝灰带
  blob(((196, 196), (280, 160), (400, 138), (540, 140), (680, 166), (780, 208), (840, 248), (760, 226), (650, 190), (520, 174), (380, 180), (260, 214)),
    fill: rgb("#8ea3b0"), stroke: none)
  // 腹部银白高光
  blob(((200, 350), (300, 394), (430, 424), (570, 422), (700, 398), (800, 368), (840, 352), (760, 384), (640, 402), (500, 406), (370, 390), (260, 362)),
    fill: rgb("#e2e8ea"), stroke: none)
  // 鳞片：成行的新月形小弧
  for row in range(9) {
    let y = 200 + row * 23
    for col in range(14) {
      let x = 250 + col * 42 + calc.rem(row, 2) * 18
      let yoff = (x - 620) * (x - 620) * 0.00012 + (row - 4) * (row - 4) * 0.8
      if y + yoff < 408 and x < 850 {
        draw.line(P(x + 12, y + yoff - 10), P(x, y + yoff), P(x + 10, y + yoff + 11), stroke: 0.7pt + rgb("#5e6f78"))
      }
    }
  }
  // 体表白色小斑点
  for i in range(70) {
    let a = i * 2.39996
    let rr = 0.15 + 0.8 * calc.fract(i * 0.618)
    let px = 520 + calc.cos(a) * 300 * rr
    let py = 285 + calc.sin(a) * 105 * rr
    circ(px, py, 2.4, fill: rgb("#f2f5f6"))
  }
  // 鳃盖弧线（3 条）
  curve(((646, 208), (610, 250), (598, 318), (612, 386)), stroke: 1.4pt + rgb("#3f4b51"))
  curve(((680, 226), (648, 268), (638, 326), (650, 384)), stroke: 1.2pt + rgb("#4a575e"))
  curve(((394, 226), (370, 268), (362, 326), (378, 382)), stroke: 1.2pt + rgb("#4a575e"))
  // 胸鳍
  blob(((404, 306), (448, 300), (486, 330), (508, 382), (482, 420), (444, 392), (414, 350)),
    fill: rgb("#c4d0d6"), stroke: 1.2pt + rgb("#465258"))
  for k in range(5) { draw.line(P(424 + k * 12, 314 + k * 4), P(458 + k * 10, 388 + k * 6), stroke: 0.8pt + rgb("#5a676e")) }
  // 腹鳍
  blob(((318, 378), (352, 412), (390, 456), (420, 486), (440, 470), (416, 428), (372, 392)),
    fill: rgb("#c4d0d6"), stroke: 1.2pt + rgb("#465258"))
  for k in range(4) { draw.line(P(338 + k * 14, 394 + k * 6), P(376 + k * 14, 456 + k * 6), stroke: 0.8pt + rgb("#5a676e")) }
  // 眼睛
  circ(232, 246, 30, fill: rgb("#f4f6f7"), stroke: rgb("#3c474d"), sw: 1.4pt)
  circ(232, 246, 22, fill: rgb("#b9c6cc"), stroke: rgb("#6a7a82"), sw: 0.9pt)
  circ(232, 248, 13, fill: rgb("#1e2226"))
  circ(226, 240, 5, fill: rgb("#ffffff"))
  // 口与下颌
  curve(((118, 318), (150, 328), (184, 334), (212, 330)), stroke: 1.8pt + rgb("#3c474d"))
  curve(((128, 336), (158, 342), (188, 342)), stroke: 1.1pt + rgb("#5a676e"))
  curve(((170, 300), (150, 312), (140, 322)), stroke: 1.1pt + rgb("#4a575e"))

  // 尾部红色标记圈 + 引线
  draw.circle(P(930, 296), radius: 34 * u, fill: none, stroke: 4pt + rgb("#e26a6a"))
  draw.line(P(900, 318), P(772, 434), stroke: 4.5pt + rgb("#e26a6a"))

  // ===================== 阶段 2：Trophont（红圈内） =====================
  let c2x = 680
  let c2y = 652
  draw.circle(P(c2x, c2y), radius: 216 * u, fill: none, stroke: 6pt + rgb("#e26a6a"))
  // 虫体：淡黄绿色大椭圆，密被纤毛，内部纵纹
  ell(c2x + 12, c2y + 6, 180, 122, fill: rgb("#c9c08a"), stroke: rgb("#6f6a3c"), sw: 1.2pt, angle: 4deg)
  ell(c2x + 8, c2y - 4, 168, 110, fill: rgb("#d8d09a"), stroke: none, angle: 4deg)
  // 纵行细纹（沿长轴微弯）
  for k in range(13) {
    let yy = c2y - 82 + k * 13
    curve(((c2x - 160, yy + 8), (c2x - 80, yy - 4), (c2x, yy - 2), (c2x + 80, yy + 2), (c2x + 158, yy + 8)), stroke: 0.55pt + rgb("#8a8450"))
  }
  // 边缘细密纤毛
  cilia(c2x + 10, c2y, 182, 124, ang: 4deg, len: 18, n: 130, col: rgb("#6e6a4e"), sw: 0.6pt)
  T(690, 946, [滋养体], size: 11pt, bold: true)
  T(878, 478, [2], size: 22pt, bold: true)

  // ===================== 阶段 3：Protomont（右侧） =====================
  let c3x = 1094
  let c3y = 1022
  ell(c3x, c3y, 140, 214, fill: rgb("#ded8a8"), stroke: rgb("#7a7448"), sw: 1.4pt)
  // 胞质内细颗粒
  for i in range(85) {
    let a = i * 2.39996
    let rr = 0.12 + 0.82 * calc.fract(i * 0.618)
    let px = c3x + calc.cos(a) * 124 * rr
    let py = c3y + calc.sin(a) * 196 * rr
    circ(px, py, 1.8, fill: rgb("#9a9462"))
  }
  // 褐色椭圆形虫体（尚未分裂的 protomont 内含体）
  let proto = ((1076, 968, 34, 54, 8, 0), (1092, 1062, 26, 44, 12, 1), (1160, 1104, 26, 50, -4, 0),
    (1046, 1034, 24, 42, -18, 0), (1016, 1118, 28, 46, -22, 0), (1042, 1190, 32, 46, 18, 1),
    (1110, 1180, 24, 44, 4, 0), (1128, 1244, 34, 26, 6, 1))
  for p in proto {
    ell(p.at(0), p.at(1), p.at(2), p.at(3), fill: rgb("#9a6a36"), stroke: rgb("#5e3f1c"), sw: 0.9pt, angle: p.at(4) * 1deg)
    if p.at(5) == 1 { circ(p.at(0), p.at(1), 7, fill: rgb("#5e3f1c")) }
  }
  // 游离暗色颗粒
  for g in ((1108, 918, 6), (1132, 992, 4), (1188, 1036, 5), (1208, 1096, 6), (1004, 1010, 4), (1060, 1146, 4), (1200, 1168, 5), (1092, 1280, 4)) {
    circ(g.at(0), g.at(1), g.at(2), fill: rgb("#7a6a40"))
  }
  T(1234, 922, [3], size: 22pt, bold: true)
  T(1092, 1392, [前分裂体], size: 11pt, bold: true)

  // ===================== 阶段 4：Tomont & tomite（底部） =====================
  let c4x = 620
  let c4y = 1446
  ell(c4x, c4y, 262, 172, fill: rgb("#ddd7a6"), stroke: rgb("#7a7448"), sw: 1.5pt)
  for i in range(120) {
    let a = i * 2.39996
    let rr = 0.1 + 0.84 * calc.fract(i * 0.618)
    let px = c4x + calc.cos(a) * 244 * rr
    let py = c4y + calc.sin(a) * 156 * rr
    circ(px, py, 1.7, fill: rgb("#9a9462"))
  }
  // 囊内 tomite 细胞群（褐色、含红色核）
  let tom = ((540, 1344, 44, 24, -8, 3), (636, 1352, 48, 26, 6, 3), (740, 1368, 42, 24, 10, 2),
    (486, 1416, 38, 24, -20, 2), (616, 1412, 40, 22, 0, 3), (714, 1418, 42, 24, -4, 2),
    (790, 1428, 34, 22, 12, 2), (536, 1466, 44, 24, 8, 3), (648, 1452, 40, 22, 4, 2),
    (742, 1474, 44, 26, -8, 2), (600, 1502, 42, 24, -6, 3), (676, 1516, 36, 22, 16, 2),
    (548, 1516, 38, 22, -12, 2), (778, 1520, 36, 24, -4, 2), (620, 1552, 40, 24, 0, 2), (466, 1488, 36, 22, 16, 2),
    (700, 1568, 34, 22, 4, 2))
  for t in tom {
    ell(t.at(0), t.at(1), t.at(2), t.at(3), fill: rgb("#9a6a36"), stroke: rgb("#5e3f1c"), sw: 0.9pt, angle: t.at(4) * 1deg)
    let r = t.at(4) * calc.pi / 180
    for k in range(t.at(5)) {
      let off = (k - (t.at(5) - 1) / 2) * 18
      let nx = t.at(0) + off * calc.cos(r)
      let ny = t.at(1) + off * calc.sin(r)
      ell(nx, ny, 7.5, 9.5, fill: rgb("#d95a3c"), stroke: rgb("#f2c0a8"), sw: 0.7pt, angle: t.at(4) * 1deg)
    }
  }
  // 囊内游离暗色颗粒
  for g in ((560, 1384, 5), (666, 1392, 4), (816, 1392, 4), (452, 1446, 5), (586, 1436, 5), (700, 1446, 4), (520, 1536, 4), (682, 1530, 4), (816, 1478, 4)) {
    circ(g.at(0), g.at(1), g.at(2), fill: rgb("#7a6a40"))
  }
  T(800, 1612, [4], size: 22pt, bold: true)
  T(620, 1700, [分裂体与分裂子], size: 11pt, bold: true)

  // ===================== 阶段 1：Theront（左侧游离虫群） =====================
  let ther = ((110, 812, 32, 44, -10, 2), (152, 872, 34, 44, -24, 2), (216, 836, 44, 24, 4, 2),
    (268, 870, 30, 42, 14, 2), (96, 964, 44, 24, -8, 2), (168, 974, 32, 42, 8, 2),
    (256, 964, 44, 24, -10, 2), (60, 1072, 34, 46, -4, 2), (120, 1042, 40, 24, 0, 2),
    (196, 1056, 42, 24, -6, 2), (286, 1046, 34, 44, 12, 2), (72, 1146, 32, 42, 6, 2),
    (140, 1120, 44, 24, -8, 2), (232, 1130, 44, 24, 10, 2), (300, 1110, 34, 42, 16, 2),
    (120, 1184, 34, 44, -4, 2), (204, 1210, 44, 24, 8, 2))
  for t in ther {
    ell(t.at(0), t.at(1), t.at(2), t.at(3), fill: rgb("#9a6a36"), stroke: rgb("#5e3f1c"), sw: 0.9pt, angle: t.at(4) * 1deg)
    let r = t.at(4) * calc.pi / 180
    for k in range(t.at(5)) {
      let off = (k - (t.at(5) - 1) / 2) * 17
      let nx = t.at(0) + off * calc.cos(r)
      let ny = t.at(1) + off * calc.sin(r)
      ell(nx, ny, 7, 9, fill: rgb("#d95a3c"), stroke: rgb("#f2c0a8"), sw: 0.7pt, angle: t.at(4) * 1deg)
    }
    cilia(t.at(0), t.at(1), t.at(2) + 2, t.at(3) + 2, ang: t.at(4) * 1deg, len: 9, n: 26, col: rgb("#6a5a44"), sw: 0.5pt)
  }
  T(28, 848, [1], size: 22pt, bold: true)
  T(186, 1320, [游动体], size: 11pt, bold: true)

  // ===================== 阶段间箭头 =====================
  let red = rgb("#e26a6a")
  // 2 → 1（红，指向左下方 theront）
  open-arrow(((452, 660), (418, 672), (386, 692), (356, 716)), stroke: 2.6pt + red, size: 24)
  // 2 → 3（红，指向右下方 protomont）
  open-arrow(((956, 712), (982, 748), (1004, 790), (1020, 832)), stroke: 2.6pt + red, size: 24)
  // 3 → 4（黑）
  open-arrow(((984, 1372), (956, 1402), (922, 1428), (886, 1446)), stroke: 2.6pt + black, size: 24)
  // 4 → 1（黑）
  open-arrow(((330, 1394), (306, 1370), (282, 1346), (256, 1324)), stroke: 2.6pt + black, size: 24)
})
