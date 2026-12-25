// =====================================================================
// 图 7.14 —— 房址 1–4 平面图（土坯砖墙、灰坑与出土物位置）
// 原图：figures/fig_7.14.jpg（619×381）
// 说明：左图为 Room 1–2 与砖墙全貌，标出 (2TG-170) 等出土物位置及高程；
//       右图为 Room 1–4 与 W1–W8 墙、H1/H2 灰坑、Stake 9–10 复合体；
//       灰色砖带内以短线分格表示土坯砖。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 619
#let H = 381
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 16.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.6pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let brk = rgb("#b9b9b9")
#let ln = (paint: ink, thickness: 0.6pt)
#let thin = (paint: ink, thickness: 0.4pt)
#let dash = (paint: ink, thickness: 0.6pt, dash: (4pt, 2.5pt))
#let wall = (paint: rgb("#555555"), thickness: 1.3pt)

// 砖墙带（多边形）+ 砖缝分格
#let brickwall(pts, n) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: brk, stroke: (paint: rgb("#444444"), thickness: 0.8pt))
  // 沿中心线近似画垂直砖缝
  let x0 = pts.at(0).at(0)
  let y0 = pts.at(0).at(1)
  let x1 = pts.at(1).at(0)
  let y1 = pts.at(1).at(1)
  let dx = x1 - x0
  let dy = y1 - y0
  let len = calc.sqrt(dx * dx + dy * dy)
  let nx = -dy / len
  let ny = dx / len
  let hw = 8
  for k in range(1, n) {
    let t = k / n
    let cx = x0 + dx * t
    let cy = y0 + dy * t
    draw.line(P(cx - nx * hw, cy - ny * hw), P(cx + nx * hw, cy + ny * hw), stroke: (paint: rgb("#555555"), thickness: 0.45pt))
  }
}
// 带中心线砖缝的近似（斜墙用两条边框+横向分格）
#let brickband(x1, y1, x2, y2, w, n) = {
  let dx = x2 - x1
  let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  let nx = -dy / len * w
  let ny = dx / len * w
  draw.line(P(x1 - nx, y1 - ny), P(x2 - nx, y2 - ny), P(x2 + nx, y2 + ny), P(x1 + nx, y1 + ny),
    close: true, fill: brk, stroke: (paint: rgb("#444444"), thickness: 0.8pt))
  for k in range(1, n) {
    let t = k / n
    let cx = x1 + dx * t
    let cy = y1 + dy * t
    draw.line(P(cx - nx, cy - ny), P(cx + nx, cy + ny), stroke: (paint: rgb("#555555"), thickness: 0.45pt))
  }
}
// 圆形灰坑（带辐条）
#let pit(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: (paint: ink, thickness: 1pt))
  for k in range(0, 4) {
    let a = k * calc.pi / 4
    draw.line(P(cx - r * calc.cos(a), cy - r * calc.sin(a)), P(cx + r * calc.cos(a), cy + r * calc.sin(a)), stroke: (paint: ink, thickness: 0.5pt))
  }
}
// 出土物位置标记 x + 编号
#let find(x, y, lines, ax: "center") = {
  for (i, l) in lines.enumerate() {
    draw.content(P(x, y + i * 8.5), text(size: 6.2pt)[#l], anchor: ax)
  }
  draw.line(P(x - 3, y + lines.len() * 8.5 - 1), P(x + 3, y + lines.len() * 8.5 + 5),
    stroke: (paint: ink, thickness: 0.5pt))
  draw.line(P(x + 3, y + lines.len() * 8.5 - 1), P(x - 3, y + lines.len() * 8.5 + 5),
    stroke: (paint: ink, thickness: 0.5pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左图 =================
  draw.rect(P(8, 8), P(334, 150), stroke: ln)
  // 顶部与底部砖墙带
  brickband(12, 24, 212, 62, 8, 22)
  brickband(212, 62, 232, 64, 7, 2)
  brickband(232, 68, 330, 82, 6, 10)
  // 竖向砖墙（Room1/2 之间）
  brickband(186, 66, 196, 128, 11, 7)
  // 底部砖墙带
  brickband(12, 118, 196, 140, 8, 20)
  brickband(196, 140, 332, 146, 7, 14)
  // 上部斜砖缝线
  brickband(232, 66, 330, 78, 5, 10)
  // 虚线（上方保护区）
  draw.line(P(230, 30), P(332, 44), stroke: dash)
  // 石容器圆圈
  draw.circle(P(176, 126), radius: 11 * u, fill: white, stroke: (paint: ink, thickness: 1pt))
  // Post-Sassanian 葬（斜置带横格桶形）
  let bx1 = 190
  let by1 = 100
  let bx2 = 240
  let by2 = 116
  draw.line(P(bx1 - 6, by1 - 14), P(bx2 - 4, by2 - 12), P(bx2 + 4, by2 + 2), P(bx1 + 6, by1 + 2), close: true,
    fill: white, stroke: (paint: ink, thickness: 1pt))
  for k in range(0, 10) {
    let t = k / 9
    let cx = bx1 + (bx2 - bx1) * t
    let cy = by1 + (by2 - by1) * t
    draw.line(P(cx - 5, cy - 13), P(cx + 2, cy + 1), stroke: (paint: ink, thickness: 0.5pt))
  }
  // 房间标签
  draw.content(P(136, 86), text(size: 11pt, weight: "bold")[房间 1], anchor: "center")
  draw.content(P(292, 108), text(size: 11pt, weight: "bold")[房间 2], anchor: "center")
  // 比例尺（左上）
  let sx = 140
  let sy = 23
  draw.rect(P(sx, sy), P(sx + 62, sy + 4), fill: white, stroke: (paint: ink, thickness: 0.5pt))
  draw.rect(P(sx + 31, sy), P(sx + 62, sy + 4), fill: ink, stroke: none)
  draw.content(P(sx - 6, sy), text(size: 6.6pt)[0], anchor: "east")
  draw.content(P(sx + 68, sy), text(size: 6.6pt)[5 M], anchor: "west")
  draw.content(P(120, 10), text(size: 6.6pt)[桩 10], anchor: "center")
  // 指北针
  draw.line(P(316, 44), P(316, 16), stroke: (paint: ink, thickness: 1.6pt))
  draw.line(P(316, 16), P(310, 27), stroke: (paint: ink, thickness: 1.6pt))
  draw.line(P(316, 16), P(322, 27), stroke: (paint: ink, thickness: 1.6pt))
  // 砖尺寸说明
  draw.content(P(242, 38), text(size: 6.4pt)[墓葬 砖尺寸:], anchor: "west")
  draw.content(P(242, 46), text(size: 6.4pt)[24 x 25 x 10 cm], anchor: "west")
  // 出土物标注
  find(120, 82, ("(2TG-170)", "水晶坠饰", "19.50 x"), ax: "center")
  find(180, 76, ("黏土 & 石", "球形器 x", "20.32"), ax: "center")
  find(240, 92, ("萨珊之后", "墓葬"), ax: "center")
  find(42, 112, ("(2TG-71)", "小 陶罐", "19.45"), ax: "center")
  find(128, 112, ("(2TG-177)", "折肩罐", "19.55"), ax: "center")
  find(118, 132, ("石器皿", "(2TG-175)", "x"), ax: "center")
  find(214, 126, ("(2TG-157)", "雪花石膏 Vase", "x 19.30"), ax: "center")

  // ================= 右图 =================
  // 外框：上部大房间与下部探区
  draw.rect(P(362, 8), P(605, 185), stroke: ln)
  draw.rect(P(362, 185), P(605, 375), stroke: ln)
  // 分界线/墙线 W1–W8
  draw.line(P(362, 38), P(462, 44), P(470, 60), P(480, 72), stroke: wall)
  draw.line(P(480, 72), P(480, 92), P(540, 94), P(605, 104), stroke: wall)
  draw.line(P(362, 142), P(450, 150), P(460, 155), stroke: wall)
  draw.line(P(460, 155), P(495, 162), P(500, 143), P(575, 163), P(605, 176), stroke: wall)
  draw.line(P(362, 155), P(452, 160), stroke: wall)
  // W1 斜墙
  draw.line(P(452, 188), P(446, 250), P(438, 300), stroke: wall)
  // 圆角矩形房间（Room4 上方）
  draw.line(P(490, 172), P(560, 176), P(574, 180), stroke: wall)
  // Stake 9 复合体边框
  draw.line(P(440, 300), P(440, 375), stroke: wall)
  draw.line(P(440, 300), P(540, 310), P(540, 360), P(580, 365), stroke: wall)
  // Room 4 与 W6/W7/W8
  draw.line(P(535, 345), P(552, 345), P(560, 370), stroke: wall)
  draw.line(P(490, 372), P(492, 344), P(520, 344), stroke: wall)
  draw.line(P(508, 352), P(514, 372), stroke: wall)
  draw.line(P(560, 372), P(575, 372), stroke: wall)
  // 虚线（探方界/Stake）
  draw.line(P(440, 8), P(440, 150), stroke: dash)
  draw.line(P(545, 8), P(545, 185), stroke: dash)
  // 灰坑 H1、H2
  pit(480, 158, 9)
  pit(455, 220, 10)
  draw.content(P(480, 145), text(size: 7pt)[H1], anchor: "center")
  draw.content(P(468, 210), text(size: 7pt)[H2], anchor: "center")
  // Post-Sassanian 葬（小桶形，横格）
  draw.line(P(490, 96), P(545, 88), P(552, 104), P(498, 112), close: true, fill: white, stroke: (paint: ink, thickness: 0.9pt))
  for k in range(0, 8) {
    let t = k / 7
    let cx = 493 + 55 * t
    let cy = 99 - 8 * t
    draw.line(P(cx - 3, cy), P(cx + 5, cy + 12), stroke: thin)
  }
  draw.content(P(520, 118), text(size: 6pt)[萨珊之后], anchor: "center")
  draw.content(P(520, 126), text(size: 6pt)[墓葬], anchor: "center")
  // 房号
  for l in ((402, 92, "房间 1", 11), (585, 148, "房间 2", 11), (392, 238, "房间 3", 11), (520, 285, "房间 4", 11)) {
    draw.content(P(l.at(0), l.at(1)), text(size: 11pt, weight: "bold")[#l.at(2)], anchor: "center")
  }
  draw.content(P(408, 38), text(size: 7pt)[W4], anchor: "center")
  draw.content(P(368, 136), text(size: 7pt)[W2], anchor: "center")
  draw.content(P(522, 96), text(size: 7pt)[W5], anchor: "center")
  draw.content(P(512, 170), text(size: 7pt)[W3], anchor: "center")
  draw.content(P(452, 280), text(size: 7pt)[W1], anchor: "center")
  draw.content(P(522, 320), text(size: 7pt)[W6], anchor: "center")
  draw.content(P(520, 374), text(size: 7pt)[W7], anchor: "center")
  draw.content(P(470, 374), text(size: 7pt)[W8], anchor: "center")
  // Stake 9/10 与标高
  draw.content(P(585, 22), rotate(-90deg, reflow: true, text(size: 7pt)[桩 10]), anchor: "center")
  draw.content(P(598, 240), rotate(-90deg, reflow: true, text(size: 7pt)[桩 9–10 建筑群]), anchor: "center")
  draw.content(P(596, 356), rotate(-90deg, reflow: true, text(size: 7pt)[桩 9]), anchor: "center")
  draw.content(P(370, 12), text(size: 7pt)[20.60], anchor: "west")
  draw.content(P(370, 20), text(size: 7pt)[X], anchor: "west")
  // 标高数值
  for l in ((438, 40, "19.69"), (508, 88, "19.74"), (530, 104, "19.60"), (562, 122, "X"),
            (398, 172, "印章"), (398, 180, "(2TG-97a)"), (470, 200, "x 20.11"),
            (500, 194, "房间 的 桩 9"), (500, 202, "房间 1"),
            (486, 244, "浅 托盘"), (486, 252, "(2TG-191)"), (492, 260, "x"),
            (556, 288, "X"), (542, 296, "19.64"), (496, 302, "19.49"),
            (400, 330, "20.29"), (400, 338, "X"), (440, 324, "19.94"),
            (510, 334, "砖尺寸"), (510, 342, "23 x 17 x 9 cm"),
            (520, 350, "19.15"), (518, 358, "18.74"), (540, 338, "19.19"), (540, 346, "X"),
            (546, 352, "18.99"), (546, 360, "19.31"), (558, 354, "18.94"), (558, 362, "19.29"),
            (460, 356, "18.91"), (460, 364, "19.34"), (466, 372, "19.44/"),
            (552, 372, "L. S 墙"), (572, 332, "泥砖"), (572, 340, "基座"), (572, 348, "x 19.10"),
            (400, 368, "20.59")) {
    draw.content(P(l.at(0), l.at(1)), text(size: 5.8pt)[#l.at(2)], anchor: "center")
  }
  // 指北针（右上）
  draw.line(P(590, 48), P(590, 20), stroke: (paint: ink, thickness: 1.6pt))
  draw.line(P(590, 20), P(584, 31), stroke: (paint: ink, thickness: 1.6pt))
  draw.line(P(590, 20), P(596, 31), stroke: (paint: ink, thickness: 1.6pt))
  // 右侧竖向比例尺
  draw.line(P(593, 196), P(593, 290), stroke: (paint: ink, thickness: 1.4pt))
  draw.line(P(589, 214), P(597, 214), stroke: ln)
  draw.line(P(589, 272), P(597, 272), stroke: ln)
  draw.content(P(586, 196), text(size: 6.2pt)[0], anchor: "east")
  draw.content(P(586, 290), text(size: 6.2pt)[5 M], anchor: "east")
  for k in range(0, 5) {
    draw.line(P(593, 196 + k * 19), P(598, 196 + k * 19), stroke: ln)
  }
})