// =====================================================================
// 图 1.6 —— 由热含量变化引起的水的相变（专栏 1.3）
// 原图：figures/fig1.6.jpg（555×475 px）
// 加热曲线：固态升温 → 熔化平台（0 ℃）→ 液态升温 → 汽化平台（100 ℃）
//           → 气态升温；右侧标出固态/液态/气态区间与 T 温度轴。
// 全部用 CeTZ 手绘，坐标取原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12                      // 图宽（cm）
#let px-w = 555                  // 原图像素宽
#let px-h = 475                  // 原图像素高
#let u = W / px-w                 // 1 px 折合 cm
#let P(x, y) = (x * u, -y * u)   // 原图像素坐标 → CeTZ 坐标

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

// 颜色
#let c-red = rgb("#c0392b")      // 加热曲线
#let c-axis = rgb("#222222")     // 坐标轴
#let c-ink = rgb("#222222")      // 文字/标注
#let c-blue = rgb("#1f5fa8")     // 气态 Gas 标注

// 时间-温度坐标换算（由原图刻度量取）
#let x0 = 50                      // 0 卡路里处 x
#let px-cal = 0.488               // 每卡路里像素数
#let y0 = 327                      // 0 ℃ 处 y
#let px-c = 2.185                 // 每摄氏度像素数
#let X(cal) = x0 + cal * px-cal
#let Y(t) = y0 - t * px-c

// 标注文字辅助
#let lab(x, y, s, sz: 10pt, fill: c-ink, anchor: "center") = {
  draw.content(P(x, y), anchor: anchor, text(size: sz, fill: fill, s))
}

// 双箭头尺寸线
#let dim(x1, x2, y, sz: 1.1pt) = {
  draw.line(P(x1, y), P(x2, y), stroke: (paint: c-ink, thickness: sz),
    mark: (start: "stealth", end: "stealth"))
}

// 竖直端线
#let vbar(x, y1, y2) = draw.line(P(x, y1), P(x, y2), stroke: (paint: c-ink, thickness: 1.0pt))

#context canvas({
  // 白色满幅底板，固定 bbox
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)

  // ---------- 坐标轴与刻度 ----------
  draw.line(P(50, 24), P(50, 425), stroke: (paint: c-axis, thickness: 1.3pt))
  draw.line(P(50, 425), P(492, 425), stroke: (paint: c-axis, thickness: 1.3pt))
  // y 轴刻度（-40 ~ 120 ℃，步长 20）
  for t in (-40, -20, 0, 20, 40, 60, 80, 100, 120) {
    let yy = Y(t)
    draw.line(P(50, yy), P(58, yy), stroke: (paint: c-axis, thickness: 1.2pt))
    lab(43, yy, str(t), sz: 10pt, anchor: "east")
  }
  // x 轴刻度（0, 20, 100, 200, 400, 600, 800 卡路里）
  for c in (0, 20, 100, 200, 400, 600, 800) {
    let xx = X(c)
    draw.line(P(xx, 425), P(xx, 417), stroke: (paint: c-axis, thickness: 1.2pt))
    lab(xx, 443, str(c), sz: 10pt)
  }
  // 轴标题
  lab(30, 10, "温度", sz: 11pt)
  lab(22, 30, "°C", sz: 11pt)
  lab(272, 461, "卡路里", sz: 11pt)

  // ---------- 加热曲线 ----------
  // 固态升温：-40 ℃ → 0 ℃（约 15 卡）→ 熔化平台（0 ℃，至约 100 卡）
  // → 液态升温至 100 ℃（约 200 卡）→ 汽化平台至约 740 卡 → 气态升温
  let pts = (
    (X(8), 414),           // 起点：-40 ℃
    (X(14), 336),          // 熔化开始（y=336 ≈ 0 ℃ 平台）
    (X(96), 336),          // 熔化结束
    (X(203), 110),         // 液态升温至 100 ℃
    (X(748), 110),         // 汽化结束
    (X(798), 61),          // 气态升温段终点（约 122 ℃）
  )
  // 用折线连接（各段为直线，与原图一致）
  for i in range(pts.len() - 1) {
    draw.line(P(pts.at(i).at(0), pts.at(i).at(1)), P(pts.at(i + 1).at(0), pts.at(i + 1).at(1)),
      stroke: (paint: c-red, thickness: 1.4pt))
  }

  // ---------- 熔化潜热标注（80 卡路里） ----------
  vbar(60, 385, 425)
  vbar(99, 385, 425)
  dim(61, 98, 405, sz: 1.0pt)
  // 指向熔化段的弧形箭头（自右上方弯向左下方）
  draw.line(
    P(180, 360), P(150, 361), P(120, 366), P(95, 376), P(78, 388), P(68, 398),
    stroke: (paint: c-ink, thickness: 1.1pt), mark: (end: "stealth"),
  )
  lab(262, 336, "-熔化潜热", sz: 11pt)
  lab(262, 359, "(80卡路里)", sz: 8pt)

  // ---------- 汽化潜热标注（540 卡路里） ----------
  vbar(149, 110, 151)
  vbar(417, 110, 147)
  dim(151, 415, 131, sz: 1.1pt)
  lab(283, 153, "汽化潜热", sz: 11pt)
  lab(283, 174, "(540卡路里)", sz: 8pt)

  // ---------- 右侧相态括号 ----------
  let bx = 522
  let cap(x1, x2, y) = draw.line(P(x1, y), P(x2, y), stroke: (paint: c-ink, thickness: 1.1pt))
  // 顶部 T 端帽与底部端帽
  cap(508, 536, 57)
  cap(508, 536, 425)
  // 双横线分隔固态/液态（110–119）与液态/气态（336–345）
  cap(508, 536, 110)
  cap(508, 536, 119)
  cap(508, 536, 336)
  cap(508, 536, 345)
  // 竖线分段，避开三段文字
  for (ya, yb) in ((57, 70), (104, 214), (254, 364), (402, 425)) {
    draw.line(P(bx, ya), P(bx, yb), stroke: (paint: c-ink, thickness: 1.1pt))
  }
  lab(bx, 88, "Gas", sz: 10pt, fill: c-blue)
  lab(bx, 234, "液体", sz: 10pt)
  lab(535, 383, "坚硬的", sz: 10pt)
})
