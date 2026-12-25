// =====================================================================
// 图 2.11  多子小瓜虫（Ichthyophthirius multifiliis）生活史
// 原图 810 x 1260 px；坐标沿用原图像素（左上原点，y 向下）。
// 1 鱼鳃寄生 → 2 滋养体 → 3 单细胞包囊 → 4 二细胞 → 5 四细胞
// → 6 多子包囊 → 7 自由游动幼虫（tomite）→ 回到鱼体
// =====================================================================
#set page(width: 12cm, height: 18.667cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 810
#let H = 1260
#let u = 12cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 10pt, fill: black, anchor: "center", bold: false) = draw.content(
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
#let blob(pts, fill: none, stroke: 1pt + rgb("#3a3a2c"), n: 8) = draw.line(
  ..smooth(pts, n: n).map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
#let curve(pts, stroke: 1pt + rgb("#3a3a2c")) = draw.line(
  ..smooth(pts, closed: false, n: 8).map(p => P(p.at(0), p.at(1))), stroke: stroke)

// 开口箭头
#let open-arrow(pts, size: 17, stroke: 1.8pt + rgb("#111111")) = {
  let sm = smooth(pts, closed: false, n: 8)
  draw.line(..sm.map(p => P(p.at(0), p.at(1))), stroke: stroke)
  let e = sm.last()
  let b = sm.at(sm.len() - 3)
  let ang = calc.atan2(e.at(1) - b.at(1), e.at(0) - b.at(0))
  for da in (-0.44rad, 0.44rad) {
    let a = ang + da
    draw.line(P(e.at(0), e.at(1)), P(e.at(0) - calc.cos(a) * size, e.at(1) - calc.sin(a) * size), stroke: stroke)
  }
}

// 胞质细颗粒（浅色小点）
#let granules(cx, cy, rx, ry, n: 70, col: rgb("#e9ead2"), r: 1.6) = {
  for i in range(n) {
    let a = i * 2.39996
    let rr = 0.1 + 0.86 * calc.fract(i * 0.618)
    circ(cx + calc.cos(a) * rx * rr, cy + calc.sin(a) * ry * rr, r * (0.6 + 0.7 * calc.fract(i * 0.37)), fill: col)
  }
}
// 马蹄形大核（C 形深绿灰带）
#let horseshoe(cx, cy, r, a0: 50deg, a1: 310deg, w: 10, col: rgb("#7f8658")) = {
  let pts = ()
  for k in range(18) {
    let a = a0 + (a1 - a0) * k / 17
    pts.push((cx + calc.cos(a) * r, cy + calc.sin(a) * r))
  }
  draw.line(..smooth(pts, closed: false, n: 6).map(p => P(p.at(0), p.at(1))), stroke: (w * 1.3 * u) + col)
  draw.line(..smooth(pts, closed: false, n: 6).map(p => P(p.at(0), p.at(1))), stroke: (w * 0.6 * u) + rgb("#9aa06c"))
}
// 小瓜虫虫体（tomite / trophont 通用）：绿灰椭圆 + 马蹄核
#let tomite(cx, cy, rx, ry, ang: 0deg, cilia-n: 26, cilia-len: 9) = {
  ell(cx, cy, rx, ry, fill: rgb("#c6c79e"), stroke: rgb("#4a4a30"), sw: 1pt, angle: ang)
  ell(cx - rx * 0.1, cy - ry * 0.1, rx * 0.72, ry * 0.68, fill: rgb("#d4d5b2"), stroke: none, angle: ang)
  // 马蹄形大核
  let r = ang / 1deg * calc.pi / 180
  for k in range(11) {
    let a = (-130 + k * 26) * 1deg
    let lx = calc.cos(a) * rx * 0.5
    let ly = calc.sin(a) * ry * 0.5
    circ(cx + lx * calc.cos(r) - ly * calc.sin(r), cy + lx * calc.sin(r) + ly * calc.cos(r), rx * 0.16, fill: rgb("#7f8658"))
  }
  // 细小纤毛
  let rr = ang / 1deg * calc.pi / 180
  for i in range(cilia-n) {
    let t = i / cilia-n * 2 * calc.pi
    let lx = rx * calc.cos(t)
    let ly = ry * calc.sin(t)
    let x = cx + lx * calc.cos(rr) - ly * calc.sin(rr)
    let y = cy + lx * calc.sin(rr) + ly * calc.cos(rr)
    let nx = (lx / rx) * calc.cos(rr) - (ly / ry) * calc.sin(rr)
    let ny = (lx / rx) * calc.sin(rr) + (ly / ry) * calc.cos(rr)
    let nl = calc.sqrt(nx * nx + ny * ny)
    if nl > 0.001 {
      draw.line(P(x, y), P(x + nx / nl * cilia-len, y + ny / nl * cilia-len), stroke: 0.55pt + rgb("#5a5a40"))
    }
  }
}

#context canvas({
  draw.rect((0pt, 0pt), (12cm, -18.667cm), fill: white, stroke: none)

  // ===================== 1. 鱼头（鳃部寄生） =====================
  // 鱼体头部轮廓
  let fish = (
    (34, 214), (48, 178), (86, 150), (140, 126), (206, 104), (280, 84), (352, 68),
    (420, 54), (484, 42), (532, 40), (560, 56), (562, 112), (540, 150), (500, 178),
    (450, 196), (400, 218), (360, 250), (310, 286), (250, 304), (190, 310), (130, 300),
    (80, 282), (46, 252),
  )
  blob(fish, fill: rgb("#a6c1d6"), stroke: 1.3pt + rgb("#38464f"))
  // 背部深色与腹部浅色
  blob(((120, 140), (220, 108), (330, 82), (450, 60), (530, 52), (548, 70), (460, 82), (340, 100), (230, 128), (150, 158)),
    fill: rgb("#7f9db5"), stroke: none)
  blob(((48, 230), (110, 255), (190, 276), (270, 278), (340, 260), (300, 286), (230, 298), (160, 292), (90, 270)),
    fill: rgb("#e8eef2"), stroke: none)
  // 眼：白圈 + 黑瞳 + 高光
  circ(168, 142, 40, fill: rgb("#f4f6f7"), stroke: rgb("#2c363c"), sw: 2pt)
  circ(168, 142, 28, fill: rgb("#b9c8d0"), stroke: rgb("#5a6a74"), sw: 1pt)
  circ(166, 145, 17, fill: rgb("#12171a"))
  circ(160, 135, 6, fill: rgb("#ffffff"))
  // 口与唇
  curve(((34, 214), (62, 234), (104, 248), (146, 250)), stroke: 2.2pt + rgb("#2c363c"))
  curve(((48, 246), (80, 258), (118, 262)), stroke: 1.2pt + rgb("#5a6a74"))
  // 鳃盖弧线
  curve(((270, 84), (232, 140), (218, 210), (236, 270)), stroke: 1.4pt + rgb("#3c4a52"))
  curve(((308, 74), (268, 136), (252, 214), (270, 280)), stroke: 1.2pt + rgb("#4a5862"))
  // 体表白色小瓜虫寄生斑点（多处小水滴形）
  let spots = ((264, 84, 9, 15, -30), (296, 106, 8, 13, -26), (238, 128, 7, 12, -20), (318, 136, 9, 14, -24),
    (284, 158, 7, 12, -18), (344, 168, 8, 14, -22), (260, 188, 8, 12, -14), (312, 204, 8, 13, -16),
    (232, 220, 7, 11, -10), (338, 226, 9, 14, -18), (286, 242, 7, 11, -8), (220, 178, 7, 10, -16))
  for s in spots {
    ell(s.at(0), s.at(1), s.at(2), s.at(3), fill: rgb("#eef3f6"), stroke: rgb("#7f9db5"), sw: 0.8pt, angle: s.at(4) * 1deg)
  }

  // 外露的鳃弧（红色新月形，内有成排鳃丝）
  let gill = ((310, 286), (348, 250), (398, 204), (448, 160), (502, 122), (552, 96), (566, 108), (558, 160), (536, 216), (500, 262), (450, 292), (392, 306), (340, 306))
  blob(gill, fill: rgb("#c34e60"), stroke: 1.4pt + rgb("#6e2430"))
  // 鳃丝：沿弧形排列的深红羽状细线
  for row in range(3) {
    for k in range(20) {
      let t = k / 19
      let ax = 322 + t * 226
      let ay = 296 - t * 192 + row * 26
      draw.line(P(ax, ay), P(ax + 32, ay - 12 + row * 5), stroke: 2pt + rgb("#7e2032"))
      draw.line(P(ax + 6, ay + 3), P(ax + 28, ay + 14 + row * 4), stroke: 1.4pt + rgb("#9a2c40"))
    }
  }
  // 鳃丝上的小虫标记圈
  draw.circle(P(423, 230), radius: 17 * u, fill: none, stroke: 2.2pt + rgb("#f2f2ee"))
  draw.circle(P(423, 230), radius: 17 * u, fill: none, stroke: 1.2pt + rgb("#3a2028"))

  // 箭头：鳃 → 滋养体
  open-arrow(((423, 264), (424, 292), (425, 318), (426, 342)), size: 15, stroke: 1.8pt + black)
  T(248, 352, [1], size: 24pt, bold: true)

  // ===================== 2. 滋养体（trophont） =====================
  let t2x = 442
  let t2y = 438
  blob(((360, 452), (364, 402), (392, 360), (438, 342), (486, 356), (514, 394), (514, 444), (492, 490), (460, 520), (440, 536), (424, 520), (398, 494)),
    fill: rgb("#c9cba4"), stroke: 1.4pt + rgb("#4a4a30"))
  blob(((384, 420), (404, 378), (446, 358), (486, 372), (500, 408), (478, 446), (440, 460), (402, 452)),
    fill: rgb("#d6d7b4"), stroke: none)
  granules(440, 430, 62, 72, n: 55, col: rgb("#e4e5c2"), r: 2)
  // 马蹄形大核（位于虫体中央偏右）
  horseshoe(446, 428, 30, a0: -40deg, a1: 210deg, w: 8, col: rgb("#7f8658"))
  // 大量圆形空泡（透明泡，大小不一）
  let vs = ((418, 408, 9), (432, 392, 6), (452, 390, 12), (472, 404, 7), (476, 424, 9), (462, 440, 6),
    (438, 456, 9), (414, 442, 6), (400, 420, 5), (486, 446, 5), (424, 470, 6), (454, 470, 5),
    (442, 412, 5), (492, 390, 5), (408, 384, 4), (470, 470, 4), (392, 442, 5), (446, 384, 4))
  for v in vs {
    circ(v.at(0), v.at(1), v.at(2), fill: rgb("#eef0dc"), stroke: rgb("#4a4a30"), sw: 1pt)
  }
  // 底部附着柄与下垂的鞭毛/纤毛束
  blob(((420, 514), (436, 520), (440, 550), (424, 556), (412, 538)), fill: rgb("#c2c49c"), stroke: 1pt + rgb("#4a4a30"))
  let fl = ((420, 552, -26, 62), (426, 556, -12, 70), (430, 556, 2, 68), (436, 552, 18, 66), (442, 548, 32, 58), (410, 546, -40, 50))
  for f in fl {
    let a = f.at(2) * 1deg
    curve(((f.at(0), f.at(1)), (f.at(0) + calc.sin(a) * 16, f.at(1) + 28), (f.at(0) + calc.sin(a) * 24 - 10, f.at(1) + f.at(3) * 0.72), (f.at(0) + calc.sin(a) * 34 - 22, f.at(1) + f.at(3))), stroke: 1.4pt + rgb("#3a3a2c"))
  }
  T(456, 604, [2], size: 24pt, bold: true)

  // ===================== 3. 单细胞包囊 =====================
  let t3x = 722
  let t3y = 662
  blob(((648, 668), (646, 620), (670, 590), (712, 578), (756, 582), (790, 606), (800, 648), (796, 698), (774, 730), (736, 746), (694, 742), (660, 718)),
    fill: rgb("#c6c8a8"), stroke: 1.6pt + rgb("#3a3a2c"))
  blob(((660, 668), (658, 626), (680, 600), (716, 590), (752, 594), (780, 616), (788, 652), (784, 692), (764, 720), (734, 732), (698, 728), (670, 710)),
    fill: rgb("#d2d3b6"), stroke: 1pt + rgb("#8a8a62"))
  granules(t3x, t3y, 60, 66, n: 90, col: rgb("#ebecd6"), r: 2)
  // 偏心的暗色残余大核（弯月）
  horseshoe(730, 684, 34, a0: 55deg, a1: 195deg, w: 9, col: rgb("#6f744c"))
  T(790, 752, [3], size: 24pt, bold: true)

  // ===================== 4. 二细胞期 =====================
  let t4x = 700
  let t4y = 952
  // 外囊壁（两细胞共用的包膜）
  blob(((592, 950), (598, 904), (636, 878), (700, 872), (764, 878), (802, 902), (808, 950), (800, 996), (762, 1020), (700, 1026), (636, 1020), (598, 996)),
    fill: rgb("#d0d1b4"), stroke: 1.6pt + rgb("#3a3a2c"))
  // 两个半球形细胞
  blob(((604, 950), (608, 910), (640, 888), (684, 884), (696, 910), (696, 990), (682, 1012), (640, 1008), (608, 988)),
    fill: rgb("#c9cbaa"), stroke: 1.5pt + rgb("#3a3a2c"))
  blob(((700, 950), (700, 910), (714, 886), (758, 888), (792, 910), (800, 950), (792, 988), (758, 1008), (716, 1012), (702, 990)),
    fill: rgb("#c9cbaa"), stroke: 1.5pt + rgb("#3a3a2c"))
  granules(650, 948, 40, 54, n: 45, col: rgb("#e9ead2"), r: 1.8)
  granules(750, 948, 40, 54, n: 45, col: rgb("#e9ead2"), r: 1.8)
  // 两细胞边缘的暗色大核残余
  curve(((622, 916), (640, 896), (666, 894), (682, 906)), stroke: 6pt + rgb("#7c8058"))
  curve(((740, 994), (764, 1000), (786, 988)), stroke: 6pt + rgb("#7c8058"))
  T(712, 1048, [4], size: 24pt, bold: true)

  // ===================== 5. 四细胞期 =====================
  let t5x = 420
  let t5y = 1160
  // 四枚相互挤压的裂球（2×2 排列）
  let cells5 = ((380, 1124, 54, 44, -8), (452, 1120, 54, 44, 6), (400, 1190, 56, 46, 4), (474, 1188, 56, 46, -6))
  for c in cells5 {
    ell(c.at(0), c.at(1), c.at(2), c.at(3), fill: rgb("#c9cbaa"), stroke: rgb("#3a3a2c"), sw: 1.5pt, angle: c.at(4) * 1deg)
    ell(c.at(0) - 4, c.at(1) - 4, c.at(2) * 0.72, c.at(3) * 0.7, fill: rgb("#d4d5b8"), stroke: none, angle: c.at(4) * 1deg)
    // 细胞质内的小空泡环与颗粒
    for k in range(6) {
      circ(c.at(0) - 18 + calc.rem(k * 13, 38), c.at(1) - 12 + calc.rem(k * 17, 26), 3.2, fill: rgb("#eef0dc"), stroke: rgb("#4a4a30"), sw: 0.7pt)
    }
    granules(c.at(0), c.at(1), c.at(2) * 0.7, c.at(3) * 0.65, n: 22, col: rgb("#e9ead2"), r: 1.5)
  }
  T(392, 1228, [5], size: 24pt, bold: true)

  // ===================== 6. 多子包囊（tomont） =====================
  let t6x = 152
  let t6y = 958
  blob(((58, 962), (62, 916), (86, 888), (128, 876), (176, 880), (212, 900), (236, 932), (248, 974), (240, 1016), (214, 1044), (176, 1062), (128, 1064), (88, 1046), (66, 1012)),
    fill: rgb("#e2dfae"), stroke: 1.8pt + rgb("#3a3a2c"))
  // 内部紧密排列的 ~30 个小 tomite
  let small = ()
  for row in range(6) {
    for col in range(6) {
      let x = 82 + col * 27 + calc.rem(row, 2) * 11
      let y = 902 + row * 25
      let dx = (x - 152) / 84
      let dy = (y - 968) / 82
      if dx * dx + dy * dy < 0.95 {
        small.push((x, y))
      }
    }
  }
  for s in small {
    ell(s.at(0), s.at(1), 11, 8.5, fill: rgb("#b9bb8c"), stroke: rgb("#3a3a2c"), sw: 1pt, angle: 12deg)
    circ(s.at(0) - 2, s.at(1) - 1, 3.2, fill: rgb("#e4e6c8"), stroke: rgb("#4a4a30"), sw: 0.6pt)
    circ(s.at(0) + 4, s.at(1) + 2, 1.6, fill: rgb("#5e6040"))
    circ(s.at(0) - 5, s.at(1) + 3, 1.4, fill: rgb("#5e6040"))
  }
  T(70, 1054, [6], size: 24pt, bold: true)

  // ===================== 7. 自由游动幼虫（tomite ×4） =====================
  tomite(96, 662, 38, 25, ang: -14deg, cilia-n: 30, cilia-len: 10)
  tomite(188, 646, 42, 28, ang: 22deg, cilia-n: 32, cilia-len: 11)
  tomite(64, 744, 34, 24, ang: -24deg, cilia-n: 28, cilia-len: 9)
  tomite(148, 722, 40, 26, ang: 8deg, cilia-n: 30, cilia-len: 10)
  // 4 条细长鞭毛（自虫体一端伸出）
  curve(((56, 680), (24, 686), (10, 666), (-8, 662)), stroke: 1.1pt + rgb("#4a4a30"))
  curve(((224, 652), (244, 636), (252, 606)), stroke: 1.1pt + rgb("#4a4a30"))
  curve(((36, 754), (14, 790), (-6, 802)), stroke: 1.1pt + rgb("#4a4a30"))
  curve(((186, 706), (206, 690), (236, 692)), stroke: 1.1pt + rgb("#4a4a30"))
  T(18, 692, [7], size: 24pt, bold: true)

  // ===================== 阶段间箭头 =====================
  open-arrow(((336, 552), (352, 520), (372, 492), (396, 470)), size: 17)      // 7 → 2
  open-arrow(((520, 446), (570, 470), (622, 512), (660, 556)), size: 17)      // 2 → 3
  open-arrow(((726, 746), (728, 786), (728, 826), (726, 860)), size: 17)      // 3 → 4
  open-arrow(((640, 1010), (606, 1030), (568, 1054), (536, 1082)), size: 17)  // 4 → 5
  open-arrow(((340, 1110), (300, 1092), (256, 1080), (214, 1076)), size: 17)  // 5 → 6
  open-arrow(((128, 872), (124, 840), (118, 810), (114, 780)), size: 17)      // 6 → 7
})
