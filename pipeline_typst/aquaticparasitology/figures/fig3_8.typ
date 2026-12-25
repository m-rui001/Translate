// =====================================================================
// 图 3.8  粘孢子虫孢子发生（sporogony）各阶段线描示意图 (a)-(d)
// 原图 1670 x 1169 px；坐标沿用原图像素（左上原点，y 向下）。
// (a) 伸长形原质团，两端形成孢子；(b) 卵圆形原质团充满成熟孢子；
// (c) 单个孢子剖面（极囊、极丝、孢原质）；(d) 分枝状原质团与孢子团。
// =====================================================================
#set page(width: 20cm, height: 14.0cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 1169
#let u = 20cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 10pt, fill: black, bold: false, anchor: "center") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: if bold { "bold" } else { "regular" }, body), anchor: anchor)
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
#let blob(pts, fill: none, stroke: 1.4pt + rgb("#555555"), n: 8) = draw.line(
  ..smooth(pts, n: n).map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
#let curve(pts, stroke: 1.2pt + rgb("#555555")) = draw.line(
  ..smooth(pts, closed: false, n: 8).map(p => P(p.at(0), p.at(1))), stroke: stroke)

// 粘孢子（椭圆/泪滴形，灰色，2 个白色极囊，尖端有尾）
#let mspore(cx, cy, len, wid, ang: 0deg, col: rgb("#cfcfcf")) = {
  let r = ang / 1deg * calc.pi / 180
  let tr(dx, dy) = (cx + dx * calc.cos(r) - dy * calc.sin(r), cy + dx * calc.sin(r) + dy * calc.cos(r))
  // 外形：前端圆、后端渐尖
  let pts = (
    (0, -len * 0.5), (wid * 0.42, -len * 0.38), (wid * 0.5, -len * 0.12),
    (wid * 0.42, len * 0.2), (wid * 0.22, len * 0.44), (0, len * 0.52),
    (-wid * 0.22, len * 0.44), (-wid * 0.42, len * 0.2), (-wid * 0.5, -len * 0.12),
    (-wid * 0.42, -len * 0.38),
  )
  blob(pts.map(p => tr(p.at(0), p.at(1))), fill: col, stroke: 1.1pt + rgb("#666666"))
  // 两个极囊（前端并列）
  for side in (-1, 1) {
    let c = tr(side * wid * 0.2, -len * 0.24)
    ell(c.at(0), c.at(1), wid * 0.14, len * 0.14, fill: rgb("#fafafa"), stroke: rgb("#777777"), sw: 0.8pt, angle: ang)
    // 极丝横纹
    for k in range(3) {
      let l = tr(side * wid * 0.2, -len * (0.32 - k * 0.07))
      draw.line(P(l.at(0) - wid * 0.1, l.at(1)), P(l.at(0) + wid * 0.1, l.at(1)), stroke: 0.6pt + rgb("#999999"))
    }
  }
  // 中段纹理线
  let m1 = tr(0, len * 0.06)
  let m2 = tr(0, len * 0.3)
  draw.line(P(m1.at(0), m1.at(1)), P(m2.at(0), m2.at(1)), stroke: 0.7pt + rgb("#999999"))
}

#context canvas({
  draw.rect((0pt, 0pt), (20cm, -14cm), fill: white, stroke: none)

  // ===================== (a) 伸长形原质团 =====================
  T(228, 112, [(a)], size: 15pt)
  let pl = (
    (28, 470), (62, 398), (140, 352), (250, 330), (382, 300), (512, 256), (644, 180), (764, 100), (844, 52),
    (862, 86), (808, 150), (724, 226), (620, 300), (498, 366), (378, 416), (258, 458), (150, 484), (68, 496),
  )
  blob(pl, fill: rgb("#f6f6f6"), stroke: 1.6pt + rgb("#666666"))
  // 体表纤毛（沿上下缘排列的短线）
  let outline = smooth(pl, n: 8)
  for ii in range(int(outline.len() / 2)) {
    let i = ii * 2
    let p = outline.at(i)
    let q = outline.at(calc.rem(i + 2, outline.len()))
    let dx = q.at(0) - p.at(0)
    let dy = q.at(1) - p.at(1)
    let l = calc.sqrt(dx * dx + dy * dy)
    if l > 0.01 {
      let nx = dy / l
      let ny = -dx / l
      // 沿轮廓外侧画约 16px 的纤毛
      if p.at(1) < 500 {
        draw.line(P(p.at(0), p.at(1)), P(p.at(0) + nx * 20, p.at(1) + ny * 20), stroke: 1.3pt + rgb("#777777"))
      }
    }
  }
  // 内部虚线纵轴（两端略可见）
  draw.line(P(120, 470), P(240, 400), stroke: (paint: rgb("#888888"), thickness: 1pt, dash: (3pt, 3pt)))
  draw.line(P(690, 200), P(800, 120), stroke: (paint: rgb("#888888"), thickness: 1pt, dash: (3pt, 3pt)))
  // 左下端一对发育中的孢子（水平朝左）
  mspore(236, 442, 96, 36, ang: 0deg)
  mspore(270, 482, 96, 36, ang: 0deg)
  // 右上端一对
  mspore(772, 82, 96, 36, ang: 0deg)
  mspore(806, 120, 96, 36, ang: 0deg)
  // 中央许多小囊泡（细线小圆圈成带）
  for i in range(70) {
    let t = i / 69
    let bx = 380 + t * 400
    let by = 380 - t * 280 + calc.sin(i * 1.7) * 30
    circ(bx, by, 6 + calc.rem(i * 7, 5), fill: rgb("#fafafa"), stroke: rgb("#b0b0b0"), sw: 0.7pt)
  }

  // ===================== (b) 卵圆形孢子囊（充满孢子） =====================
  T(990, 94, [(b)], size: 15pt)
  let bx = 1322
  let by = 292
  ell(bx, by, 290, 256, fill: rgb("#fbfbfb"), stroke: rgb("#1e1e1e"), sw: 2.4pt)
  ell(bx, by, 274, 240, fill: white, stroke: rgb("#777777"), sw: 1.2pt)
  // ~72 枚孢子，按确定性伪随机排布在椭圆内
  let placed = ()
  for row in range(10) {
    for col in range(10) {
      let x = bx - 216 + col * 48 + calc.rem(row * 17 + col * 11, 19) - 9
      let y = by - 180 + row * 40 + calc.rem(row * 7 + col * 23, 15) - 7
      let dx = (x - bx) / 252
      let dy = (y - by) / 218
      if dx * dx + dy * dy < 0.94 {
        placed.push((x, y, (row * 29 + col * 53 + 15) * 1deg))
      }
    }
  }
  for p in placed {
    mspore(p.at(0), p.at(1), 84 + calc.rem(p.at(0), 3) * 7, 33, ang: p.at(2), col: rgb("#cccccc"))
  }
  // 再次覆盖椭圆外溢的孢子：用白色遮罩环（近似裁剪）
  // （在原图上孢子均位于囊内，此处外圈孢子用细白边收边）
  draw.circle(P(bx, by), radius: (276 * u, 242 * u), fill: none, stroke: 2pt + rgb("#fbfbfb"))
  draw.circle(P(bx, by), radius: (290 * u, 256 * u), fill: none, stroke: 2.4pt + rgb("#1e1e1e"))

  // ===================== (c) 单个孢子剖面 =====================
  T(228, 736, [(c)], size: 15pt)
  let cs = (
    (58, 1062), (92, 990), (160, 900), (230, 800), (300, 710), (360, 650), (430, 606), (490, 592), (520, 604),
    (544, 650), (552, 720), (540, 800), (512, 862), (470, 916), (410, 958), (340, 982), (250, 1002), (150, 1032),
  )
  blob(cs, fill: rgb("#fcfcfc"), stroke: 2.2pt + rgb("#1e1e1e"))
  // 左、右两个壳瓣内面轮廓（沿体的弯月形内线）
  curve(((300, 632), (268, 730), (250, 840), (252, 930), (270, 982)), stroke: 1.8pt + rgb("#1e1e1e"))
  curve(((512, 612), (512, 700), (486, 806), (430, 910), (352, 966)), stroke: 1.8pt + rgb("#1e1e1e"))
  // 左侧极囊（长囊，顶部有横纹并与壳瓣相接）
  blob(((288, 688), (318, 654), (348, 668), (336, 760), (318, 862), (298, 928), (284, 918), (280, 832), (282, 748)), fill: rgb("#f2f2f2"), stroke: 1.5pt + rgb("#555555"))
  for k in range(6) {
    let yy = 670 + k * 14
    curve(((304, yy + 8), (322, yy), (346, yy + 4)), stroke: 1.4pt + rgb("#333333"))
  }
  draw.line(P(286, 696), P(348, 720), stroke: 1.6pt + rgb("#333333"))
  // 右侧极囊（长条，底端盘旋的极丝）
  blob(((462, 636), (490, 612), (516, 634), (516, 716), (504, 802), (478, 876), (450, 924), (430, 934), (420, 912), (440, 846), (456, 764), (460, 692)), fill: rgb("#f2f2f2"), stroke: 1.5pt + rgb("#555555"))
  for k in range(6) {
    let cx = 432 + (if calc.rem(k, 2) == 0 { 4 } else { 22 })
    let cy = 884 - k * 12
    draw.arc(P(cx, cy), radius: (14 * u, 10 * u), start: 180deg, stop: 370deg, stroke: 1.5pt + rgb("#333333"))
  }
  draw.line(P(466, 652), P(516, 678), stroke: 1.6pt + rgb("#333333"))
  // 中央孢原质与细胞核小点
  for p in ((374, 720, 12, 8, -20), (412, 706, 12, 9, 10), (386, 748, 10, 8, 20), (424, 760, 10, 7, -10),
    (398, 800, 9, 7, 0), (438, 792, 10, 8, 15), (372, 790, 8, 6, -10), (410, 836, 9, 7, 10),
    (386, 868, 8, 6, 0), (422, 876, 8, 6, 20), (402, 700, 8, 6, 0), (444, 736, 8, 6, 10)) {
    ell(p.at(0), p.at(1), p.at(2), p.at(3), fill: rgb("#d9d9d9"), stroke: rgb("#777777"), sw: 0.7pt, angle: p.at(4) * 1deg)
  }

  // ===================== (d) 分枝状原质团与孢子团 =====================
  T(990, 700, [(d)], size: 15pt)
  // 右侧一列竖立的指状突起（浅灰实心）
  let right-rods = (
    (1272, 712, 22, 120, 4deg), (1322, 690, 24, 140, 6deg), (1378, 676, 24, 150, 5deg),
    (1436, 670, 24, 152, 4deg), (1492, 690, 22, 136, 3deg), (1546, 726, 22, 112, 0deg),
    (1600, 758, 22, 96, -4deg), (1644, 790, 20, 80, -8deg),
  )
  for r in right-rods {
    ell(r.at(0), r.at(1), r.at(2), r.at(3), fill: rgb("#d6d6d6"), stroke: none, angle: r.at(4))
  }
  // 右侧茎部（连接各指状突起的基部）
  blob(((1250, 856), (1300, 830), (1380, 836), (1480, 846), (1580, 866), (1668, 900), (1660, 940), (1550, 930), (1440, 910), (1340, 896), (1270, 892)), fill: rgb("#e0e0e0"), stroke: none)
  // 左侧斜向指状突起（朝左上）
  let left-rods = (
    (966, 862, 24, 112, -50deg), (1000, 952, 26, 120, -52deg), (1046, 846, 26, 114, -44deg),
    (1080, 962, 26, 122, -44deg), (1124, 862, 26, 108, -36deg), (1152, 962, 26, 116, -34deg),
    (1174, 1028, 28, 110, -26deg),
  )
  for r in left-rods {
    ell(r.at(0), r.at(1), r.at(2), r.at(3), fill: rgb("#d6d6d6"), stroke: none, angle: r.at(4))
  }
  // 左下方粗大斜茎
  ell(1032, 1010, 32, 138, fill: rgb("#d6d6d6"), stroke: none, angle: 48deg)
  ell(962, 1086, 30, 82, fill: rgb("#dedede"), stroke: none, angle: 48deg)

  // 顶部球形孢子团（圆囊内含 24 枚小孢子）
  let sx = 1205
  let sy = 672
  blob(((sx - 128, sy + 8), (sx - 112, sy - 60), (sx - 60, sy - 114), (sx + 10, sy - 132), (sx + 80, sy - 112), (sx + 126, sy - 60), (sx + 132, sy + 8), (sx + 104, sy + 70), (sx + 54, sy + 112), (sx - 8, sy + 126), (sx - 64, sy + 108), (sx - 112, sy + 62)),
    fill: rgb("#f4f4f4"), stroke: 2pt + rgb("#555555"))
  // 孢子团下缘的囊膜皱褶
  curve(((sx - 96, sy + 100), (sx - 60, sy + 128), (sx - 24, sy + 140)), stroke: 2pt + rgb("#555555"))
  curve(((sx + 100, sy + 94), (sx + 86, sy + 116), (sx + 70, sy + 134)), stroke: 2pt + rgb("#555555"))
  // 内部小孢子：成行密排，略不同角度
  for row in range(6) {
    for col in range(6) {
      let x = sx - 88 + col * 35 + calc.rem(row, 2) * 16
      let y = sy - 100 + row * 34
      let dx = (x - sx) / 110
      let dy = (y - sy) / 108
      if dx * dx + dy * dy < 1.0 {
        mspore(x, y, 62, 26, ang: (row * 13 + col * 9 - 20) * 1deg, col: rgb("#c9c9c9"))
      }
    }
  }
})
