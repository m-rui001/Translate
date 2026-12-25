// =====================================================================
// 图 5.8 —— 旧石器时代石制品组合（1–14）
// 原图：figures/fig_5.8.jpg（262×382）
// 说明：大石核、石叶、尖状器与刮削器等 14 组线图，按原图分三层排列；
//       编号 1–14，部分标本下方黑色小三角为截面示意；底部附比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 262
#let H = 382
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let ln = (paint: ink, thickness: 0.55pt)
#let ln2 = (paint: ink, thickness: 0.35pt)

// 编号
#let num(x, y, s) = draw.content(P(x, y), text(size: 7pt)[#s], anchor: "center")
// 黑色小三角（横截面示意）
#let tri(x, y, w: 16) = draw.line(P(x - w / 2, y), P(x, y - 5), P(x + w / 2, y), close: true, fill: ink, stroke: none)

// 石核/石片：不规则多边形 + 放射状剥离面棱线
#let core(pts, rays: 5) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#f4f4f4"), stroke: ln)
  let cx = pts.map(p => p.at(0)).sum() / pts.len()
  let cy = pts.map(p => p.at(1)).sum() / pts.len()
  for k in range(rays) {
    let p = pts.at(calc.rem(k * 2 + 1, pts.len()))
    draw.line(P(cx, cy), P(p.at(0), p.at(1)), stroke: ln2)
  }
  for k in range(rays - 1) {
    let p1 = pts.at(calc.rem(k * 2 + 1, pts.len()))
    let p2 = pts.at(calc.rem(k * 2 + 3, pts.len()))
    draw.line(P((cx + p1.at(0)) / 2, (cy + p1.at(1)) / 2),
      P((cx + p2.at(0)) / 2, (cy + p2.at(1)) / 2), stroke: ln2)
  }
}

// 石叶：给定四条边，纵向脊线
#let blade(pts, ridge: 2) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#f4f4f4"), stroke: ln)
  // pts 顺序：左上、右上、右下、左下（或用于尖状器的 4 点）
  let xl = pts.at(0).at(0)
  let xr = pts.at(1).at(0)
  let yt = pts.at(0).at(1)
  let yb = pts.at(3).at(1)
  for k in range(ridge) {
    let t = (k + 1) / (ridge + 1)
    draw.line(P(xl + (xr - xl) * t, yt + 3), P(xl + (xr - xl) * t + 1, yb - 3), stroke: ln2)
  }
  // 侧缘小齿
  for k in range(4) {
    let t = (k + 0.5) / 4
    draw.line(P(xl + 1, yt + (yb - yt) * t), P(xl - 1.5, yt + (yb - yt) * t + 3), stroke: ln2)
  }
}

// 尖状器：上尖下宽
#let point(apx, apy, xl, xr, by, ridge: 2) = {
  draw.line(P(apx, apy), P(xr, by), P(xl, by), close: true, fill: rgb("#f4f4f4"), stroke: ln)
  for k in range(ridge) {
    let t = (k + 1) / (ridge + 1)
    draw.line(P(apx, apy + 6), P(xl + (xr - xl) * t, by - 2), stroke: ln2)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 顶层：大石核 + 1 号石叶 + 2 号石叶 ----------
  core(((6, 62), (10, 44), (24, 34), (48, 30), (66, 38), (74, 54), (72, 74), (56, 90),
    (34, 94), (14, 84)), rays: 7)

  // 1：上方小石片 + 两枚石叶
  draw.line(P(112, 15), P(118, 8), P(132, 8), P(138, 16), P(128, 24), P(114, 22), close: true, fill: rgb("#f4f4f4"), stroke: ln)
  blade(((106, 26), (122, 26), (120, 76), (108, 76)), ridge: 2)
  blade(((128, 28), (142, 28), (146, 76), (132, 76)), ridge: 2)
  num(128, 86, "1")

  // 2：上方石片 + 两枚宽石叶
  core(((176, 14), (184, 5), (200, 6), (210, 14), (202, 22), (180, 22)), rays: 4)
  blade(((174, 32), (200, 30), (206, 84), (180, 86)), ridge: 3)
  blade(((214, 34), (238, 32), (244, 84), (218, 86)), ridge: 3)
  num(248, 90, "2")

  // ---------- 第二层：3 号大石核（两件） + 4 号尖状器 ----------
  core(((8, 106), (40, 98), (74, 104), (84, 126), (76, 158), (70, 174), (44, 178), (16, 168),
    (4, 140)), rays: 8)
  core(((80, 102), (116, 96), (140, 104), (144, 128), (120, 168), (104, 172), (88, 178), (70, 164),
    (74, 128)), rays: 8)
  num(84, 186, "3")

  core(((176, 96), (190, 88), (206, 94), (210, 106), (196, 114), (178, 110)), rays: 4)
  point(178, 122, 172, 194, 160, ridge: 2)
  point(210, 122, 206, 232, 160, ridge: 2)
  // 4 号尖状器内部棱线修正为竖向
  draw.line(P(180, 126), P(184, 156), stroke: ln2)
  draw.line(P(216, 126), P(218, 156), stroke: ln2)
  num(240, 164, "4")

  // ---------- 第三层：5–10 号长石叶 ----------
  // 5：两枚短石叶
  blade(((6, 178), (20, 176), (22, 226), (8, 228)), ridge: 2)
  blade(((28, 178), (44, 176), (46, 226), (32, 228)), ridge: 2)
  num(18, 238, "5")

  // 6：小石叶 + 小碎片
  blade(((5, 250), (17, 248), (19, 290), (7, 292)), ridge: 1)
  draw.line(P(24, 250), P(31, 246), P(36, 266), P(26, 270), close: true, fill: rgb("#f4f4f4"), stroke: ln)
  num(16, 302, "6")
  tri(16, 296, w: 14)
  num(16, 306, "6")

  // 7：尖状石叶
  point(64, 200, 56, 74, 274, ridge: 2)
  num(64, 292, "7")
  tri(64, 286, w: 20)

  // 8：两枚最长石叶
  blade(((90, 192), (108, 190), (112, 272), (94, 274)), ridge: 2)
  blade(((116, 190), (128, 188), (132, 272), (118, 274)), ridge: 2)
  num(104, 290, "8")

  // 9：两枚长石叶
  blade(((144, 186), (162, 184), (166, 282), (148, 284)), ridge: 2)
  blade(((170, 186), (186, 184), (190, 280), (172, 282)), ridge: 2)
  num(162, 294, "9")
  tri(186, 284, w: 18)

  // 10：两枚宽长石叶
  blade(((204, 180), (226, 178), (230, 286), (208, 288)), ridge: 2)
  blade(((232, 180), (250, 178), (254, 284), (236, 286)), ridge: 2)
  num(222, 298, "10")
  tri(246, 288, w: 22)

  // ---------- 底行：11、12 尖状器，13 大石片，14 两小石叶 ----------
  point(14, 318, 8, 24, 356, ridge: 1)
  num(14, 372, "11")
  tri(14, 366, w: 12)
  point(52, 314, 44, 64, 356, ridge: 1)
  num(52, 374, "12")
  tri(52, 364, w: 12)

  // 13：大石片（正面 + 侧面）
  core(((82, 322), (98, 306), (126, 300), (146, 314), (148, 338), (130, 356), (98, 358), (84, 344)), rays: 7)
  draw.line(P(152, 300), P(168, 306), P(174, 340), P(164, 358), P(150, 354), close: true,
    fill: rgb("#f4f4f4"), stroke: ln)
  draw.line(P(156, 310), P(168, 318), P(164, 348), stroke: ln2)
  draw.line(P(160, 306), P(170, 330), stroke: ln2)
  num(140, 368, "13")

  // 14：两枚短石叶
  blade(((192, 312), (212, 308), (214, 336), (196, 340)), ridge: 1)
  blade(((222, 310), (244, 308), (246, 334), (226, 338)), ridge: 1)
  num(208, 356, "14")
  tri(228, 342, w: 24)

  // 底部比例尺（黑白分段）
  let sx0 = 96
  let sy = 374
  for k in range(6) {
    draw.rect(P(sx0 + k * 10, sy), P(sx0 + (k + 1) * 10, sy + 4),
      fill: if calc.even(k) { ink } else { white }, stroke: (paint: ink, thickness: 0.35pt))
  }
})
