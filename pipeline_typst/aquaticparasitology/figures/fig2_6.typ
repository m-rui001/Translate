// =====================================================================
// 图 2.6  纤毛虫（Trichodina / 车轮虫类）在桡足类宿主上的生活史
// 原图 1250 x 1672 px；坐标沿用原图像素（左上原点，y 向下）。
// 阶段 1 Attached phoront → 2 Trophont → 3 Tomont → 4 Tomite → 5 Phoront
// =====================================================================
#set page(width: 14cm, height: 19.208cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1715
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
#let blob(pts, fill: none, stroke: 0.9pt + rgb("#555555"), n: 8) = draw.line(
  ..smooth(pts, n: n).map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
#let curve(pts, stroke: 0.9pt + rgb("#555555")) = draw.line(
  ..smooth(pts, closed: false, n: 8).map(p => P(p.at(0), p.at(1))), stroke: stroke)

// 带开口箭头的平滑曲线
#let open-arrow(pts, size: 22, stroke: 2.2pt + rgb("#222222")) = {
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

// 细胞外周的纤毛：沿椭圆参数方程均匀画短线
#let cilia(cx, cy, rx, ry, ang: 0deg, len: 13, col: rgb("#333333")) = {
  let m = 92
  let r = ang / 1deg * calc.pi / 180
  for i in range(m) {
    let t = i / m * 2 * calc.pi
    let lx = rx * calc.cos(t)
    let ly = ry * calc.sin(t)
    let x = cx + lx * calc.cos(r) - ly * calc.sin(r)
    let y = cy + lx * calc.sin(r) + ly * calc.cos(r)
    // 椭圆法向（近似）
    let nx = (lx / rx) * calc.cos(r) - (ly / ry) * calc.sin(r)
    let ny = (lx / rx) * calc.sin(r) + (ly / ry) * calc.cos(r)
    let nl = calc.sqrt(nx * nx + ny * ny)
    if nl > 0.001 {
      draw.line(P(x, y), P(x + nx / nl * len, y + ny / nl * len), stroke: 0.75pt + col)
    }
  }
}
// 胞质斑驳纹理（不规则浅灰斑块）
#let mottle(cx, cy, rx, ry, n: 18, col: rgb("#a7afb6")) = {
  for i in range(n) {
    let a = i * 2.39996
    let rr = 0.25 + 0.68 * calc.fract(i * 0.618)
    let px = cx + calc.cos(a) * rx * rr
    let py = cy + calc.sin(a) * ry * rr
    ell(px, py, rx * 0.16, ry * 0.11, fill: col, stroke: none, angle: (i * 47deg))
  }
}
// 绿色食物泡（带内部杆状/团块）
#let greenvac(cx, cy, rx, ry, rods: 3, angle: 0deg, label: none) = {
  ell(cx, cy, rx, ry, fill: rgb("#cfd08a"), stroke: rgb("#6f6f34"), sw: 1pt, angle: angle)
  ell(cx - rx * 0.08, cy - ry * 0.1, rx * 0.72, ry * 0.66, fill: rgb("#a9ad5e"), stroke: none, angle: angle)
  for k in range(rods) {
    let yy = cy + (k - (rods - 1) / 2) * ry * 0.42
    draw.line(P(cx - rx * 0.45, yy), P(cx + rx * 0.15, yy - 3), stroke: 4pt + rgb("#6c7436"))
  }
  if label != none {
    T(cx + rx * 0.35, cy + ry * 0.05, label, size: 8pt, bold: true)
  }
}
// 红色条纹状板层体（LB）
#let lamellar(cx, cy, rx, ry, angle: 0deg, n: 7) = {
  ell(cx, cy, rx, ry, fill: rgb("#d98a82"), stroke: rgb("#8a4740"), sw: 0.9pt, angle: angle)
  let r = angle / 1deg * calc.pi / 180
  for k in range(n) {
    let off = (k - (n - 1) / 2) * ry * 2 / n
    let lx = -rx * 0.85
    let ly = off
    let x1 = cx + lx * calc.cos(r) - ly * calc.sin(r)
    let y1 = cy + lx * calc.sin(r) + ly * calc.cos(r)
    let x2 = cx + rx * 0.85 * calc.cos(r) - ly * calc.sin(r)
    let y2 = cy + rx * 0.85 * calc.sin(r) + ly * calc.cos(r)
    draw.line(P(x1, y1), P(x2, y2), stroke: 1.3pt + rgb("#a44a44"))
  }
}

#context canvas({
  draw.rect((0pt, 0pt), (14cm, -18.726cm), fill: white, stroke: none)

  // ===================== 顶部：桡足类宿主 =====================
  // --- 触角（分节，带刚毛）---
  // 背侧触角：自头胸前端向上伸出，再向右上弯
  let segs1 = ((128, 205), (150, 150), (178, 100), (212, 72), (262, 52), (310, 44), (352, 36))
  draw.line(..smooth(segs1, closed: false, n: 6).map(p => P(p.at(0), p.at(1))), stroke: 9pt + rgb("#bdb6ae"))
  draw.line(..smooth(segs1, closed: false, n: 6).map(p => P(p.at(0), p.at(1))), stroke: 6pt + rgb("#d8d3cc"))
  for p in segs1 {
    circ(p.at(0), p.at(1), 5, fill: rgb("#c9c3bb"), stroke: rgb("#7e766c"), sw: 0.8pt)
  }
  for s in ((196, 96, -40), (240, 64, -50), (292, 46, -60), (336, 38, -70), (165, 128, -55)) {
    let a = s.at(2) * 1deg
    draw.line(P(s.at(0), s.at(1)), P(s.at(0) + calc.cos(a) * 26, s.at(1) + calc.sin(a) * 26), stroke: 2pt + rgb("#8d857b"))
  }
  // 腹侧触角：向右下斜伸
  let segs2 = ((110, 360), (140, 420), (188, 470), (246, 515), (310, 548), (370, 568), (420, 590))
  draw.line(..smooth(segs2, closed: false, n: 6).map(p => P(p.at(0), p.at(1))), stroke: 9pt + rgb("#bdb6ae"))
  draw.line(..smooth(segs2, closed: false, n: 6).map(p => P(p.at(0), p.at(1))), stroke: 6pt + rgb("#d8d3cc"))
  for p in segs2 { circ(p.at(0), p.at(1), 5, fill: rgb("#c9c3bb"), stroke: rgb("#7e766c"), sw: 0.8pt) }
  for s in ((180, 462, 60), (236, 508, 45), (300, 542, 30), (360, 564, 20)) {
    let a = s.at(2) * 1deg
    draw.line(P(s.at(0), s.at(1)), P(s.at(0) + calc.cos(a) * 24, s.at(1) + calc.sin(a) * 24), stroke: 2pt + rgb("#8d857b"))
  }

  // --- 卵囊：尾部基部上下两簇球形卵 ---
  let eggs = ((545, 150, 34), (588, 128, 34), (615, 172, 33), (566, 196, 34), (628, 218, 32),
    (575, 392, 34), (614, 370, 34), (626, 416, 32), (586, 438, 33))
  for e in eggs {
    circ(e.at(0), e.at(1), e.at(2), fill: rgb("#c9b9a6"), stroke: rgb("#7d6f5e"), sw: 1.2pt)
    circ(e.at(0) - e.at(2) * 0.28, e.at(1) - e.at(2) * 0.3, e.at(2) * 0.3, fill: rgb("#e3d8c8"))
  }

  // --- 尾叉（右侧放射状长刺） ---
  let furca = ((800, 238), (990, 180), (850, 252), (992, 245), (810, 258), (970, 292), (800, 250), (942, 322), (792, 244), (880, 330), (792, 232), (830, 300))
  for k in range(6) {
    let y2 = 180 + k * 28
    draw.line(P(812, 244), P(994, y2), stroke: 3.2pt + rgb("#bdb5ab"))
    draw.line(P(812, 244), P(994, y2), stroke: 1.4pt + rgb("#8d857c"))
  }

  // --- 头胸部（前体，宽大，棕褐色）---
  let prosome = (
    (108, 290), (122, 240), (160, 205), (214, 185), (280, 174), (350, 170),
    (420, 176), (478, 192), (520, 218), (540, 250), (538, 286), (522, 316),
    (486, 342), (440, 362), (386, 378), (326, 390), (262, 396), (204, 392),
    (158, 376), (126, 340),
  )
  blob(prosome, fill: rgb("#c89a7c"), stroke: 1.5pt + rgb("#6e4f3a"))
  // 头胸部背侧浅色高光与腹侧暗带
  blob(((150, 240), (215, 196), (310, 182), (420, 190), (492, 214), (438, 224), (330, 212), (230, 224), (165, 258)),
    fill: rgb("#e0bda0"), stroke: none)
  blob(((160, 372), (250, 390), (360, 382), (446, 356), (486, 336), (430, 350), (330, 362), (230, 360)),
    fill: rgb("#a87a5e"), stroke: none)
  // 体节分界弧线
  curve(((360, 172), (378, 230), (382, 310), (360, 388)), stroke: 1.4pt + rgb("#74543f"))
  curve(((430, 182), (446, 240), (448, 310), (430, 360)), stroke: 1.4pt + rgb("#74543f"))
  curve(((486, 198), (500, 250), (498, 312), (480, 344)), stroke: 1.4pt + rgb("#74543f"))
  // 眼点（黑色）与口
  circ(130, 292, 13, fill: rgb("#1c1a18"))
  circ(126, 288, 4, fill: rgb("#5a5650"))
  // 背面小圆斑（附着点）
  circ(290, 260, 12, fill: rgb("#d9b79a"), stroke: rgb("#8d6a50"), sw: 1pt)
  circ(290, 260, 5, fill: rgb("#b98f70"))

  // --- 后体（渐细的腹部，分节）---
  let urosome = (
    (530, 250), (575, 228), (630, 220), (690, 218), (740, 214), (790, 212),
    (815, 220), (818, 246), (802, 264), (760, 268), (712, 272), (658, 280),
    (606, 294), (558, 312), (532, 298),
  )
  blob(urosome, fill: rgb("#cba98c"), stroke: 1.4pt + rgb("#6e4f3a"))
  blob(((548, 262), (610, 238), (690, 228), (770, 222), (800, 224), (770, 232), (690, 238), (610, 250), (560, 278)),
    fill: rgb("#e3c7ab"), stroke: none)
  for x in (590, 625, 660, 695, 730, 765, 795) {
    draw.line(P(x, 220), P(x - 4, 278), stroke: 1.2pt + rgb("#7a5a44"))
  }

  // 红色圆圈标记寄生部位 + 引出红线
  draw.circle(P(293, 368), radius: 58 * u, fill: none, stroke: 4.5pt + rgb("#e26a6a"))
  draw.line(P(335, 415), P(560, 556), stroke: 5pt + rgb("#e26a6a"))

  // ===================== 阶段 1：Attached phoront =====================
  let c1x = 737
  let c1y = 642
  draw.circle(P(c1x, c1y), radius: 213 * u, fill: none, stroke: 6pt + rgb("#e26a6a"))
  T(905, 482, [1], size: 18pt, bold: true)
  // 虫体（卵圆形，倾斜）
  ell(c1x, c1y, 172, 136, fill: rgb("#ccd3d4"), stroke: rgb("#4f5a5c"), sw: 1.3pt, angle: -8deg)
  cilia(c1x, c1y, 172, 136, ang: -8deg, len: 11)
  mottle(c1x, c1y, 158, 122, n: 26)
  // 顶部附着盘/柄（漏斗状）
  blob(((628, 438), (660, 448), (686, 476), (702, 512), (676, 520), (654, 492), (630, 470)),
    fill: rgb("#dcdcdc"), stroke: 0.9pt + rgb("#8a8a8a"))
  // 食物泡（环状大泡）
  circ(642, 668, 27, fill: rgb("#e8e4e0"), stroke: rgb("#777777"), sw: 1.2pt)
  circ(642, 668, 17, fill: rgb("#c2cacb"), stroke: rgb("#999999"), sw: 0.8pt)
  // 星状结构（两处）
  for st in ((692, 562, 26), (780, 540, 22)) {
    for k in range(9) {
      let a = k * 40deg
      draw.line(P(st.at(0), st.at(1)), P(st.at(0) + calc.cos(a) * st.at(2) * 1.5, st.at(1) + calc.sin(a) * st.at(2) * 0.9), stroke: 2pt + rgb("#6f6f6a"))
    }
    circ(st.at(0), st.at(1), 7, fill: rgb("#8a8a84"))
  }
  // 板层体 LB（红纹）+ 圈注 “LB”
  lamellar(834, 612, 48, 28, angle: 8deg, n: 8)
  circ(838, 598, 23, fill: rgb("#ffffff"), stroke: rgb("#4f5a5c"), sw: 1.2pt)
  T(838, 598, [LB], size: 8pt, bold: true)
  // 大核 MN（橙褐色，内含小圆）
  ell(715, 728, 42, 30, fill: rgb("#dba98a"), stroke: rgb("#8a5c40"), sw: 1pt, angle: 6deg)
  for p in ((700, 720, 9), (726, 722, 8), (708, 740, 8), (730, 742, 7)) { circ(p.at(0), p.at(1), p.at(2), fill: rgb("#b87a58")) }
  T(716, 732, [MN], size: 8pt, fill: white, bold: true)
  // 两个小红色板层体与小绿泡
  lamellar(660, 640, 22, 15, angle: -30deg, n: 5)
  lamellar(758, 632, 22, 15, angle: 24deg, n: 5)
  for g in ((634, 716, 14), (812, 668, 13), (838, 690, 8)) {
    circ(g.at(0), g.at(1), g.at(2), fill: rgb("#c7c98a"), stroke: rgb("#6f6f34"), sw: 0.9pt)
    for k in range(4) { circ(g.at(0) + calc.cos(k * 90deg) * g.at(2) * 0.4, g.at(1) + calc.sin(k * 90deg) * g.at(2) * 0.4, 2, fill: rgb("#6f7a38")) }
  }
  T(660, 952, [附着的附着体], size: 10pt, bold: true)

  // ===================== 阶段 2：Trophont =====================
  let c2x = 1048
  let c2y = 1042
  ell(c2x, c2y, 78, 128, fill: rgb("#ccd2da"), stroke: rgb("#5a626c"), sw: 1.2pt, angle: 6deg)
  cilia(c2x, c2y, 78, 128, ang: 6deg, len: 11)
  mottle(c2x, c2y, 68, 112, n: 22, col: rgb("#a4acb6"))
  greenvac(1046, 972, 54, 38, rods: 4, angle: 6deg)
  greenvac(1038, 1108, 54, 38, rods: 4, angle: 6deg)
  T(1052, 1124, [fv], size: 8.5pt, bold: true)
  T(1192, 1012, [2], size: 18pt, bold: true)
  T(1042, 1240, [滋养体], size: 10pt, bold: true)

  // ===================== 阶段 3：Tomont =====================
  let c3x = 722
  let c3y = 1462
  draw.circle(P(c3x, c3y), radius: 232 * u, fill: rgb("#d9dde3"), stroke: 2pt + rgb("#5c646e"))
  // 囊内淡色斑驳
  for i in range(40) {
    let a = i * 2.39996
    let rr = 0.2 + 0.78 * calc.fract(i * 0.618)
    ell(c3x + calc.cos(a) * 210 * rr, c3y + calc.sin(a) * 210 * rr, 26, 16, fill: rgb("#cdd2d9"), stroke: none, angle: (i * 41deg))
  }
  // 三个 tomite 细胞
  let tomite(cx, cy, rx, ry, ang, fv: false) = {
    ell(cx, cy, rx, ry, fill: rgb("#cbd1d8"), stroke: rgb("#4f585f"), sw: 1.2pt, angle: ang)
    cilia(cx, cy, rx, ry, ang: ang, len: 10)
    mottle(cx, cy, rx - 8, ry - 8, n: 12, col: rgb("#a4acb4"))
  }
  tomite(760, 1322, 76, 98, 10deg)
  greenvac(742, 1292, 34, 26, rods: 3, angle: 10deg)
  greenvac(788, 1348, 34, 26, rods: 3, angle: 10deg)
  tomite(556, 1424, 82, 104, -14deg)
  greenvac(534, 1396, 36, 28, rods: 3, angle: -14deg)
  greenvac(584, 1456, 36, 28, rods: 3, angle: -14deg)
  tomite(700, 1568, 84, 70, 4deg)
  greenvac(668, 1562, 36, 28, rods: 3, angle: 4deg, label: [fv])
  greenvac(728, 1582, 32, 26, rods: 3, angle: 4deg)
  T(986, 1488, [3], size: 18pt, bold: true)
  T(720, 1690, [分裂体], size: 10pt, bold: true)

  // ===================== 阶段 4：Tomite =====================
  let c4x = 197
  let c4y = 1304
  ell(c4x, c4y, 96, 126, fill: rgb("#cbd1d8"), stroke: rgb("#4f585f"), sw: 1.2pt, angle: -8deg)
  cilia(c4x, c4y, 96, 126, ang: -8deg, len: 11)
  mottle(c4x, c4y, 84, 112, n: 22, col: rgb("#a4acb4"))
  // 三个绿色食物泡，其中一个标 fp
  greenvac(146, 1272, 40, 40, rods: 2, angle: 0deg)
  greenvac(208, 1368, 46, 38, rods: 3, angle: 0deg)
  greenvac(238, 1258, 38, 50, rods: 3, angle: 12deg)
  T(248, 1238, [fp], size: 9pt, bold: true)
  T(58, 1208, [4], size: 18pt, bold: true)
  T(215, 1496, [分裂子], size: 10pt, bold: true)

  // ===================== 阶段 5：Phoront =====================
  let c5x = 192
  let c5y = 738
  ell(c5x, c5y, 112, 146, fill: rgb("#cbd1d4"), stroke: rgb("#4f585f"), sw: 1.2pt, angle: 4deg)
  cilia(c5x, c5y, 112, 146, ang: 4deg, len: 11)
  mottle(c5x, c5y, 98, 130, n: 24, col: rgb("#a4acb0"))
  // 红色条纹板层体
  lamellar(302, 748, 34, 52, angle: -8deg, n: 8)
  // 橙色食物泡（3 个）
  for o in ((178, 700, 21), (176, 796, 23), (198, 886, 21)) {
    circ(o.at(0), o.at(1), o.at(2), fill: rgb("#e8b46a"), stroke: rgb("#8a5c22"), sw: 1.1pt)
    circ(o.at(0) - o.at(2) * 0.25, o.at(1) - o.at(2) * 0.3, o.at(2) * 0.35, fill: rgb("#f6d9a8"))
  }
  // 绿色食物泡（2 个）
  for g in ((126, 850, 28), (246, 822, 19)) {
    circ(g.at(0), g.at(1), g.at(2), fill: rgb("#a9b062"), stroke: rgb("#5e6428"), sw: 1.1pt)
    circ(g.at(0) - g.at(2) * 0.25, g.at(1) - g.at(2) * 0.3, g.at(2) * 0.35, fill: rgb("#cfd48e"))
  }
  T(66, 608, [5], size: 18pt, bold: true)
  T(165, 972, [附着体], size: 10pt, bold: true)

  // ===================== 阶段间箭头 =====================
  let red = rgb("#e26a6a")
  open-arrow(((934, 762), (962, 800), (986, 838), (1004, 874)), stroke: 2.6pt + red, size: 24)
  open-arrow(((1012, 1192), (984, 1222), (952, 1246), (918, 1262)), stroke: 2.6pt + black, size: 24)
  open-arrow(((418, 1288), (382, 1310), (340, 1328), (298, 1342)), stroke: 2.6pt + black, size: 24)
  open-arrow(((144, 1040), (136, 1002), (130, 966), (126, 928)), stroke: 2.6pt + black, size: 24)
  open-arrow(((360, 680), (398, 670), (438, 660), (478, 654)), stroke: 2.6pt + red, size: 22)
})
