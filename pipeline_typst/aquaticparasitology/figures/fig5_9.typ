// =====================================================================
// 图 5.9  绦虫（Cestoda）生活史环形示意图
// 原图 1250 x 851 px；坐标沿用原图像素（左上原点，y 向下）。
// 外环（浅蓝）自由生活阶段；中环宿主；内圆（米色）体内阶段。
// 阶段：Eggs 卵 → Coracidium 钩球蚴 → Oncosphaera 六钩蚴 →
// Procercoid 原尾蚴 → Plerocercoid 裂头蚴 → Adult 成虫。
// =====================================================================
#set page(width: 20cm, height: 13.616cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 851
#let u = 20cm / W
#let px = u
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 10pt, anchor: "center", bold: false) = draw.content(
  P(x, y), text(size: size, weight: if bold { "bold" } else { "regular" }, body), anchor: anchor)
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
#let blob(pts, fill: none, stroke: 1.6pt + rgb("#1e1e1e"), n: 8) = draw.line(
  ..smooth(pts, n: n).map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
#let curve(pts, stroke: 1.6pt + rgb("#1e1e1e")) = draw.line(
  ..smooth(pts, closed: false, n: 8).map(p => P(p.at(0), p.at(1))), stroke: stroke)
#let hc = rgb("#a8784e")
// 环形箭头
#let ringarrow(x1, y1, x2, y2, cx: 470, cy: 428, r: 420, col: rgb("#3e3e48"), sw: 8pt) = {
  let a1 = calc.atan2(y1 - cy, x1 - cx) / 1rad
  let a2 = calc.atan2(y2 - cy, x2 - cx) / 1rad
  let pts = ()
  let n = 14
  for k in range(n + 1) {
    let a = (a1 + (a2 - a1) * k / n) * 1deg
    pts.push((cx + calc.cos(a) * r, cy + calc.sin(a) * r))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: sw + col)
  let a = pts.at(n)
  let b = pts.at(n - 1)
  let ang = calc.atan2(a.at(1) - b.at(1), a.at(0) - b.at(0)) / 1rad
  let hl = 32
  draw.line(
    P(a.at(0), a.at(1)),
    P(a.at(0) - calc.cos(ang * 1deg) * hl - calc.sin(ang * 1deg) * hl * 0.55, a.at(1) - calc.sin(ang * 1deg) * hl + calc.cos(ang * 1deg) * hl * 0.55),
    P(a.at(0) - calc.cos(ang * 1deg) * hl + calc.sin(ang * 1deg) * hl * 0.55, a.at(1) - calc.sin(ang * 1deg) * hl - calc.cos(ang * 1deg) * hl * 0.55),
    close: true, fill: rgb("#141414"), stroke: none)
}
// 小鱼（朝左/右由翻转控制）
#let fishshape(cx, cy, sc: 1.0, flip: false, col: hc) = {
  let sx = if flip { -1 } else { 1 }
  let tr(dx, dy) = (cx + dx * sc * sx, cy + dy * sc)
  blob((tr(-52, 0), tr(-30, -16), tr(4, -18), tr(34, -8), tr(50, 4), tr(32, 16), tr(0, 18), tr(-30, 12)), fill: col, stroke: none)
  blob((tr(-50, 0), tr(-76, -14), tr(-70, 0), tr(-76, 14)), fill: col, stroke: none)
  blob((tr(-4, -16), tr(8, -30), tr(20, -16)), fill: col, stroke: none)
  circ(tr(30, -4).at(0), tr(30, -4).at(1), 3 * sc, fill: rgb("#2e1e12"))
}
// 桡足类
#let copepod(cx, cy, ang, sc: 1.0) = {
  let r = ang / 1deg * calc.pi / 180
  let tr(dx, dy) = (cx + (dx * calc.cos(r) - dy * calc.sin(r)) * sc, cy + (dx * calc.sin(r) + dy * calc.cos(r)) * sc)
  blob((tr(-40, 0), tr(-22, -14), tr(6, -16), tr(34, -10), tr(46, 0), tr(34, 10), tr(6, 16), tr(-22, 14)), fill: hc, stroke: none)
  blob((tr(-40, 0), tr(-60, -8), tr(-56, 0), tr(-60, 8)), fill: hc, stroke: none)
  curve((tr(44, -2), tr(66, -16), tr(82, -26)), stroke: 2.4pt + hc)
  curve((tr(44, 2), tr(68, 14), tr(86, 22)), stroke: 2.4pt + hc)
  curve((tr(-30, -12), tr(-52, -30), tr(-74, -34)), stroke: 1.8pt + hc)
  curve((tr(-26, 12), tr(-44, 30), tr(-66, 38)), stroke: 1.8pt + hc)
  circ(tr(34, -3).at(0), tr(34, -3).at(1), 3 * sc, fill: rgb("#2e1e12"))
}

#context canvas({
  draw.rect((0pt, 0pt), (20cm, -13.616cm), fill: white, stroke: none)
  let cx = 470
  let cy = 428
  // ===================== 1. 环形底图 =====================
  circ(cx, cy, 408, fill: rgb("#b8dcd8"), stroke: rgb("#3e3e3e"), sw: 2pt)
  circ(cx, cy, 372, fill: rgb("#ececec"), stroke: rgb("#3e3e3e"), sw: 2pt)
  circ(cx, cy, 292, fill: rgb("#f6ecd4"), stroke: rgb("#3e3e3e"), sw: 2pt)
  for a in (126deg, -86deg, 14deg) {
    draw.line(P(cx, cy), P(cx + calc.cos(a) * 290, cy + calc.sin(a) * 290), stroke: 5pt + rgb("#fbfbf8"))
    draw.line(P(cx + calc.cos(a) * 294, cy + calc.sin(a) * 294), P(cx + calc.cos(a) * 370, cy + calc.sin(a) * 370), stroke: 4pt + rgb("#fbfbf8"))
  }

  // ===================== 2. 宿主剪影 =====================
  // 终宿主：鸟、人、海豹、小鱼、龟
  // 鸟
  blob(((196, 52), (230, 24), (272, 18), (296, 26), (268, 44), (238, 46), (214, 62), (200, 66)), fill: hc, stroke: none)
  blob(((228, 40), (206, 12), (188, 4), (202, 26), (220, 46)), fill: hc, stroke: none)
  blob(((252, 44), (262, 64), (270, 84), (254, 68), (244, 52)), fill: hc, stroke: none)
  // 人
  circ(292, 52, 13, fill: hc)
  blob(((280, 70), (296, 66), (308, 82), (302, 112), (290, 138), (278, 138), (284, 108), (278, 84)), fill: hc, stroke: none)
  blob(((276, 80), (266, 108), (256, 140), (268, 144), (284, 112)), fill: hc, stroke: none)
  blob(((306, 82), (322, 106), (334, 130), (322, 136), (304, 112)), fill: hc, stroke: none)
  // 海豹
  blob(((390, 118), (416, 76), (470, 58), (516, 70), (552, 94), (564, 124), (540, 152), (494, 160), (450, 148), (412, 144)), fill: hc, stroke: none)
  blob(((526, 124), (550, 138), (558, 160), (532, 156)), fill: hc, stroke: none)
  blob(((418, 126), (394, 140), (400, 158), (428, 146)), fill: hc, stroke: none)
  // 小鱼（海豹下方）
  fishshape(520, 124, sc: 0.72, flip: false)
  // 龟
  blob(((640, 164), (672, 140), (716, 136), (750, 152), (762, 178), (750, 202), (712, 210), (668, 198)), fill: hc, stroke: none)
  blob(((632, 176), (652, 172), (656, 188), (636, 190)), fill: hc, stroke: none)
  blob(((650, 200), (680, 216), (698, 228), (666, 216)), fill: hc, stroke: none)
  blob(((736, 198), (764, 214), (776, 226), (746, 214)), fill: hc, stroke: none)

  // 第二中间宿主：5 条鱼（左侧）+ 底部 1 条
  fishshape(100, 190, sc: 0.95, flip: false)
  fishshape(88, 318, sc: 1.05, flip: false)
  fishshape(120, 444, sc: 0.95, flip: false)
  fishshape(164, 596, sc: 1.1, flip: false)
  fishshape(310, 724, sc: 0.95, flip: true, col: rgb("#c08040"))
  // 第一中间宿主：桡足类 ×2、双壳类
  copepod(750, 310, -80deg, sc: 1.1)
  copepod(630, 742, -120deg, sc: 1.05)
  blob(((706, 548), (726, 522), (766, 512), (808, 524), (826, 560), (812, 594), (774, 604), (734, 588), (712, 568)), fill: hc, stroke: none)
  for k in range(6) {
    curve(((716 + k * 5, 550 + k * 8), (752 + k * 3, 536 + k * 9), (804 - k * 3, 550 + k * 8)), stroke: 1.6pt + rgb("#6e4e2e"))
  }

  // ===================== 3. 外环自由生活阶段 =====================
  // 卵（顶右 6 枚小圆）
  for p in ((590, 88), (618, 74), (648, 70), (676, 76), (654, 102), (624, 100)) {
    circ(p.at(0), p.at(1), 14, fill: rgb("#f0b0b0"), stroke: rgb("#8a3a3a"), sw: 1.6pt)
    circ(p.at(0), p.at(1), 6, fill: rgb("#d87a7a"))
  }
  T(650, 26, [卵], size: 15pt, bold: true)
  // Coracidium（右侧，纤毛球）
  circ(804, 186, 32, fill: rgb("#f2c4c4"), stroke: rgb("#8a3a3a"), sw: 1.6pt)
  for k in range(24) {
    let a = (k * 15) * 1deg
    draw.line(P(804 + calc.cos(a) * 34, 186 + calc.sin(a) * 34), P(804 + calc.cos(a) * 44, 186 + calc.sin(a) * 44), stroke: 1.6pt + rgb("#8a3a3a"))
  }
  circ(804, 186, 20, fill: rgb("#f8dcdc"), stroke: rgb("#8a3a3a"), sw: 1.2pt)
  circ(804, 186, 10, fill: rgb("#e89a9a"), stroke: rgb("#8a3a3a"), sw: 1.2pt)
  T(868, 170, [钩球蚴], size: 13pt, bold: true, anchor: "west")

  // ===================== 4. 内圆：体内阶段 =====================
  // Adult（顶扇区）：链状分节带虫，先粗后细并卷曲
  let segs = ()
  for k in range(26) {
    let t = k / 26
    let t2 = t * 2 * calc.pi
    let xx = 380 + t * 150 - 24 * calc.sin(t2 * 1.2)
    let yy = 282 - 116 * calc.sin(t * calc.pi) * 0.72 + 20 * calc.sin(t2 * 2)
    let smaller = 1 - t * 0.55
    segs.push((xx, yy, 15 * smaller, 11 * smaller, t * 380deg + 60deg, k))
  }
  for sgm in segs {
    draw.line(P(sgm.at(0) - calc.cos(sgm.at(4)) * sgm.at(2), sgm.at(1) - calc.sin(sgm.at(4)) * sgm.at(2)),
      P(sgm.at(0) + calc.cos(sgm.at(4)) * sgm.at(2), sgm.at(1) + calc.sin(sgm.at(4)) * sgm.at(2)),
      stroke: (16 * sgm.at(3) / 11) * 1pt + rgb("#eea8a8"))
    draw.line(P(sgm.at(0) - calc.cos(sgm.at(4)) * sgm.at(2), sgm.at(1) - calc.sin(sgm.at(4)) * sgm.at(2)),
      P(sgm.at(0) + calc.cos(sgm.at(4)) * sgm.at(2), sgm.at(1) + calc.sin(sgm.at(4)) * sgm.at(2)),
      stroke: 1.6pt + rgb("#8a3a3a"))
    circ(sgm.at(0) + calc.cos((sgm.at(4) / 1deg) * calc.pi / 180 + 1.57) * sgm.at(3) * 0.36, sgm.at(1) + calc.sin((sgm.at(4) / 1deg) * calc.pi / 180 + 1.57) * sgm.at(3) * 0.36, 2.6, fill: rgb("#c85a5a"))
  }
  T(412, 314, [成虫], size: 15pt, bold: true)
  // Oncosphaera（右扇区）：圆形六钩蚴
  circ(722, 388, 48, fill: rgb("#f0b8b8"), stroke: rgb("#8a3a3a"), sw: 2pt)
  circ(722, 388, 38, fill: rgb("#f8d8d8"), stroke: rgb("#8a3a3a"), sw: 1.2pt)
  for k in range(6) {
    let a = (k * 60 + 20) * calc.pi / 180
    draw.line(P(722 + calc.cos(a) * 6, 388 + calc.sin(a) * 6), P(722 + calc.cos(a + 0.4) * 24, 388 + calc.sin(a + 0.4) * 24), stroke: 2.4pt + rgb("#8a3a3a"))
    circ(722 + calc.cos(a + 0.4) * 26, 388 + calc.sin(a + 0.4) * 26, 3, fill: rgb("#8a3a3a"))
  }
  circ(722, 388, 10, fill: rgb("#e08a8a"))
  T(650, 340, [六钩蚴], size: 15pt, bold: true)
  // Procercoid（下扇区）：长条形原尾蚴
  blob(((568, 470), (584, 500), (590, 540), (592, 600), (600, 650), (590, 690), (566, 702), (552, 682), (560, 640), (556, 590), (552, 540), (556, 496)), fill: rgb("#f0b0b0"), stroke: 1.6pt + rgb("#8a3a3a"))
  circ(580, 692, 14, fill: rgb("#e08a8a"), stroke: rgb("#8a3a3a"), sw: 1.4pt)
  for k in range(26) {
    circ(564 + calc.rem(k * 13, 24), 496 + k * 7, 2.8, fill: rgb("#c85a5a"))
  }
  T(500, 512, [原尾蚴], size: 15pt, bold: true)
  // Plerocercoid（左扇区）：分节带状，前端暗红 scolex
  blob(((328, 390), (354, 410), (378, 442), (372, 490), (350, 540), (322, 590), (296, 608), (280, 592), (292, 556), (312, 508), (322, 462), (318, 420)), fill: rgb("#f0b0b0"), stroke: 1.6pt + rgb("#8a3a3a"))
  for k in range(11) {
    let yy = 414 + k * 17
    let xx = 348 - (yy - 414) * 0.34
    draw.line(P(xx - 10, yy + 6), P(xx + 12, yy - 4), stroke: 1.2pt + rgb("#8a3a3a"))
  }
  blob(((314, 384), (332, 374), (346, 390), (340, 410), (320, 414), (308, 400)), fill: rgb("#a83a3a"), stroke: 1.6pt + rgb("#5e1e1e"))
  for k in range(7) {
    circ(322 + calc.rem(k * 7, 16), 400 + calc.rem(k * 5, 22), 2.8, fill: rgb("#f0b0b0"))
  }
  T(338, 420, [裂头蚴], size: 13pt, bold: true)

  // 内圆箭头：Oncosphaera → Procercoid
  curve(((720, 450), (700, 496), (656, 520), (628, 516)), stroke: 14pt + rgb("#3e3e48"))
  draw.line(P(608, 510), P(640, 492), P(634, 534), close: true, fill: rgb("#141414"), stroke: none)

  // ===================== 5. 弧上文字 =====================
  draw.content(P(452, 164), rotate(-6deg, reflow: true, text(size: 18pt, weight: "bold", fill: rgb("#1e1e1e"), [终宿主])), anchor: "center")
  draw.content(P(700, 552), rotate(-58deg, reflow: true, text(size: 18pt, weight: "bold", fill: rgb("#1e1e1e"), [第一中间宿主])), anchor: "center")
  draw.content(P(215, 500), rotate(-74deg, reflow: true, text(size: 16pt, weight: "bold", fill: rgb("#1e1e1e"), [第二中间宿主])), anchor: "center")

  // ===================== 6. 环形箭头 =====================
  ringarrow(700, 96, 756, 136, r: 420)     // 卵 → 钩球蚴
  ringarrow(812, 240, 792, 280, r: 410)    // 钩球蚴 → 桡足类
  ringarrow(650, 792, 560, 796, r: 420)    // 底部 → 第一中间宿主/第二
  ringarrow(300, 760, 200, 706, r: 416)    // → 底部鱼
  ringarrow(178, 648, 130, 614, r: 406)    // → 鱼
  ringarrow(76, 500, 60, 420, r: 412)      // 鱼 → 鱼
  ringarrow(60, 300, 78, 232, r: 414)      // 鱼 → 鱼
  ringarrow(90, 150, 150, 112, r: 416)     // 鱼 → 鸟/人
  ringarrow(364, 60, 448, 46, r: 422)      // 鸟 → 海豹

  // ===================== 7. 图例 =====================
  draw.rect(P(866, 696), P(966, 752), radius: 6pt, fill: rgb("#f6ecd4"), stroke: none)
  T(984, 724, [体内阶段], size: 13pt, bold: true, anchor: "west")
  draw.rect(P(866, 790), P(966, 846), radius: 6pt, fill: rgb("#b8dcd8"), stroke: none)
  T(984, 818, [体外自由生活阶段], size: 13pt, bold: true, anchor: "west")
})
