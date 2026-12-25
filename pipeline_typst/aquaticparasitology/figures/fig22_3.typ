// ─────────────────────────────────────────────────────────────────────────────
// 图 22.3  降水变化对湖泊、河流与沿岸带非生物/生物效应的一般示意
//   三栏：Lake & ponds | Rivers, streams & floodplains | Coastal areas。
//   青绿色箭头与黑色文字：降水增加带来的效应；
//   红色文字/箭头：降水减少带来的效应；浅黄斜线分隔沿海的盐度等效应。
//   中央为湖泊（椭圆）与自河流流向沿岸带的 3 条平行河道曲线。
//   图形、箭头与文字位置均按原图像素 1:1 量取。
// ─────────────────────────────────────────────────────────────────────────────
#set page(width: 13.0cm, height: 7.96cm, margin: 0pt)
#set text(font: "Arial", size: 7.2pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 1023
#let u = 13.0cm / W
#let P(x, y) = (x * u, -(y * u))

#let cTeal = rgb("#56c9c4")   // 青绿：水体与“增加”效应箭头
#let cRed = rgb("#eb6e6c")    // 红色：降水减少效应
#let cYellow = rgb("#f2c94c") // 浅黄：沿岸分隔线

// 实心块箭头：从 tail 指向 tip，杆宽 w、头宽 hw、头长 hl
#let blockArrow(tx, ty, px, py, col: cTeal, w: 11.0, hw: 17.0, hl: 36.0) = {
  let dx = px - tx
  let dy = py - ty
  let L = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / L
  let uy = dy / L
  let nx = -uy
  let ny = ux
  let bx = px - ux * hl
  let by = py - uy * hl
  let q = w / 2
  let h = hw
  let pts = (
    (tx + nx * q, ty + ny * q),
    (bx + nx * q, by + ny * q),
    (bx + nx * h, by + ny * h),
    (px, py),
    (bx - nx * h, by - ny * h),
    (bx - nx * q, by - ny * q),
    (tx - nx * q, ty - ny * q),
  )
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: col, stroke: none)
}

// 文字（左对齐 / 居中）
#let lab(x, y, s, size: 7.2pt, fill: black, weight: "regular", anchor: "west") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, s), anchor: anchor)

#context canvas({
  draw.rect((0pt, 0pt), (13.0cm, -7.96cm), fill: white, stroke: none)

  // ── 标题 ──
  lab(835, 42, [降水变化], size: 13pt, weight: "bold", anchor: "center")

  // ── 三栏分隔竖线 ──
  draw.line(P(382, 900), P(382, 1023), stroke: (paint: black, thickness: 2.2pt))
  draw.line(P(1253, 900), P(1253, 1023), stroke: (paint: black, thickness: 2.2pt))

  // ── 湖泊 ──
  draw.circle(P(192, 348), radius: (163 * u, 76 * u), fill: cTeal, stroke: none)

  // ── 河流/洪泛平原：三条平行河道（青绿曲线，按原图采样点绘折线）──
  let th = 1.15pt
  let river1 = ((382, 311), (450, 311), (550, 315), (650, 327), (750, 350), (800, 369), (850, 398), (880, 428), (900, 470), (920, 537), (950, 570), (1000, 604), (1100, 646), (1200, 673), (1300, 691), (1322, 694))
  let river2 = ((382, 358), (450, 359), (550, 367), (650, 382), (750, 413), (800, 441), (850, 496), (880, 588), (900, 611), (920, 628), (950, 647), (1000, 672), (1100, 707), (1200, 730), (1300, 744), (1305, 745))
  let river3 = ((382, 407), (450, 410), (550, 420), (650, 441), (750, 483), (800, 530), (850, 600), (880, 650), (900, 691), (920, 702), (950, 717), (1000, 736), (1100, 765), (1200, 785), (1260, 792))
  for r in (river1, river2, river3) {
    draw.line(..r.map(p => P(p.at(0), p.at(1))), stroke: (paint: cTeal, thickness: th, join: "round", cap: "round"))
  }

  // ── 沿海分隔斜线（浅黄）──
  draw.line(P(1322, 645), P(1244, 812), stroke: (paint: cYellow, thickness: 1.8pt, cap: "round"))

  // ── 青绿色块箭头（降水增加效应）──
  blockArrow(192, 178, 192, 247)          // 湖：水位下降箭头（向下）
  blockArrow(48, 495, 90, 443)            // 酸化 → 湖
  blockArrow(323, 496, 284, 444)          // 营养物/富营养化/缺氧/污染物 → 湖
  blockArrow(712, 238, 598, 288)          // 入流增加（指向河道起点）
  blockArrow(952, 241, 952, 538)          // 流量增加（向下）
  blockArrow(1075, 220, 1183, 640)        // 流量增加 → 河道下段
  blockArrow(728, 792, 668, 503)          // 径流与污染物 → 河道
  blockArrow(888, 824, 930, 743)          // 径流与污染物 → 河道下段
  blockArrow(966, 862, 1078, 811)         // 径流与污染物 → 沿岸带

  // ── 湖泊栏文字 ──
  lab(192, 102, [水位下降], fill: cRed, anchor: "center")
  lab(192, 138, [与干旱], fill: cRed, anchor: "center")
  lab(12, 518, [酸化])
  lab(285, 502, [营养盐增加、], size: 6.4pt)
  lab(285, 536, [富营养化、缺氧], size: 6.4pt)
  lab(285, 570, [与污染物], size: 6.4pt)

  // ── 河流栏文字 ──
  lab(992, 166, [水位下降与干旱], fill: cRed, anchor: "center")
  lab(735, 206, [流量增加])
  lab(735, 834, [径流与])
  lab(735, 870, [污染物])

  // ── 沿岸带文字 ──
  lab(1335, 648, [富营养化])
  lab(1335, 685, [有害藻华])
  lab(1335, 722, [污染物])
  lab(1335, 758, [盐度降低])
  lab(1335, 795, [盐度升高], fill: cRed)

  // ── 栏目标题 ──
  lab(156, 966, [湖泊与池塘], size: 8.6pt, weight: "bold", anchor: "center")
  lab(786, 962, [河流、溪流与洪泛平原], size: 8.6pt, weight: "bold", anchor: "center")
  lab(1455, 962, [沿海地区], size: 8.6pt, weight: "bold", anchor: "center")
})
