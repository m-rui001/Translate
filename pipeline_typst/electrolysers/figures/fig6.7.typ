// 图 6.7：带气液两相流的电解池截面示意（阳极析 O2、阴极析 H2，水自两侧进入）
// 浅蓝为电解液，橙色为阳极侧氧气泡，蓝色为阴极侧氢气泡；灰色为阳极/阴极电极，中部白条为隔膜。原图 1357 × 879 px
#set page(width: 15cm, height: 15 * 879 / 1357 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 20pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1357
#let H = 879
#let CW = 15
#let u = CW / W
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#000000")
#let c-elec = rgb("#bcd6ed")     // 电解液浅蓝
#let c-or = rgb("#f4b68c")       // 阳极板 / 气泡填充
#let c-orl = rgb("#ee8641")      // 阳极气泡描边
#let c-bl = rgb("#6ea6ce")       // 阴极板
#let c-bll = rgb("#1b5d8e")      // 阴极气泡描边
#let c-gray = rgb("#a2a2a2")     // 电极

// 实心箭头
#let _arrow(a, b, thickness: 2.6pt, scale: 1.45) = {
  draw.line(a, b, stroke: thickness + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: scale)))
}
// 双向箭头
#let _darrow(a, b, thickness: 2.4pt, scale: 1.35) = {
  draw.line(a, b, stroke: thickness + c-ink,
    mark: (start: (symbol: "stealth", fill: c-ink, scale: scale),
           end: (symbol: "stealth", fill: c-ink, scale: scale)))
}
// 气泡
#let bub(cx, cy, r, col) = draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: 1.8pt + col)

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 电解液主体（外框减去两侧白色流道腔）----
  draw.rect(P(305, 205), P(1075, 755), fill: c-elec, stroke: 2.4pt + c-ink)
  // 两侧白色腔（流道）
  draw.rect(P(445, 300), P(520, 660), fill: white, stroke: 2.4pt + c-ink)
  draw.rect(P(850, 300), P(925, 660), fill: white, stroke: 2.4pt + c-ink)
  // 顶部中间白色区域（两块电极板上方）
  draw.rect(P(450, 80), P(925, 205), fill: white, stroke: none)

  // ---- 顶部阳极（橙）/ 阴极（蓝）集流板 ----
  draw.rect(P(295, 80), P(450, 205), fill: c-or, stroke: 2.4pt + c-ink)
  draw.rect(P(925, 80), P(1078, 205), fill: c-bl, stroke: 2.4pt + c-ink)

  // ---- 电极（灰）与隔膜（中部白条）----
  draw.rect(P(625, 205), P(658, 755), fill: c-gray, stroke: 2.4pt + c-ink)
  draw.rect(P(692, 205), P(725, 755), fill: c-gray, stroke: 2.4pt + c-ink)

  // ---- 气泡：阳极侧（橙色）----
  for (cx, cy, r) in (
    (320, 228, 12), (352, 262, 13), (395, 230, 16), (410, 280, 14), (350, 305, 10),
    (325, 340, 12), (540, 225, 12), (570, 305, 14), (598, 265, 15), (560, 250, 12),
    (612, 350, 13), (548, 355, 10), (585, 385, 13), (618, 415, 14), (545, 410, 11),
    (570, 455, 12), (605, 470, 12), (552, 505, 13), (590, 520, 15), (615, 545, 13),
    (558, 560, 12), (600, 580, 12), (572, 610, 14), (608, 625, 12), (555, 645, 12),
    (590, 670, 13), (612, 690, 12), (560, 705, 11), (590, 730, 12), (575, 725, 8),
  ) { bub(cx, cy, r, c-orl) }

  // ---- 气泡：阴极侧（蓝色）----
  for (cx, cy, r) in (
    (935, 228, 12), (972, 250, 13), (1012, 222, 16), (1022, 270, 13), (955, 300, 11),
    (985, 330, 13), (760, 240, 14), (795, 285, 13), (838, 240, 12), (810, 320, 15),
    (748, 305, 12), (775, 350, 12), (812, 370, 13), (760, 390, 14), (838, 405, 12),
    (780, 430, 13), (752, 460, 14), (815, 470, 15), (770, 495, 12), (828, 520, 13),
    (752, 535, 11), (795, 555, 14), (836, 580, 13), (765, 585, 14), (810, 615, 12),
    (750, 625, 12), (785, 650, 12), (825, 665, 12), (760, 690, 11), (800, 710, 12),
    (748, 720, 9), (820, 730, 10),
  ) { bub(cx, cy, r, c-bll) }

  // ---- 出口箭头与 O2 / H2 ----
  _arrow(P(296, 118), P(170, 118), thickness: 3.0pt, scale: 1.6)
  draw.content(P(125, 118), text(size: 21pt)[$"O"_2$], anchor: "center")
  _arrow(P(1076, 118), P(1200, 118), thickness: 3.0pt, scale: 1.6)
  draw.content(P(1250, 118), text(size: 21pt)[$"H"_2$], anchor: "center")

  // ---- 底部进水箭头与 H2O ----
  _arrow(P(250, 688), P(335, 688), thickness: 3.0pt, scale: 1.6)
  draw.content(P(150, 688), text(size: 21pt)[$"H"_2 "O"$], anchor: "center")
  _arrow(P(1090, 688), P(1005, 688), thickness: 3.0pt, scale: 1.6)
  draw.content(P(1210, 688), text(size: 21pt)[$"H"_2 "O"$], anchor: "center")

  // ---- 内部弧形流动箭头 ----
  draw.bezier(P(455, 262), P(400, 330), P(455, 275), P(445, 315), stroke: 3.0pt + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: 1.2)))
  draw.bezier(P(540, 665), P(578, 612), P(552, 660), P(575, 630), stroke: 3.0pt + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: 1.2)))
  draw.bezier(P(930, 262), P(985, 330), P(930, 275), P(940, 315), stroke: 3.0pt + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: 1.2)))
  draw.bezier(P(830, 665), P(800, 618), P(820, 660), P(805, 635), stroke: 3.0pt + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: 1.2)))

  // ---- 尺寸/电流标注 ----
  _darrow(P(255, 312), P(255, 640), thickness: 3.0pt, scale: 1.55)
  draw.content(P(220, 476), text(size: 24pt, style: "italic")[h], anchor: "center")
  _darrow(P(540, 465), P(622, 465), thickness: 3.0pt, scale: 1.5)
  draw.content(P(588, 410), text(size: 24pt, style: "italic")[l], anchor: "center")
  _arrow(P(660, 465), P(688, 465), thickness: 2.4pt, scale: 1.3)
  draw.content(P(735, 465), text(size: 24pt, style: "italic")[j], anchor: "center")

  // ---- 电极名称与引线 ----
  draw.content(P(500, 832), text(size: 21pt)[阳极], anchor: "center")
  draw.line(P(600, 820), P(638, 820), P(638, 762), stroke: 2.6pt + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: 1.35)))
  draw.content(P(905, 832), text(size: 21pt)[阴极], anchor: "center")
  draw.line(P(790, 820), P(708, 820), P(708, 762), stroke: 2.6pt + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: 1.35)))
})
