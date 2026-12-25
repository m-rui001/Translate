// 图 3.8：膜电极三明治中的电势分布示意——阳极（橙）、隔膜/间隙（灰）、阴极（蓝）
// 黑线为电子电势 E 与电解质电势 φ 的分布；两条水平虚线为参考能级；
// 左侧双箭头标明 E_a−E_{a,eq}、Δφ 与 η_c0 等电势差；i 为隔膜内电流，j 为外电路电流。
// 原图 1805 × 981 px
#set page(width: 17cm, height: 17 * 981 / 1805 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1805
#let H = 981
#let CW = 17
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-orange = rgb("#f4b68b")
#let c-grey = rgb("#eaeaea")
#let c-blue-l = rgb("#bcd6ed")

// 实心三角箭头（屏幕坐标）
#let _head(tip, dir, len, half, col) = {
  let (tx, ty) = tip
  let (dx, dy) = dir
  let bx = tx - dx * len
  let by = ty - dy * len
  let nx = -dy
  let ny = dx
  draw.line(
    P(bx + nx * half, by + ny * half), P(tx, ty), P(bx - nx * half, by - ny * half),
    close: true, fill: col, stroke: none,
  )
}

// 带箭头线段
#let _arrow(from, tip, dir, len, half, thickness) = {
  let (tx, ty) = tip
  let (dx, dy) = dir
  draw.line(P(from.at(0), from.at(1)), P(tx - dx * len, ty - dy * len), stroke: thickness + c-ink)
  _head(tip, dir, len, half, c-ink)
}

// 双向箭头（竖直）
#let _dbl(x, y0, y1, half: 11, len: 22, thickness: 1.6pt) = {
  draw.line(P(x, y0 + len), P(x, y1 - len), stroke: thickness + c-ink)
  _head((x, y0), (0, -1), len, half, c-ink)
  _head((x, y1), (0, 1), len, half, c-ink)
}

// 顶部近似水平曲线（阳极顶部，沿上边框）
#let top-pts = (
  (160, 123.0), (162, 127.5), (180, 128.0), (200, 129.0), (240, 130.5),
  (280, 131.8), (320, 133.2), (360, 134.6), (400, 136.0), (440, 137.3),
  (480, 138.5), (520, 139.4), (560, 140.2), (600, 141.0), (640, 142.0),
  (680, 143.0), (720, 144.0), (760, 145.1), (800, 146.0), (840, 146.7),
  (880, 147.2), (920, 147.7), (943, 148.0),
)

// 主曲线：阳极内部下降 → 隔膜线性下降 → 阴极趋于水平
#let main-pts = (
  (160, 356.0), (162, 357.5), (180, 358.0), (200, 359.0), (240, 361.2),
  (280, 363.7), (320, 366.4), (360, 369.5), (400, 373.0), (440, 377.0),
  (480, 381.6), (520, 386.5), (560, 391.7), (600, 397.5), (640, 404.2),
  (680, 411.8), (720, 420.6), (760, 431.0), (800, 443.0), (840, 457.0),
  (880, 473.6), (920, 497.2), (943, 508.5), (950, 508.5), (990, 535.4),
  (1030, 564.3), (1070, 591.8), (1110, 619.4), (1150, 647.0), (1190, 674.6),
  (1230, 702.4), (1270, 730.3), (1310, 757.4), (1318, 762.0), (1322, 763.6),
  (1340, 769.0), (1362, 773.8), (1380, 777.0), (1402, 780.6), (1442, 785.8),
  (1482, 788.4), (1522, 789.4), (1554, 789.0),
)

// 阴极下部曲线
#let low-pts = (
  (1321, 832.0), (1362, 832.0), (1380, 832.0), (1402, 832.7), (1442, 836.2),
  (1482, 840.8), (1500, 843.5), (1522, 847.4), (1540, 851.0), (1554, 854.0),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 三个区域色块 =====================
  draw.rect(P(160, 124), P(943, 857), fill: c-orange, stroke: none)   // 阳极
  draw.rect(P(948, 124), P(1316, 857), fill: c-grey, stroke: none)   // 隔膜/间隙
  draw.rect(P(1321, 124), P(1553, 857), fill: c-blue-l, stroke: none) // 阴极

  // ===================== 两条水平虚线参考能级 =====================
  for yc in (508.5, 761) {
    draw.line(
      P(161, yc), P(1319, yc),
      stroke: (paint: c-ink, thickness: 1.4pt, dash: (6.7pt, 6.0pt)),
    )
  }

  // ===================== 分布曲线 =====================
  draw.line(..top-pts.map(((x, y)) => P(x, y)), stroke: 1.5pt + c-ink)
  draw.line(..main-pts.map(((x, y)) => P(x, y)), stroke: 1.6pt + c-ink)
  draw.line(..low-pts.map(((x, y)) => P(x, y)), stroke: 1.6pt + c-ink)

  // ===================== 框体与竖向分界线 =====================
  draw.rect(P(158.5, 122), P(1554, 858.5), fill: none, stroke: 1pt + c-ink)
  draw.line(P(945.5, 122), P(945.5, 858.5), stroke: 1pt + c-ink)
  draw.line(P(1318.5, 122), P(1318.5, 858.5), stroke: 1pt + c-ink)

  // ===================== 左侧三个竖向双箭头 =====================
  _dbl(134, 124, 508)
  _dbl(134, 508, 761)
  _dbl(134, 761, 858)

  // ===================== η_a 向上箭头（阳极内）=====================
  _arrow((542.5, 330), (542.5, 148), (0, -1), 24, 10, 1.5pt)

  // ===================== 电流箭头 =====================
  _arrow((11, 508.5), (96, 508.5), (1, 0), 22, 11, 1.6pt)      // 左侧 j
  _arrow((1046, 508.5), (1223, 508.5), (1, 0), 22, 11, 1.6pt)  // 隔膜内 i
  _arrow((1569, 508.5), (1654, 508.5), (1, 0), 22, 11, 1.6pt)  // 右侧 j
  // 底部 x 方向箭头（L → 0）
  _arrow((182, 881.5), (943, 881.5), (1, 0), 22, 11, 1.5pt)

  // ===================== 文字标注 =====================
  draw.content(P(160, 65), text(size: 13.5pt)[$E_a - E_("a,eq")$], anchor: "center")
  draw.content(P(232, 276), text(size: 13.5pt)[$approx eta_(a 0)$], anchor: "center")
  draw.content(P(233, 828), text(size: 13.5pt)[$approx eta_(c 0)$], anchor: "center")
  draw.content(P(590, 257), text(size: 13.5pt)[$eta_a$], anchor: "center")
  draw.content(P(470, 432), text(size: 13.5pt)[$phi.alt_c - phi.alt_("c,eq")$], anchor: "center")
  draw.content(P(209, 653), text(size: 13.5pt)[$Delta phi.alt$], anchor: "center")
  draw.content(P(44, 456), text(size: 13.5pt)[$j$], anchor: "center")
  draw.content(P(1606, 428), text(size: 13.5pt)[$j$], anchor: "center")
  draw.content(P(1112, 442), text(size: 13.5pt)[$i$], anchor: "center")
  draw.content(P(611, 661), text(size: 13.5pt)[阳极], anchor: "center")
  draw.content(P(1018, 667), text(size: 13.5pt)[间隙 /], anchor: "center")
  draw.content(P(1072, 721), text(size: 13.5pt)[隔膜], anchor: "center")
  draw.content(P(1419, 666), text(size: 13.5pt)[阴极], anchor: "center")
  draw.content(P(1668, 870), text(size: 13.5pt)[$E_c - E_("c,eq")$], anchor: "center")
  draw.content(P(141, 914), text(size: 13.5pt)[$L$], anchor: "center")
  draw.content(P(537, 935), text(size: 13.5pt)[$x$], anchor: "center")
  draw.content(P(950, 902), text(size: 13.5pt)[$0$], anchor: "center")
})
