// =====================================================================
// 图 24.1 —— 脑到脑循环：完整检测过程描述（brain-to-brain loop）
// 原图：fig24.1.png（933×1062 px）
// 顶部为患者大脑（Action）↔ 医生大脑（Ordering）↔ 检验人员大脑
// （Reporting）；中部为解读（Interpretation）；下方顺时针环路：
// Ordering → Collection → Identification → Transportation →
// Preparation → Analysis → Reporting。各环节配灰色线稿图标。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let PW = 933
#let PH = 1062
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 8.8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-line = rgb("#6e6e6e")
#let c-ink = rgb("#111111")
#let s-icon = (paint: c-line, thickness: 1.1pt)

// 直线箭头（从 a 到 b，末端带实心箭头）
#let arrow(a, b, thick: 2pt, col: c-ink, head: 14) = {
  let ax = a.at(0); let ay = a.at(1)
  let bx = b.at(0); let by = b.at(1)
  let dx = bx - ax; let dy = by - ay
  let d = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / d; let uy = dy / d
  draw.line(P(ax, ay), P(bx, by), stroke: (paint: col, thickness: thick))
  let nx = -uy; let ny = ux
  let px = bx - ux * head
  let py = by - uy * head
  draw.line(P(bx, by), P(px + nx * head * 0.5, py + ny * head * 0.5), P(px - nx * head * 0.5, py - ny * head * 0.5),
    fill: col, stroke: none, close: true)
}
// 曲线箭头（二次贝塞尔 + 末端箭头）
#let carrow(a, c, b, thick: 2.2pt, col: c-ink, head: 15) = {
  draw.bezier(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), P(c.at(0), c.at(1)),
    stroke: (paint: col, thickness: thick))
  let bx = b.at(0); let by = b.at(1)
  let dx = bx - c.at(0); let dy = by - c.at(1)
  let d = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / d; let uy = dy / d
  let nx = -uy; let ny = ux
  let px = bx - ux * head
  let py = by - uy * head
  draw.line(P(bx, by), P(px + nx * head * 0.5, py + ny * head * 0.5), P(px - nx * head * 0.5, py - ny * head * 0.5),
    fill: col, stroke: none, close: true)
}

// 线稿人头（右侧面轮廓）+ 大脑
#let brain-head(cx, cy, s: 1) = {
  let q(x, y) = (cx + x * s, cy + y * s)
  let pts = (q(-52, 10), q(-55, -28), q(-38, -62), q(0, -72), q(40, -58), q(58, -28),
    q(54, 4), q(40, 18), q(56, 26), q(44, 40), q(30, 44), q(30, 76), q(4, 76), q(4, 44), q(-24, 40))
  let path = ()
  for p in pts { path.push(P(p.at(0), p.at(1))) }
  draw.line(..path, close: true, fill: white, stroke: s-icon)
  // 大脑
  draw.circle(P(cx - 4 * s, cy - 24 * s), radius: (34 * s * u, 26 * s * u), fill: white, stroke: s-icon)
  for (dx, dy, rx, ry) in ((-22, -34, 12, 8), (-4, -42, 13, 8), (14, -32, 12, 9), (-24, -16, 10, 8),
      (-6, -22, 12, 9), (14, -14, 12, 8), (-10, -4, 11, 6), (10, -2, 10, 6)) {
    draw.circle(P(cx + dx * s, cy + dy * s), radius: (rx * s * u, ry * s * u), fill: none, stroke: (paint: c-line, thickness: 0.9pt))
  }
  draw.circle(P(cx + 38 * s, cy - 12 * s), radius: 3 * s * u, fill: c-line, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 三颗大脑 ----------
  brain-head(476, 70, s: 0.92)
  draw.content(P(476, 148), text(size: 9pt)[Patient's], anchor: "center")
  draw.content(P(476, 172), text(size: 9pt)[brain], anchor: "center")
  draw.content(P(476, 18), text(size: 9.6pt)[Action], anchor: "center")

  brain-head(345, 114, s: 0.82)
  draw.content(P(160, 170), text(size: 9pt)[Physician's], anchor: "center")
  draw.content(P(160, 194), text(size: 9pt)[brain], anchor: "center")

  brain-head(680, 114, s: 0.82)
  draw.content(P(858, 178), text(size: 9pt)[Laboratorian's], anchor: "center")
  draw.content(P(858, 202), text(size: 9pt)[brain], anchor: "center")

  // ---------- 患者大脑 ↔ 医生大脑（两条反向斜箭头） ----------
  arrow((358, 98), (426, 60), thick: 1.8pt, head: 12)
  arrow((438, 86), (370, 124), thick: 1.8pt, head: 12)

  // ---------- 医生大脑 ↔ 解读 ----------
  arrow((404, 140), (444, 140), thick: 1.8pt, head: 11)
  arrow((444, 156), (404, 156), thick: 1.8pt, head: 11)

  // ---------- 解读：医生半身线稿 ----------
  draw.circle(P(484, 152), radius: 12 * u, fill: white, stroke: s-icon)
  draw.line(P(466, 166), P(498, 166), P(504, 212), P(462, 212), close: true, fill: white, stroke: s-icon)
  draw.line(P(484, 168), P(484, 196), stroke: (paint: c-line, thickness: 1pt))
  draw.line(P(478, 168), P(470, 182), P(478, 190), stroke: (paint: c-line, thickness: 0.9pt))
  draw.content(P(482, 232), text(size: 9pt)[Interpretation], anchor: "center")

  // ---------- 环路箭头 ----------
  carrow((332, 300), (295, 325), (248, 344), thick: 2pt)
  carrow((184, 420), (160, 450), (148, 476), thick: 2pt)
  carrow((156, 535), (172, 580), (200, 620), thick: 2pt)
  carrow((252, 672), (300, 712), (342, 742), thick: 2pt)
  carrow((556, 738), (620, 712), (675, 678), thick: 2pt)
  carrow((760, 642), (800, 610), (836, 578), thick: 2pt)
  carrow((858, 470), (835, 420), (800, 380), thick: 2pt)
  carrow((735, 310), (720, 280), (712, 258), thick: 2pt)

  // ---------- 各环节文字标签 ----------
  draw.content(P(305, 362), text(size: 9pt)[Ordering], anchor: "center")
  draw.content(P(775, 362), text(size: 9pt)[Reporting], anchor: "center")
  draw.content(P(125, 492), text(size: 9pt)[Collection], anchor: "center")
  draw.content(P(850, 495), text(size: 9pt)[Analysis], anchor: "center")
  draw.content(P(245, 635), text(size: 9pt)[Identification], anchor: "center")
  draw.content(P(765, 635), text(size: 9pt)[Preparation], anchor: "center")
  draw.content(P(525, 760), text(size: 9pt)[Transportation], anchor: "center")

  // ---------- 图标：Ordering（采血袋） ----------
  draw.rect(P(128, 316), P(178, 388), radius: 6 * u, fill: white, stroke: s-icon)
  draw.line(P(143, 316), P(143, 300), P(163, 300), P(163, 316), stroke: s-icon)
  draw.line(P(132, 340), P(174, 340), stroke: (paint: c-line, thickness: 0.9pt))
  draw.rect(P(168, 385), P(186, 410), radius: 5 * u, fill: white, stroke: s-icon)

  // ---------- 图标：Collection（试管） ----------
  draw.rect(P(14, 440), P(32, 540), radius: 4 * u, fill: white, stroke: s-icon)
  draw.rect(P(12, 432), P(34, 444), radius: 3 * u, fill: white, stroke: s-icon)
  draw.line(P(14, 468), P(32, 468), stroke: s-icon)

  // ---------- 图标：Identification（身份卡） ----------
  draw.rect(P(108, 606), P(166, 672), radius: 7 * u, fill: white, stroke: s-icon)
  for dx in (0, 26) {
    draw.circle(P(130 + dx, 630), radius: 6 * u, fill: white, stroke: s-icon)
    draw.line(P(121 + dx, 648), P(139 + dx, 648), P(137 + dx, 662), P(123 + dx, 662), close: true,
      fill: white, stroke: s-icon)
  }
  draw.rect(P(142, 612), P(154, 624), fill: white, stroke: s-icon)

  // ---------- 图标：Transportation（救护车） ----------
  draw.line(P(376, 758), P(376, 718), P(440, 718), P(452, 740), P(482, 740), P(482, 758),
    stroke: s-icon)
  draw.line(P(452, 740), P(452, 758), stroke: s-icon)
  draw.rect(P(458, 742), P(476, 754), fill: white, stroke: s-icon)
  draw.circle(P(396, 764), radius: 9 * u, fill: white, stroke: s-icon)
  draw.circle(P(462, 764), radius: 9 * u, fill: white, stroke: s-icon)
  draw.line(P(396, 726), P(410, 726), stroke: (paint: c-line, thickness: 2pt))
  draw.line(P(403, 719), P(403, 733), stroke: (paint: c-line, thickness: 2pt))

  // ---------- 图标：Preparation（锥形瓶与量筒） ----------
  draw.line(P(610, 650), P(628, 650), P(640, 690), P(600, 690), close: true, fill: white, stroke: s-icon)
  draw.line(P(619, 650), P(619, 632), stroke: s-icon)
  draw.rect(P(650, 620), P(664, 690), fill: white, stroke: s-icon)
  draw.rect(P(670, 640), P(686, 690), fill: white, stroke: s-icon)
  draw.line(P(650, 660), P(664, 660), stroke: s-icon)
  draw.line(P(670, 672), P(686, 672), stroke: s-icon)

  // ---------- 图标：Analysis（显微镜） ----------
  draw.line(P(742, 452), P(788, 452), stroke: (paint: c-line, thickness: 3pt))
  draw.line(P(752, 452), P(752, 520), P(782, 520), P(782, 452), stroke: s-icon)
  draw.line(P(756, 482), P(778, 482), stroke: (paint: c-line, thickness: 2pt))
  draw.line(P(762, 470), P(778, 438), stroke: (paint: c-line, thickness: 3.2pt))
  draw.circle(P(780, 432), radius: 5 * u, fill: white, stroke: s-icon)
  draw.line(P(730, 508), P(796, 508), stroke: (paint: c-line, thickness: 2.4pt))

  // ---------- 图标：Reporting（一摞书） ----------
  draw.line(P(610, 350), P(655, 330), P(685, 360), P(640, 382), close: true, fill: white, stroke: s-icon)
  draw.line(P(614, 366), P(659, 346), P(689, 376), P(644, 398), close: true, fill: white, stroke: s-icon)
  draw.line(P(622, 356), P(662, 378), stroke: (paint: c-line, thickness: 0.9pt))
  draw.line(P(626, 372), P(666, 394), stroke: (paint: c-line, thickness: 0.9pt))
})
