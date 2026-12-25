// =====================================================================
// 图 2.13  禽疟原虫（Plasmodium relictum）生活史示意图
// 原图 1250 x 856 px；坐标沿用原图像素（左上原点，y 向下）。
// 中间：企鹅宿主 + 蚊叮咬放大圈；周围 1–10 各发育阶段。
// =====================================================================
#set page(width: 16cm, height: 10.957cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 856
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

// 开口箭头（可选颜色/线宽/箭头大小）
#let open-arrow(pts, size: 15, stroke: 1.4pt + rgb("#111111")) = {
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

// 紫色虫体细胞（圆形/椭圆，带核与颗粒）
#let pcell(cx, cy, rx, ry, ang: 0deg, nuc: true, gran: true) = {
  ell(cx, cy, rx, ry, fill: rgb("#c9b8e0"), stroke: rgb("#5a4478"), sw: 0.8pt, angle: ang)
  ell(cx - rx * 0.1, cy - ry * 0.12, rx * 0.72, ry * 0.7, fill: rgb("#d9ccec"), stroke: none, angle: ang)
  if gran {
    for i in range(9) {
      let a = i * 2.4
      circ(cx + calc.cos(a) * rx * 0.42, cy + calc.sin(a) * ry * 0.42, 1.5, fill: rgb("#7a5a9c"))
    }
  }
  if nuc {
    ell(cx + rx * 0.24, cy + ry * 0.28, rx * 0.34, ry * 0.4, fill: rgb("#6a4a9c"), stroke: none, angle: ang)
  }
}
// 红细胞（粉红双凹盘状）
#let rbc(cx, cy, rx, ry, ang: 0deg) = {
  ell(cx, cy, rx, ry, fill: rgb("#e9a9a9"), stroke: rgb("#a95c5c"), sw: 0.9pt, angle: ang)
  ell(cx, cy, rx * 0.78, ry * 0.74, fill: rgb("#f2c0c0"), stroke: none, angle: ang)
}

#context canvas({
  draw.rect((0pt, 0pt), (16cm, -10.957cm), fill: white, stroke: none)

  // ===================== 中央：企鹅宿主 =====================
  // 黑色身体剪影（背部、头部一体）
  blob(((566, 196), (604, 160), (650, 152), (686, 172), (700, 214), (708, 264), (724, 330), (738, 420), (744, 520), (742, 620), (730, 700), (708, 756), (674, 792), (636, 798), (598, 792), (562, 756), (538, 700), (522, 620), (516, 520), (520, 420), (536, 330), (550, 270)),
    fill: rgb("#2e3234"), stroke: none)
  // 白色腹部（前胸至下腹）
  blob(((568, 246), (604, 226), (640, 238), (660, 286), (682, 356), (704, 444), (716, 532), (714, 618), (698, 688), (674, 742), (644, 768), (612, 764), (584, 736), (560, 684), (542, 616), (534, 536), (536, 452), (546, 372), (556, 306)),
    fill: rgb("#f7f4ec"), stroke: none)
  // 腹部右侧柔和阴影
  blob(((664, 348), (700, 450), (716, 548), (710, 640), (686, 720), (660, 748), (684, 690), (698, 614), (700, 536), (686, 448), (666, 372)),
    fill: rgb("#e4dfd2"), stroke: none)
  // 胸前淡黄色斑块
  blob(((540, 252), (572, 238), (604, 244), (606, 272), (584, 294), (552, 294), (538, 274)),
    fill: rgb("#f0dc94"), stroke: none)
  blob(((556, 258), (580, 248), (596, 254), (598, 272), (578, 284), (556, 280)),
    fill: rgb("#f7eca8"), stroke: none)
  // 左鳍状肢（画面左，深色带亮边）
  blob(((540, 356), (508, 432), (484, 520), (470, 610), (474, 670), (494, 686), (512, 650), (524, 578), (538, 500), (552, 426), (556, 380)),
    fill: rgb("#24282a"), stroke: none)
  blob(((540, 390), (520, 450), (504, 520), (492, 590), (490, 640), (502, 650), (512, 606), (522, 540), (536, 466), (548, 404)),
    fill: rgb("#4a5052"), stroke: none)
  // 右鳍状肢
  blob(((702, 344), (730, 408), (750, 490), (760, 580), (756, 650), (738, 678), (726, 646), (720, 580), (714, 500), (702, 426), (692, 378)),
    fill: rgb("#24282a"), stroke: none)
  blob(((712, 376), (732, 440), (746, 510), (752, 580), (748, 628), (738, 640), (730, 598), (724, 530), (716, 460), (706, 400)),
    fill: rgb("#484e50"), stroke: none)
  // 头部轮廓与白色面颊
  blob(((578, 198), (578, 166), (598, 142), (630, 132), (660, 138), (682, 158), (686, 188), (672, 210), (646, 224), (608, 224), (584, 212)),
    fill: rgb("#2b2f31"), stroke: none)
  blob(((590, 180), (606, 160), (636, 150), (658, 160), (664, 180), (654, 198), (630, 210), (606, 206), (592, 194)),
    fill: rgb("#f7f4ec"), stroke: none)
  // 眼（黑色，带高光）
  circ(630, 178, 6.4, fill: rgb("#151818"))
  circ(628, 176, 2.2, fill: rgb("#ffffff"))
  // 喙（黄橙色，细长尖锐，指向左侧）
  blob(((590, 180), (552, 172), (512, 166), (468, 162), (474, 174), (508, 182), (550, 194), (586, 202), (598, 192)),
    fill: rgb("#f0b63a"), stroke: 1.2pt + rgb("#6a4c1a"))
  draw.line(P(476, 168), P(586, 188), stroke: 0.9pt + rgb("#a8762a"))
  blob(((592, 190), (568, 188), (568, 199), (590, 202)), fill: rgb("#e0a02c"), stroke: none)
  // 脚（黑色蹼足）
  blob(((574, 780), (566, 804), (534, 822), (548, 834), (588, 828), (598, 800)),
    fill: rgb("#24282a"), stroke: none)
  blob(((642, 784), (646, 808), (676, 826), (664, 836), (626, 828), (620, 802)),
    fill: rgb("#24282a"), stroke: none)
  // 腹部羽毛细纹（淡灰弧线）
  for i in range(9) {
    let y = 420 + i * 32
    curve(((558, y), (606, y + 10), (660, y + 8), (700, y - 8)), stroke: 0.7pt + rgb("#cfc9ba"))
  }
  for i in range(5) {
    let y = 470 + i * 34
    curve(((552, y), (584, y + 8), (620, y + 6)), stroke: 0.6pt + rgb("#d8d2c4"))
  }

  // ===================== 蚊叮咬放大圈 =====================
  let ix = 352
  let iy = 368
  let ir = 140
  draw.circle(P(ix, iy), radius: ir * u, fill: rgb("#f5f0e2"), stroke: 5pt + rgb("#e8686a"))
  // 圆内皮肤（右上浅黄色）
  blob(((352, 228), (424, 248), (480, 320), (486, 400), (462, 454), (418, 474), (380, 460), (330, 402), (300, 332), (318, 266)),
    fill: rgb("#efe4b6"), stroke: none)
  // 圆内羽毛暗部（左下深灰，沿斜线边界）
  blob(((456, 236), (430, 300), (388, 380), (344, 452), (310, 492), (360, 506), (420, 498), (440, 456), (466, 390), (486, 320), (480, 268)),
    fill: rgb("#2b2e30"), stroke: none)
  // 羽毛纹理
  for k in range(8) {
    let t = k / 7
    let x1 = 458 - t * 46
    let y1 = 246 + t * 8
    let x2 = 326 - t * 30
    let y2 = 474 + t * 14
    curve(((x1, y1), ((x1 + x2) / 2 + 14, (y1 + y2) / 2 - 6), (x2, y2)), stroke: 0.9pt + rgb("#55595b"))
  }
  // 蚊：腹部（红褐色，分节）
  ell(414, 352, 30, 13, fill: rgb("#c0643c"), stroke: 0.9pt + rgb("#5a2a1c"), angle: 18deg)
  for k in range(4) {
    draw.line(P(399 + k * 10, 341 + k * 2), P(406 + k * 10, 363 + k * 2), stroke: 0.7pt + rgb("#7a3a24"))
  }
  ell(410, 350, 16, 5, fill: rgb("#d88a62"), stroke: none, angle: 18deg)
  // 胸、头（黑色）
  ell(372, 342, 17, 13, fill: rgb("#222628"), stroke: none, angle: -28deg)
  circ(350, 336, 9, fill: rgb("#1e2224"))
  // 翅（两片半透明灰，叠在胸后上方）
  ell(408, 317, 34, 11, fill: rgb("#d6d6cf"), stroke: 0.8pt + rgb("#6a6a62"), angle: -24deg)
  ell(398, 309, 26, 8, fill: rgb("#e6e6df"), stroke: 0.7pt + rgb("#7a7a72"), angle: -34deg)
  draw.line(P(384, 326), P(434, 310), stroke: 0.6pt + rgb("#8a8a82"))
  // 口器刺入皮肤，红点
  draw.line(P(342, 334), P(312, 318), stroke: 2pt + rgb("#1a1c1e"))
  circ(310, 317, 4.2, fill: rgb("#e0483e"))
  // 触角
  curve(((346, 328), (336, 312), (322, 302)), stroke: 0.9pt + rgb("#1a1c1e"))
  curve(((350, 326), (344, 308), (334, 296)), stroke: 0.8pt + rgb("#1a1c1e"))
  // 足（六条细长黑线，落于皮肤/羽毛上）
  curve(((362, 350), (340, 366), (316, 372), (292, 370)), stroke: 1.3pt + rgb("#1a1c1e"))
  curve(((368, 356), (350, 382), (330, 398), (306, 404)), stroke: 1.3pt + rgb("#1a1c1e"))
  curve(((374, 360), (364, 392), (350, 414), (334, 426)), stroke: 1.2pt + rgb("#1a1c1e"))
  curve(((380, 332), (396, 304), (418, 286), (444, 278)), stroke: 1.3pt + rgb("#1a1c1e"))
  curve(((386, 340), (410, 324), (436, 318), (462, 320)), stroke: 1.2pt + rgb("#1a1c1e"))
  curve(((386, 352), (412, 356), (438, 366), (458, 384)), stroke: 1.2pt + rgb("#1a1c1e"))
  // 连接线 + 企鹅肩部的小圆圈
  draw.line(P(486, 330), P(524, 322), stroke: 5pt + rgb("#e8686a"))
  draw.circle(P(548, 320), radius: 27 * u, fill: none, stroke: 5pt + rgb("#e8686a"))
  // 小圆圈内的蚊剪影
  ell(548, 322, 7, 3, fill: rgb("#c0643c"), stroke: none, angle: 20deg)
  circ(542, 319, 3.2, fill: rgb("#222628"))
  ell(557, 316, 9, 3, fill: rgb("#d6d6cf"), stroke: 0.6pt + rgb("#6a6a62"), angle: -30deg)
  draw.line(P(540, 319), P(532, 313), stroke: 1pt + rgb("#1a1c1e"))
  curve(((546, 325), (552, 332), (562, 334)), stroke: 0.9pt + rgb("#1a1c1e"))
  curve(((550, 320), (558, 324), (566, 328)), stroke: 0.9pt + rgb("#1a1c1e"))

  // ===================== 阶段 1：微配子（带鞭毛） =====================
  let s1x = 288
  let s1y = 620
  for k in range(9) {
    let a = (-80 + k * 38) * 1deg
    let dx = calc.cos(a)
    let dy = calc.sin(a)
    curve(((s1x + dx * 22, s1y + dy * 18), (s1x + dx * 44 - dy * 10, s1y + dy * 40 + dx * 8),
      (s1x + dx * 58 + dy * 10, s1y + dy * 50), (s1x + dx * 76 - dy * 8, s1y + dy * 62)), stroke: 1.5pt + rgb("#4a3a78"))
  }
  pcell(s1x, s1y, 34, 26, ang: -12deg)
  T(254, 704, [1], size: 26pt, bold: true)

  // ===================== 阶段 2：圆形配子体 =====================
  pcell(268, 790, 31, 31, nuc: false)
  ell(276, 802, 11, 13, fill: rgb("#6a4a9c"), stroke: none)
  T(232, 830, [2], size: 26pt, bold: true)

  // ===================== 阶段 3：配子（带单鞭毛） =====================
  pcell(74, 622, 38, 36, nuc: false)
  ell(60, 632, 18, 20, fill: rgb("#6a4a9c"), stroke: none, angle: 20deg)
  curve(((110, 606), (140, 590), (166, 560), (188, 570), (206, 596)), stroke: 1.6pt + rgb("#4a3a78"))
  T(32, 670, [3], size: 26pt, bold: true)

  // ===================== 阶段 4：两个香蕉形动合子 =====================
  let s4a = ((18, 268), (44, 276), (68, 320), (78, 372), (72, 404), (54, 410), (40, 382), (26, 336), (12, 292))
  let s4b = ((108, 258), (132, 268), (148, 314), (148, 364), (138, 396), (122, 398), (112, 366), (102, 320), (98, 282))
  for b in (s4a, s4b) {
    blob(b, fill: rgb("#c9b8e0"), stroke: 1pt + rgb("#5a4478"))
  }
  for b in (s4a, s4b) {
    for k in range(7) {
      let px = b.at(1).at(0) + (b.at(7).at(0) - b.at(1).at(0)) * k / 8 + 2
      let py = b.at(1).at(1) + (b.at(7).at(1) - b.at(1).at(1)) * k / 8
      circ(px, py, 1.5, fill: rgb("#7a5a9c"))
    }
  }
  ell(46, 346, 8, 15, fill: rgb("#6a4a9c"), stroke: none, angle: -22deg)
  ell(130, 336, 8, 15, fill: rgb("#6a4a9c"), stroke: none, angle: 4deg)
  T(40, 226, [4], size: 26pt, bold: true)

  // ===================== 阶段 5：卵囊群（孢子增殖） =====================
  let oc1 = (222, 142)
  let oc2 = (372, 132)
  for oc in (oc1, oc2) {
    blob(((oc.at(0) - 64, oc.at(1)), (oc.at(0) - 58, oc.at(1) - 46), (oc.at(0) - 24, oc.at(1) - 60), (oc.at(0) + 20, oc.at(1) - 56), (oc.at(0) + 58, oc.at(1) - 30), (oc.at(0) + 66, oc.at(1) + 16), (oc.at(0) + 40, oc.at(1) + 50), (oc.at(0) - 8, oc.at(1) + 58), (oc.at(0) - 48, oc.at(1) + 40)),
      fill: rgb("#f0ecf6"), stroke: 1pt + rgb("#8a7a9c"))
    for row in range(5) {
      for col in range(6) {
        let x = oc.at(0) - 48 + col * 20 + calc.rem(row, 2) * 9
        let y = oc.at(1) - 42 + row * 20
        let dx = (x - oc.at(0)) / 58
        let dy = (y - oc.at(1)) / 48
        if dx * dx + dy * dy < 0.92 {
          ell(x, y, 9, 5.5, fill: rgb("#cabae2"), stroke: rgb("#5a4478"), sw: 0.6pt, angle: (row * 20 + col * 25) * 1deg)
          circ(x, y, 2.2, fill: rgb("#6a4a9c"))
        }
      }
    }
  }
  // 5 上方游离的小孢子（3 个）
  for s in ((424, 42, 14, 9, 20), (462, 38, 14, 9, 10), (390, 66, 13, 9, -18)) {
    ell(s.at(0), s.at(1), s.at(2), s.at(3), fill: rgb("#cabae2"), stroke: rgb("#5a4478"), sw: 0.8pt, angle: s.at(4) * 1deg)
    circ(s.at(0), s.at(1), 3, fill: rgb("#6a4a9c"))
  }
  T(134, 84, [5], size: 26pt, bold: true)
  // 粗黑箭头 5 → 6
  open-arrow(((448, 108), (520, 106), (600, 106), (676, 106)), size: 28, stroke: 5pt + black)

  // ===================== 阶段 6：肝细胞内裂体增殖 =====================
  let hc1 = (760, 108)
  let hc2 = (896, 116)
  for hc in (hc1, hc2) {
    blob(((hc.at(0) - 70, hc.at(1) + 4), (hc.at(0) - 56, hc.at(1) - 46), (hc.at(0) - 10, hc.at(1) - 62), (hc.at(0) + 44, hc.at(1) - 50), (hc.at(0) + 72, hc.at(1) - 6), (hc.at(0) + 62, hc.at(1) + 48), (hc.at(0) + 16, hc.at(1) + 66), (hc.at(0) - 38, hc.at(1) + 52)),
      fill: rgb("#d8a88c"), stroke: 1pt + rgb("#8a5c44"))
    ell(hc.at(0) + 24, hc.at(1) + 22, 24, 18, fill: rgb("#9c5636"), stroke: rgb("#6e3820"), sw: 0.8pt, angle: 12deg)
  }
  for p in ((734, 92, 12), (766, 78, 10), (784, 108, 11), (748, 124, 10), (804, 86, 9), (892, 88, 10), (918, 110, 11), (876, 112, 9), (888, 134, 10)) {
    circ(p.at(0), p.at(1), p.at(2), fill: rgb("#c4b2de"), stroke: rgb("#5a4478"), sw: 0.7pt)
    circ(p.at(0) + 2, p.at(1) + 1, p.at(2) * 0.4, fill: rgb("#6a4a9c"))
  }
  T(672, 44, [6], size: 26pt, bold: true)

  // ===================== 阶段 7：巨噬细胞内裂体 =====================
  for m in ((1094, 276, 1.06, -12deg), (1160, 392, 1.0, 8deg)) {
    let mx = m.at(0)
    let my = m.at(1)
    let ms = m.at(2)
    blob(((mx - 60 * ms, my - 12 * ms), (mx - 44 * ms, my - 48 * ms), (mx - 4 * ms, my - 40 * ms), (mx + 22 * ms, my - 62 * ms), (mx + 58 * ms, my - 44 * ms), (mx + 72 * ms, my - 6 * ms), (mx + 56 * ms, my + 26 * ms), (mx + 62 * ms, my + 44 * ms), (mx + 32 * ms, my + 46 * ms), (mx + 12 * ms, my + 30 * ms), (mx - 16 * ms, my + 44 * ms), (mx - 40 * ms, my + 30 * ms), (mx - 66 * ms, my + 34 * ms), (mx - 50 * ms, my + 8 * ms)),
      fill: rgb("#7a3c28"), stroke: 1pt + rgb("#4a2216"))
    ell(mx + 30 * ms, my - 16 * ms, 22 * ms, 26 * ms, fill: rgb("#4e2216"), stroke: none, angle: 10deg)
    for k in range(3) {
      let a = 150 + k * 90
      circ(mx + calc.cos(a * 1deg) * 28 * ms, my + calc.sin(a * 1deg) * 24 * ms, 8.5 * ms, fill: rgb("#c4b2de"), stroke: rgb("#5a4478"), sw: 0.7pt)
      circ(mx + calc.cos(a * 1deg) * 28 * ms + 2, my + calc.sin(a * 1deg) * 24 * ms, 3.2 * ms, fill: rgb("#6a4a9c"))
    }
  }
  // 游离裂殖子小点
  for p in ((1124, 450, 6), (1142, 462, 5), (1122, 474, 4), (982, 598, 5), (996, 610, 4), (1004, 590, 4), (968, 662, 5), (984, 668, 4), (944, 502, 5), (958, 496, 4), (948, 512, 4)) {
    circ(p.at(0), p.at(1), p.at(2), fill: rgb("#c4b2de"), stroke: rgb("#5a4478"), sw: 0.6pt)
    circ(p.at(0), p.at(1), p.at(2) * 0.4, fill: rgb("#6a4a9c"))
  }
  T(1206, 282, [7], size: 26pt, bold: true)

  // ===================== 阶段 8：红细胞内裂体增殖 =====================
  rbc(1078, 534, 50, 31, ang: -16deg)
  rbc(1042, 638, 50, 29, ang: -50deg)
  rbc(1152, 636, 31, 49, ang: 8deg)
  // 上细胞：菊形团裂体
  ell(1078, 534, 29, 18, fill: rgb("#d9a0a0"), stroke: rgb("#a95c5c"), sw: 0.8pt, angle: -16deg)
  for k in range(5) {
    let a = (k * 72 + 18) * 1deg
    circ(1078 + calc.cos(a) * 15, 534 + calc.sin(a) * 9, 6, fill: rgb("#b8a4d8"), stroke: rgb("#5a4478"), sw: 0.6pt)
    circ(1078 + calc.cos(a) * 15, 534 + calc.sin(a) * 9, 2.4, fill: rgb("#6a4a9c"))
  }
  circ(1078, 534, 5, fill: rgb("#6a4a9c"))
  // 左下细胞：两个小裂体
  ell(1042, 638, 30, 16, fill: rgb("#d9a0a0"), stroke: rgb("#a95c5c"), sw: 0.8pt, angle: -50deg)
  for p in ((1028, 628), (1050, 646)) {
    circ(p.at(0), p.at(1), 8, fill: rgb("#c4b2de"), stroke: rgb("#5a4478"), sw: 0.6pt)
    circ(p.at(0), p.at(1), 3.4, fill: rgb("#6a4a9c"))
  }
  // 右侧竖放红细胞：小裂体
  for p in ((1152, 612, 8), (1162, 642, 8), (1140, 648, 7), (1150, 664, 6)) {
    circ(p.at(0), p.at(1), p.at(2), fill: rgb("#c4b2de"), stroke: rgb("#5a4478"), sw: 0.7pt)
    circ(p.at(0), p.at(1), p.at(2) * 0.4, fill: rgb("#6a4a9c"))
  }
  T(1014, 456, [8], size: 26pt, bold: true)
  // 红细胞之间的循环小弯箭头
  open-arrow(((1128, 600), (1136, 580), (1150, 566), (1168, 558)), size: 11, stroke: 1.3pt + black)
  open-arrow(((1102, 606), (1090, 588), (1078, 574), (1064, 566)), size: 11, stroke: 1.3pt + black)
  open-arrow(((1104, 672), (1088, 682), (1072, 680), (1060, 672)), size: 11, stroke: 1.3pt + black)
  open-arrow(((1172, 682), (1158, 696), (1140, 700), (1124, 694)), size: 11, stroke: 1.3pt + black)

  // ===================== 阶段 9：环状体期红细胞 =====================
  let r9x = 884
  let r9y = 382
  circ(r9x, r9y, 58, fill: rgb("#e9a9a9"), stroke: rgb("#a95c5c"), sw: 1.4pt)
  // 环状体：胞质环 + 大空泡
  circ(r9x, r9y, 44, fill: rgb("#e6b0b0"), stroke: rgb("#b06a72"), sw: 1pt)
  circ(r9x + 2, r9y - 2, 34, fill: rgb("#fbf6ef"), stroke: rgb("#c98a8a"), sw: 1.2pt)
  // 宿主细胞核（左侧深红新月）
  ell(r9x - 42, r9y - 6, 11, 26, fill: rgb("#7a2a36"), stroke: none, angle: 16deg)
  // 染色质点（深紫）
  circ(r9x - 28, r9y - 22, 7, fill: rgb("#6a3a78"))
  circ(r9x - 30, r9y - 24, 3, fill: rgb("#9a6ab0"))
  // 沿环下缘的裂殖子
  for k in range(6) {
    let a = (52 + k * 17) * 1deg
    circ(r9x + calc.cos(a) * 39, r9y + calc.sin(a) * 39, 4.5, fill: rgb("#c4b2de"), stroke: rgb("#5a4478"), sw: 0.6pt)
    circ(r9x + calc.cos(a) * 39, r9y + calc.sin(a) * 39, 1.8, fill: rgb("#6a4a9c"))
  }
  T(796, 322, [9], size: 26pt, bold: true)
  // 9 右侧游离的裂殖子小簇
  for p in ((952, 392, 5), (962, 404, 4), (972, 392, 4), (954, 412, 4), (946, 400, 3)) {
    circ(p.at(0), p.at(1), p.at(2), fill: rgb("#c4b2de"), stroke: rgb("#5a4478"), sw: 0.6pt)
    circ(p.at(0), p.at(1), p.at(2) * 0.4, fill: rgb("#6a4a9c"))
  }

  // ===================== 阶段 10：红细胞内配子体 =====================
  rbc(840, 706, 54, 27, ang: -12deg)
  rbc(826, 786, 54, 27, ang: 14deg)
  // 上细胞：月牙形配子体
  blob(((800, 696), (826, 684), (860, 692), (878, 712), (858, 724), (824, 718), (802, 708)), fill: rgb("#c4b2de"), stroke: 0.9pt + rgb("#5a4478"))
  for k in range(8) { circ(810 + k * 8, 706 + calc.sin(k * 1.1) * 4, 2.6, fill: rgb("#6a4a9c")) }
  ell(836, 704, 7, 4, fill: rgb("#6a4a9c"), stroke: none, angle: -10deg)
  // 下细胞：卵圆形配子体 + 大核
  ell(814, 786, 22, 14, fill: rgb("#c4b2de"), stroke: rgb("#5a4478"), sw: 0.9pt, angle: 16deg)
  ell(806, 786, 9, 8, fill: rgb("#6a4a9c"), stroke: none)
  for k in range(5) { circ(830 + k * 6, 778 + k * 2, 2.4, fill: rgb("#6a4a9c")) }
  T(932, 696, [10], size: 26pt, bold: true)

  // ===================== 黑色循环箭头 =====================
  // 5 → 6 已画；6 → 7
  open-arrow(((952, 148), (1000, 172), (1040, 208), (1064, 238)), size: 17, stroke: 1.6pt + black)
  // 7 → 8
  open-arrow(((1112, 350), (1108, 388), (1100, 424), (1090, 458)), size: 17, stroke: 1.6pt + black)
  // 7 → 9（向左）
  open-arrow(((1100, 418), (1058, 420), (1012, 418), (962, 408)), size: 17, stroke: 1.6pt + black)
  // 7 → 10（长斜线）
  open-arrow(((1118, 438), (1064, 492), (1012, 556), (966, 616), (932, 654)), size: 17, stroke: 1.6pt + black)
  // 9 → 10（向下）
  open-arrow(((842, 448), (832, 520), (836, 600), (848, 652)), size: 17, stroke: 1.6pt + black)
  // 8 → 10（左下弧）
  open-arrow(((1018, 676), (986, 700), (952, 726), (918, 744)), size: 17, stroke: 1.6pt + black)
  // 10 → 7（右侧大回环）
  open-arrow(((886, 800), (980, 816), (1078, 800), (1168, 742), (1228, 646), (1242, 526), (1224, 440)), size: 20, stroke: 1.8pt + black)

  // ===================== 红色箭头（蚊 → 企鹅 → 蚊） =====================
  let red = rgb("#e8686a")
  // 底部：企鹅 → 阶段 2（长红箭头，指向左）
  open-arrow(((724, 822), (600, 832), (480, 832), (408, 824)), size: 22, stroke: 4.8pt + red)
  // 2 → 3（红，弯向左上）
  open-arrow(((242, 778), (196, 756), (156, 726), (130, 692)), size: 15, stroke: 1.8pt + red)
  // 1 → 3（红，水平向左）
  open-arrow(((232, 620), (192, 618), (152, 616), (120, 616)), size: 15, stroke: 1.8pt + red)
  // 3 → 4（红，向上）
  open-arrow(((44, 566), (36, 510), (32, 448), (36, 412)), size: 15, stroke: 1.8pt + red)
  // 4 → 5（红，向右上）
  open-arrow(((128, 250), (146, 212), (172, 180), (198, 154)), size: 15, stroke: 1.8pt + red)
})
