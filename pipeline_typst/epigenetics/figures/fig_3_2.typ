// 图 3.2：PcG 复合物在沉默元件上的锚定（纯 CeTZ 重绘）
// 原图 1496×830 px，坐标沿用原图像素（左上原点、y 向下）。
#set page(width: 14cm, height: (14 * 830 / 1496) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1496
#let H = 830
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let fnt = ("Arial", "Noto Sans SC")
#let pt2px = 1 / (u * 28.3465)
#let ink = rgb("#111111")
#let dgrn = rgb("#1e6b4a")
#let grn = rgb("#1e8f5e")
#let lgrn = rgb("#39a86f")
#let olive = rgb("#9bb53a")
#let red = rgb("#e0341f")
#let org = rgb("#f39a1e")
#let tan = rgb("#c98b52")
#let teal = rgb("#12a37a")
#let blue = rgb("#1d9be0")

#let lbl(x, y, lines, size: 8pt, fill: ink, weight: "regular", anchor: "center") = {
  let ls = if type(lines) == array { lines } else { (lines,) }
  let n = ls.len()
  let lh = size / 1pt * 1.18 * pt2px
  for (i, l) in ls.enumerate() {
    draw.content(P(x, y + (i - (n - 1) / 2) * lh),
      text(font: fnt, size: size, fill: fill, weight: weight, l), anchor: anchor)
  }
}

#let bbox(x0, y0, x1, y1, col, lines, size: 8.5pt, tcol: white) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: col, stroke: none, radius: 3pt)
  lbl((x0 + x1) / 2, (y0 + y1) / 2, lines, size: size, fill: tcol, weight: "bold")
}
#let circ(cx, cy, r, col, lines, size: 8.5pt, tcol: white) = {
  draw.circle(P(cx, cy), radius: r * u, fill: col, stroke: none)
  lbl(cx, cy, lines, size: size, fill: tcol, weight: "bold")
}
#let oval(cx, cy, rx, ry, col, lines, size: 8.5pt, tcol: white) = {
  draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: col, stroke: none)
  lbl(cx, cy, lines, size: size, fill: tcol, weight: "bold")
}
// 六边形（图例/泛素标记）
#let hex(cx, cy, r, col) = {
  let pts = ((0, -r), (r * 0.9, -r * 0.5), (r * 0.9, r * 0.5), (0, r), (-r * 0.9, r * 0.5), (-r * 0.9, -r * 0.5))
  draw.line(..pts.map(p => P(cx + p.at(0), cy + p.at(1))), fill: col, stroke: none, close: true)
}
// 核小体：灰色圆盘 + 黑色 DNA 缠绕 + 上方 H3K27me3 红点 + 下方 H2Aub 红六边形
#let nuc(cx, cy, ub: true, h3: true, meth: false) = {
  // DNA 进出
  draw.line(P(cx - 34, cy - 22), P(cx - 44, cy - 46), stroke: 3pt + ink)
  draw.line(P(cx + 34, cy + 10), P(cx + 46, cy + 40), stroke: 3pt + ink)
  // 组蛋白八聚体圆盘
  draw.circle(P(cx, cy), radius: (25 * u, 35 * u), fill: rgb("#e4e4e4"), stroke: 1.3pt + rgb("#2a2a2a"))
  // DNA 双圈缠绕
  draw.bezier(P(cx - 30, cy - 32), P(cx - 46, cy - 8), P(cx - 46, cy + 8), P(cx - 30, cy + 32), stroke: 3pt + ink)
  draw.bezier(P(cx + 30, cy - 32), P(cx + 46, cy - 8), P(cx + 46, cy + 8), P(cx + 30, cy + 32), stroke: 3pt + ink)
  if h3 { draw.circle(P(cx, cy - 52), radius: 8 * u, fill: rgb("#d6152a"), stroke: none) }
  if ub { hex(cx, cy + 62, 15, rgb("#c8201a")) }
  if meth { hex(cx + 6, cy + 4, 17, blue) }
}
// 细弧线箭头
#let cArr(x0, y0, x1, y1, bend: 0.35, col: dgrn) = {
  let dx = (x1 - x0) * bend
  draw.bezier(P(x0, y0), P(x0 + dx, y0 + (y1 - y0) * 0.15), P(x1 - dx, y1 - (y1 - y0) * 0.25), P(x1, y1),
    stroke: (paint: col, thickness: 1.2pt), mark: (end: "stealth", scale: 0.7, fill: col))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 果蝇 =================
  lbl(240, 40, "果蝇", size: 14pt, weight: "bold")

  // 左侧 4 个核小体
  for x in (170, 272, 372, 472) { nuc(x, 240, ub: false) }
  // PRE 元件
  draw.rect(P(553, 270), P(923, 306), fill: white, stroke: 1.3pt + rgb("#333"))
  lbl(738, 288, "PRE", size: 10pt, weight: "bold")

  // 结合 PRE 的因子
  circ(602, 224, 44, teal, "Spps", size: 9pt)
  bbox(655, 185, 805, 262, red, "Pho/PhoI", size: 8pt)
  bbox(806, 160, 882, 268, org, "GAF", size: 8pt)
  oval(910, 193, 30, 44, tan, "CG", size: 7.2pt)

  // 顶部 PRC1 / PRC2
  bbox(368, 58, 530, 140, grn, "PRC1", size: 9.5pt)
  circ(480, 148, 28, dgrn, "Pc", size: 8.5pt)
  oval(625, 108, 100, 40, olive, "Sfmbt", size: 9pt)
  bbox(612, 10, 755, 86, grn, "PRC1", size: 9.5pt)
  oval(735, 158, 62, 30, olive, "Scm", size: 9pt)
  bbox(750, 35, 888, 105, dgrn, "PRC2", size: 9.5pt)
  circ(922, 42, 36, grn, "E(z)", size: 8.5pt)

  // 右侧 7 个核小体
  for x in (935, 1010, 1090, 1170, 1250, 1330, 1410) { nuc(x, 240, ub: false) }
  bbox(1065, 58, 1230, 140, grn, "PRC1", size: 9.5pt)
  circ(1175, 148, 28, dgrn, "Pc", size: 8.5pt)
  circ(1305, 75, 38, grn, "E(z)", size: 9pt)
  bbox(1312, 55, 1475, 140, dgrn, "PRC2", size: 9.5pt)
  circ(1370, 152, 29, lgrn, "Esc", size: 8.5pt)
  cArr(1270, 120, 1305, 175)

  // ================= 哺乳动物 =================
  lbl(255, 442, "哺乳动物", size: 14pt, weight: "bold")

  // 左侧 4 个核小体
  for x in (175, 278, 375, 475) { nuc(x, 640) }
  // PRE + CGI
  draw.rect(P(455, 665), P(855, 705), fill: white, stroke: 1.3pt + rgb("#333"))
  lbl(655, 685, "PRE", size: 10pt, weight: "bold")
  lbl(655, 745, "CGI/成核位点", size: 8.5pt)

  // ncPRC1 / cPRC1 / PRC2
  bbox(490, 478, 642, 566, grn, "ncPRC1", size: 9pt)
  circ(468, 566, 46, dgrn, "RING1", size: 7.0pt)
  oval(575, 636, 85, 29, org, "KDM2B", size: 8pt)
  oval(700, 632, 52, 25, teal, "RUNX1", size: 8pt)
  bbox(602, 400, 755, 476, grn, "cPRC1", size: 9pt)
  bbox(700, 470, 852, 552, dgrn, "PRC2", size: 9pt)
  circ(800, 580, 68, grn, "JARID2", size: 7.8pt)
  circ(908, 455, 40, grn, "EZH2", size: 8pt)
  // 箭头
  draw.line(P(505, 610), P(520, 690), stroke: (paint: dgrn, thickness: 1.2pt), mark: (end: "stealth", scale: 0.7, fill: dgrn))
  cArr(870, 430, 918, 600, col: grn)

  // 右侧 7 个核小体（前两个带 DNA 甲基化）
  for (i, x) in (900, 995, 1090, 1185, 1280, 1375, 1462).enumerate() {
    nuc(x - 10, 640, meth: i < 2)
  }
  circ(995, 548, 40, dgrn, "RING1", size: 6.8pt)
  bbox(1045, 476, 1190, 546, grn, "cPRC1", size: 9pt)
  circ(1128, 570, 33, dgrn, "CBX", size: 7.2pt)
  bbox(1180, 462, 1322, 542, dgrn, "PRC2", size: 9pt)
  circ(1332, 448, 40, grn, "EZH2", size: 8pt)
  circ(1240, 578, 34, lgrn, "EED", size: 7.4pt)
  cArr(1310, 484, 1335, 605, col: grn)
  draw.line(P(1135, 590), P(1140, 640), stroke: (paint: dgrn, thickness: 1.2pt), mark: (end: "stealth", scale: 0.7, fill: dgrn))

  // ================= 图例 =================
  hex(760, 792, 17, blue)
  lbl(785, 792, "DNA 甲基化", size: 9pt, weight: "bold", anchor: "west")
  draw.circle(P(1020, 792), radius: 8 * u, fill: rgb("#d6152a"), stroke: none)
  lbl(1040, 792, "H3K27me3", size: 9pt, weight: "bold", anchor: "west")
  hex(1250, 792, 16, rgb("#c8201a"))
  lbl(1275, 792, "H2Aub", size: 9pt, weight: "bold", anchor: "west")
})
