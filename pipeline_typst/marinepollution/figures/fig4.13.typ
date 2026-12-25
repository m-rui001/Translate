// =====================================================================
// 图 4.13 —— 坦帕湾年平均叶绿素 a 浓度、塞奇盘深度、海草覆盖范围与流域种群估计
// 原图：figures/fig4.13.png / .jpg（1188×558 px）
// 左轴：坦帕湾平均叶绿素-a 浓度（μg/L，4–20）黑色折线；
// 右内轴：海草覆盖率（×1000 公顷，8–18）绿色面积（含斜纹阴影）；
// 右外轴：坦帕湾种群（百万，0–3.0）灰色柱（1980–2020 每十年）；
// 底部为逐年 x 轴。全部用 CeTZ 手绘，坐标取原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let px-w = 1188
#let px-h = 558
#let u = W / px-w
#let P(x, y) = (x * u, -y * u)
#let L(v) = v * u * 1cm

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let c-ink = rgb("#1b1b1b")
#let c-green = rgb("#5cc162")
#let c-green-dark = rgb("#2e8b46")
#let c-gray = rgb("#c4c4c4")
#let c-gray-edge = rgb("#3f3f3f")

// 坐标换算（由原图刻度量取）
#let X(yr) = 86.7 + (yr - 1974) * 20.72
#let YL(v) = 496 - (v - 4) * 30.44        // 左轴 4..20
#let YR(v) = 496 - (v - 8) * 48.7         // 右内轴 8..18
#let YP(v) = 496 - v * 162.33             // 右外轴 0..3.0

// 海草覆盖区上边界（原图逐点量取：x, y）
#let gtop = (
  (252, 462), (262, 457), (272, 454), (282, 452), (292, 450), (302, 446),
  (312, 444), (322, 442), (332, 439), (342, 436), (352, 434), (362, 431),
  (372, 428), (382, 422), (392, 414), (402, 405), (412, 397), (422, 390),
  (432, 385), (442, 383), (452, 385), (462, 377), (472, 374), (482, 371),
  (492, 367), (502, 364), (512, 361), (522, 360), (532, 367), (542, 357),
  (552, 363), (562, 379), (572, 375), (582, 382), (592, 389), (602, 397),
  (612, 392), (622, 385), (632, 380), (642, 375), (652, 370), (662, 368),
  (672, 365), (682, 361), (692, 358), (702, 355), (712, 354), (722, 346),
  (732, 339), (742, 333), (752, 327), (762, 321), (772, 314), (782, 307),
  (792, 301), (802, 284), (812, 269), (822, 254), (832, 242), (842, 229),
  (852, 221), (862, 213), (872, 205), (882, 181), (892, 155), (902, 127),
  (912, 102), (922, 87), (932, 81), (942, 74), (952, 68), (962, 67),
  (972, 73), (982, 77), (992, 82), (1002, 97), (1012, 128), (1022, 158),
  (1032, 188),
)

// 线性插值求海草区上边界 y
#let top-at(x) = {
  let res = 462
  for i in range(gtop.len() - 1) {
    let (x0, y0) = gtop.at(i)
    let (x1, y1) = gtop.at(i + 1)
    if x >= x0 and x <= x1 {
      res = y0 + (y1 - y0) * (x - x0) / (x1 - x0)
    }
  }
  res
}

// 叶绿素-a 数据点（原图像素坐标，1974–2019；整十年份被柱遮挡）
#let dots = (
  (86.7, 269.5), (107.3, 182.1), (128.4, 197.6), (148.7, 144.0),
  (169.5, 254.4), (190.1, 64.6), (211.0, 181.0), (231.4, 135.2),
  (252.3, 55.7), (273.3, 83.7), (293.9, 351.4), (314.6, 250.3),
  (335.5, 320.1), (356.0, 347.0), (376.6, 372.4), (397.5, 336.2),
  (418.2, 356.0), (438.6, 359.9), (459.6, 393.4), (480.5, 407.8), (501.4, 278.7),
  (521.5, 275.5), (542.3, 434.2), (563.2, 367.5), (583.9, 237.9),
  (604.6, 390.3), (625.4, 392.0), (646.6, 380.5), (666.6, 378.2), (687.9, 349.1),
  (708.5, 350.0), (728.7, 349.3), (750.0, 419.8), (769.9, 423.0),
  (791.3, 393.8), (811.8, 331.8), (832.6, 332.0), (853.0, 352.3), (874.2, 369.1),
  (894.8, 371.6), (915.8, 380.0), (935.8, 377.1), (957.1, 396.4),
  (977.7, 401.9), (998.1, 353.2), (1019.3, 386.9),
)

#context canvas({
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)

  // ---------- 绿色海草覆盖区 ----------
  let poly = ()
  for p in gtop { poly.push(P(p.at(0), p.at(1))) }
  poly.push(P(1032, 496))
  poly.push(P(252, 496))
  draw.line(..poly, close: true, fill: c-green, stroke: none)
  // 斜纹阴影（仅在多边形内部绘制细白斜线）
  let k = -560
  while k < 1040 {
    let seg = ()
    let inside = false
    for i in range(0, 248) {
      let y = 248 + i
      let x = y + k
      let ok = x >= 252 and x <= 1032 and y >= top-at(x) and y <= 496
      if ok {
        if not inside {
          seg = (P(x, y),)
          inside = true
        } else {
          seg.push(P(x, y))
        }
      } else if inside {
        if seg.len() > 1 { draw.line(..seg, stroke: (paint: rgb("#a8e0ac"), thickness: 0.55pt)) }
        seg = ()
        inside = false
      }
    }
    if inside and seg.len() > 1 {
      draw.line(..seg, stroke: (paint: rgb("#a8e0ac"), thickness: 0.55pt))
    }
    k += 9
  }

  // ---------- 灰色柱（流域种群估计） ----------
  for b in ((204, 251), (411, 191), (619, 144), (825, 95), (1033, 41)) {
    draw.rect(P(b.at(0), b.at(1)), P(b.at(0) + 14, 496), fill: c-gray,
      stroke: (paint: c-gray-edge, thickness: 1.0pt))
  }

  // ---------- 坐标框 ----------
  draw.line(P(66, 9), P(66, 496), stroke: (paint: c-ink, thickness: 1.2pt))
  draw.line(P(66, 496), P(1060, 496), stroke: (paint: c-ink, thickness: 1.2pt))
  draw.line(P(1060, 9), P(1060, 496), stroke: (paint: c-ink, thickness: 1.2pt))
  draw.line(P(66, 9), P(1060, 9), stroke: (paint: c-ink, thickness: 1.2pt))
  // 右外轴
  draw.line(P(1120, 9), P(1120, 496), stroke: (paint: c-ink, thickness: 1.2pt))

  // ---------- 左轴刻度与标签（4–20） ----------
  for i in range(9) {
    let v = 4 + i * 2
    let yy = YL(v)
    draw.line(P(58, yy), P(66, yy), stroke: (paint: c-ink, thickness: 1.1pt))
    draw.content(P(52, yy), anchor: "east", text(size: 8pt)[#v])
  }
  // ---------- 右内轴刻度与标签（8–18） ----------
  for i in range(6) {
    let v = 8 + i * 2
    let yy = YR(v)
    draw.line(P(1060, yy), P(1066, yy), stroke: (paint: c-ink, thickness: 1.1pt))
    draw.content(P(1070, yy), anchor: "west", text(size: 7pt)[#v])
  }
  // ---------- 右外轴刻度与标签（0.0–3.0） ----------
  for i in range(7) {
    let v = i * 0.5
    let yy = YP(v)
    draw.line(P(1112, yy), P(1120, yy), stroke: (paint: c-ink, thickness: 1.1pt))
    draw.content(P(1125, yy), anchor: "west", text(size: 6.6pt)[#v])
  }

  // ---------- x 轴刻度与标签 ----------
  for i in range(48) {
    let yr = 1973 + i
    let xx = X(yr)
    if xx >= 70 and xx <= 1060 {
      let major = calc.rem(yr, 5) == 0
      draw.line(P(xx, 496), P(xx, if major { 508 } else { 503 }),
        stroke: (paint: c-ink, thickness: if major { 1.1pt } else { 0.7pt }))
      if major {
        draw.content(P(xx, 522), anchor: "center", text(size: 8pt)[#yr])
      }
    }
  }
  // 轴标题
  draw.content(P(560, 544), anchor: "center", text(size: 9.5pt)[年])
  draw.content(P(16, 252), anchor: "center",
    text(size: 7.2pt, rotate(-90deg, reflow: true)[坦帕湾平均叶绿素-a浓度 (μg/L)]))
  draw.content(P(1102, 252), anchor: "center",
    text(size: 5.8pt, rotate(-90deg, reflow: true)[海草覆盖率（×1000 公顷）]))
  draw.content(P(1162, 252), anchor: "center",
    text(size: 6.2pt, rotate(-90deg, reflow: true)[坦帕湾种群（百万）]))

  // ---------- 叶绿素-a 折线与数据点 ----------
  // 按 x 排序后连线（dots 已按 x 递增排列）
  for i in range(dots.len() - 1) {
    draw.line(P(dots.at(i).at(0), dots.at(i).at(1)),
      P(dots.at(i + 1).at(0), dots.at(i + 1).at(1)),
      stroke: (paint: c-ink, thickness: 1.5pt))
  }
  for d in dots {
    draw.circle(P(d.at(0), d.at(1)), radius: L(4.4), fill: c-ink, stroke: none)
  }

  // ---------- 图例 ----------
  draw.rect(P(330, 31), P(676, 135), fill: white, stroke: (paint: c-ink, thickness: 1.0pt))
  // 海草覆盖率
  draw.rect(P(346, 39), P(402, 60), fill: c-green, stroke: none)
  draw.content(P(420, 50), anchor: "west", text(size: 8.5pt)[海草覆盖率(公顷)])
  // 叶绿素-a
  draw.line(P(346, 76), P(402, 76), stroke: (paint: c-ink, thickness: 1.5pt))
  draw.circle(P(374, 76), radius: L(4.4), fill: c-ink, stroke: none)
  draw.content(P(420, 76), anchor: "west", text(size: 8.5pt)[叶绿素-a (ug/L)])
  // 种群
  draw.rect(P(346, 99), P(402, 120), fill: c-gray, stroke: (paint: c-gray-edge, thickness: 1.0pt))
  draw.content(P(420, 109), anchor: "west", text(size: 8.5pt)[种群])
})
