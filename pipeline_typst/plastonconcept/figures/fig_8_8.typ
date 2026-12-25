// =====================================================================
// 图 8.8 —— 四种温度下临界 pop-in 载荷 Pc 的频率分布直方图与拟合曲线
// 原图：figures/fig_8_8.png（673×571）
// 0C（白）、3C（浅灰）、30C（深灰）、120C（黑）；右上图例，三个碳原子分布示意框。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_p2r2.typ": p2-kit

#let W = 673
#let H = 571
#let wcm = 11.5
#let (u, P, ln, rect, circ, ell, txt, arrow, marker, err) = p2-kit(W, H, wcm: wcm)

// 坐标映射：x 103–589（0–2400 µN），y 476（0）–18（100 %）
#let px(v) = 103 + v / 2400 * 486
#let py(v) = 476 - v / 100 * 458

#let c0 = rgb("#bcbcbc")
#let c3 = rgb("#9e9e9e")
#let c30 = rgb("#444444")
#let cred = rgb("#111111")

// ---- 直方图各柱高度（%，按原图逐柱量取；列顺序 0C, 3C, 30C, 120C） ----
#let bars = (
  (300, (88.0, 78.0, 52.0, 51.0)),
  (600, (5.5, 17.0, 17.5, 3.2)),
  (900, (2.0, 4.5, 16.0, 2.5)),
  (1200, (0.8, 0.8, 9.0, 12.8)),
  (1500, (0.6, 3.5, 4.0, 16.0)),
  (1800, (0.4, 0.5, 0.8, 10.5)),
  (2100, (0.2, 0.4, 0.6, 1.8)),
  (2400, (0.2, 0.3, 0.8, 0.5)),
)

// ---- 四条虚线拟合分布（Pc, 频率 %） ----
#let fit0 = ((0, 0), (90, 20), (170, 58), (230, 84), (275, 88), (310, 82), (360, 55), (430, 25), (500, 10), (600, 5), (900, 0))
#let fit3 = ((0, 0), (100, 15), (180, 42), (250, 65), (290, 77), (330, 72), (390, 45), (460, 20), (520, 12), (600, 15), (700, 16), (850, 10), (1000, 3), (1200, 0))
#let fit30 = ((0, 0), (100, 18), (180, 38), (240, 48), (300, 52), (360, 49), (450, 32), (560, 18), (700, 8), (800, 12), (900, 15), (1000, 16), (1100, 14), (1250, 9), (1450, 4), (1650, 1), (1800, 0))
#let fit120 = ((0, 0), (90, 18), (160, 36), (230, 47), (300, 51), (380, 48), (480, 35), (600, 20), (700, 12), (800, 7), (900, 6), (1050, 10), (1200, 14), (1400, 16), (1550, 15), (1750, 12), (1950, 6), (2100, 2), (2250, 1), (2400, 0))

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 9.5pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 水平网格线 ----------------
  for i in range(0, 10) {
    let y = py(i * 10)
    draw.line(P(103, y), P(589, y), stroke: rgb("#b8b8b8") + 0.9pt)
  }

  // ---------------- 坐标轴与刻度 ----------------
  draw.line(P(103, 18), P(103, 476), stroke: rgb("#555555") + 1.3pt)
  draw.line(P(103, 476), P(589, 476), stroke: rgb("#555555") + 1.3pt)
  for i in range(0, 9) {
    draw.line(P(px(i * 300), 476), P(px(i * 300), 485), stroke: black + 1.2pt)
    txt(px(i * 300), 510, str(i * 300), size: 11pt, weight: "bold")
  }
  // x 轴小刻度（100 µN）
  for i in range(1, 24) {
    if calc.rem(i, 3) != 0 {
      draw.line(P(px(i * 100), 476), P(px(i * 100), 481), stroke: black + 0.9pt)
    }
  }
  for i in range(0, 11) {
    let y = py(i * 10)
    draw.line(P(103, y), P(111, y), stroke: black + 1.2pt)
    txt(93, y, str(i * 10), size: 11pt, weight: "bold", anchor: "east")
  }

  // ---------------- 轴标题（粗体） ----------------
  txt(25, 247, [频率 / %], size: 11pt, weight: "bold", rot: -90deg)
  txt(346, 548, [临界弹出载荷，$P_c$ / µN], size: 11pt, weight: "bold")

  // ---------------- 拟合曲线（虚线） ----------------
  let dash0 = (paint: c0, thickness: 1.7pt, dash: (array: (5pt, 3pt)))
  let dash3 = (paint: c3, thickness: 1.8pt, dash: (array: (8pt, 4pt)))
  let dash30 = (paint: c30, thickness: 1.8pt, dash: (array: (5pt, 3pt)))
  let dash120 = (paint: cred, thickness: 1.8pt, dash: (array: (3pt, 2pt)))
  ln(fit0.map(p => (px(p.at(0)), py(p.at(1)))), stroke: dash0)
  ln(fit3.map(p => (px(p.at(0)), py(p.at(1)))), stroke: dash3)
  ln(fit30.map(p => (px(p.at(0)), py(p.at(1)))), stroke: dash30)
  ln(fit120.map(p => (px(p.at(0)), py(p.at(1)))), stroke: dash120)

  // ---------------- 直方图柱 ----------------
  let fills = (white, rgb("#b0b0b0"), rgb("#555555"), rgb("#1a1a1a"))
  let bw = 10.8
  for (bin, hs) in bars {
    for k in range(0, 4) {
      let h = hs.at(k)
      if h > 0.1 {
        let x0 = px(bin) - 8 + k * bw
        let x1 = x0 + bw
        let ytop = py(h)
        draw.rect(P(x0, ytop), P(x1, 476), fill: fills.at(k), stroke: black + 0.8pt)
      }
    }
  }

  // ---------------- 三个碳原子分布示意框 ----------------
  // 框 1（顶部）：稀疏 3 个碳原子 + “Carbon atom”
  rect(229, 31, 358, 160, fill: white, stroke: black + 0.9pt)
  for (dx, dy) in ((251, 51), (332, 73), (252, 100)) {
    marker("circle", dx, dy, r: 4.0, fill: black, stroke: black + 0.5pt)
  }
  txt(294, 142, [碳原子], size: 9pt)
  arrow((229, 88), (213, 107), stroke: black + 1.0pt, head: 10, wing: 4.5)

  // 框 2（中部）：12 个碳原子
  rect(240, 203, 370, 334, fill: white, stroke: black + 0.9pt)
  let dots2 = (
    (268, 216), (340, 220), (266, 268), (318, 260), (360, 265), (286, 283),
    (316, 287), (348, 292), (270, 302), (298, 310), (335, 305), (275, 322),
  )
  for (dx, dy) in dots2 {
    marker("circle", dx, dy, r: 4.0, fill: black, stroke: black + 0.5pt)
  }
  arrow((307, 334), (309, 393), stroke: black + 1.0pt, head: 11, wing: 5)

  // 框 3（右下）：密集团簇（约 28 个碳原子）
  rect(492, 253, 623, 383, fill: white, stroke: black + 0.9pt)
  let dots3 = (
    (518, 281), (596, 280), (516, 318), (590, 318), (544, 330), (560, 315),
    (519, 345), (537, 356), (556, 348), (578, 340), (594, 345), (606, 337),
    (510, 361), (526, 366), (541, 372), (558, 364), (572, 360), (590, 361),
    (603, 355), (580, 370), (570, 378), (588, 376), (597, 370), (605, 365),
    (583, 343), (566, 372), (550, 360), (530, 355),
  )
  for (dx, dy) in dots3 {
    marker("circle", dx, dy, r: 3.6, fill: black, stroke: black + 0.4pt)
  }
  arrow((492, 379), (462, 391), stroke: black + 1.0pt, head: 11, wing: 5)

  // ---------------- 右上图例 ----------------
  let leg = (
    (27, c0, dash0, white, "0C"),
    (80, c3, dash3, rgb("#b0b0b0"), "3C"),
    (132, c30, dash30, rgb("#555555"), "30C"),
    (185, cred, dash120, rgb("#1a1a1a"), "120C"),
  )
  for (ly, col, dash, fill, label) in leg {
    draw.line(P(503, ly), P(559, ly), stroke: dash)
    draw.rect(P(582, ly - 8), P(600, ly + 8), fill: fill, stroke: black + 0.9pt)
    txt(610, ly, label, size: 12pt, anchor: "west")
  }
})
