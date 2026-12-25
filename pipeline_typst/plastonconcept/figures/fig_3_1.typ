// =====================================================================
// 图 3.1 —— 纳米晶金属的 Hall–Petch 行为、反 Hall–Petch 与微观机制
// 原图：figures/fig_3_1.png（707×825）
// (a) 100/300/500 K 下应力与 d^-1/2 的 Hall–Petch 关系及拟合直线；
// (b) case-1 / case-2 两种边界条件下的强度–晶粒尺寸关系（带误差棒）；
// (c) 位错（dislocations）TEM 形貌（灰阶示意）；(d) HAADF 原子像（灰阶示意）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 707
#let H = 825
#let wcm = 12.0
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman",), size: 5.0pt, lang: "en")

#let c-ink = rgb("#222222")

// ---- 面板 (a) 坐标 ----
#let AX(e) = 60 + (e - 0.1) / 0.4 * 322
#let AY(s) = 300 - (s - 1.2) / 1.2 * 262
// ---- 面板 (b) 坐标 ----
#let BX(e) = 420 + (e - 0.1) / 0.4 * 280
#let BY(s) = 300 - (s - 1.4) / 0.5 * 262

#let four-pane-title(x, y, s) = txt(x, y, s, size: 6.6pt)

#let axis-ticks-x(X, x0, x1, ytop, ybot, n: 5, step: 0.1, top: ((80, "80"), (40, "40"), (20, "20"), (10, "10"), (5, "5"))) = {
  for k in range(0, n) {
    let xx = X((k + 1) * step)
    draw.line(P(xx, ybot), P(xx, ybot + 7), stroke: black + 1.0pt)
    draw.line(P(xx, ytop), P(xx, ytop - 7), stroke: black + 1.0pt)
    txt(xx, ybot + 19, str(calc.round((k + 1) * step, digits: 1)), size: 4.7pt)
  }
  // 顶轴晶粒尺寸 d(nm) 刻度（按 d 的实际位置 e=d^{-1/2} 绘制）
  for (d, lab) in top {
    let xx = X(1 / calc.sqrt(d))
    draw.line(P(xx, ytop), P(xx, ytop - 7), stroke: black + 1.0pt)
    txt(xx, ytop - 18, lab, size: 4.4pt)
  }
}

// 误差棒点
#let dot-err(X, Y, x, y, e, filled: true, tri: false) = {
  let cx = X(x)
  let cy = Y(y)
  let e1 = Y(y + e)
  let e2 = Y(y - e)
  draw.line(P(cx, e1), P(cx, e2), stroke: black + 0.8pt)
  draw.line(P(cx - 5, e1), P(cx + 5, e1), stroke: black + 0.8pt)
  draw.line(P(cx - 5, e2), P(cx + 5, e2), stroke: black + 0.8pt)
  if tri {
    ln(((cx, cy - 4.2), (cx - 4.4, cy + 3.8), (cx + 4.4, cy + 3.8)), close: true, fill: white, stroke: black + 1.0pt)
  } else if filled {
    circ(cx, cy, 4.1, fill: c-ink, stroke: none)
  } else {
    circ(cx, cy, 4.1, fill: white, stroke: c-ink + 1.0pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // =================== (a) 面板 ===================
  four-pane-title(10, 22, [(a)])
  rect(60, 38, 382, 300, fill: none, stroke: black + 1.2pt)
  axis-ticks-x(AX, 60, 382, 38, 300)
  txt(221, 20, [晶粒尺寸 $d$（nm）], size: 5.5pt)
  for (k, lab) in ((0, "1.2"), (1, "1.4"), (2, "1.6"), (3, "1.8"), (4, "2.0"), (5, "2.2"), (6, "2.4")) {
    let yy = AY(1.2 + k * 0.2)
    draw.line(P(60, yy), P(67, yy), stroke: black + 1.0pt)
    txt(55, yy, lab, size: 4.7pt, anchor: "east")
  }
  txt(24, 169, [应力（GPa）], size: 5.5pt, rot: -90deg)
  txt(221, 326, [$d^(-1/2)$ (nm#super[−1/2])], size: 5.5pt)

  // 100 K：空心圆 + 拟合线
  draw.line(P(AX(0.11), AY(2.14)), P(AX(0.46), AY(1.985)), stroke: c-ink + 1.2pt)
  for p in ((0.12, 2.10), (0.135, 2.17), (0.15, 2.135), (0.165, 2.185), (0.18, 2.16),
            (0.20, 2.155), (0.225, 2.19), (0.26, 2.13), (0.32, 2.045), (0.46, 2.01)) {
    circ(AX(p.at(0)), AY(p.at(1)), 4.0, fill: white, stroke: c-ink + 1.1pt)
  }
  // 300 K：实心方块 + 拟合线
  draw.line(P(AX(0.11), AY(1.86)), P(AX(0.46), AY(1.60)), stroke: c-ink + 1.2pt)
  for p in ((0.12, 1.82), (0.13, 1.74), (0.14, 1.82), (0.15, 1.79), (0.16, 1.845),
            (0.175, 1.80), (0.20, 1.80), (0.225, 1.845), (0.26, 1.755), (0.32, 1.765), (0.46, 1.615)) {
    rect(AX(p.at(0)) - 3.6, AY(p.at(1)) - 3.6, AX(p.at(0)) + 3.6, AY(p.at(1)) + 3.6, fill: c-ink, stroke: none)
  }
  // 500 K：空心三角 + 拟合线
  draw.line(P(AX(0.11), AY(1.56)), P(AX(0.46), AY(1.235)), stroke: c-ink + 1.2pt)
  for p in ((0.12, 1.53), (0.13, 1.47), (0.14, 1.53), (0.15, 1.50), (0.16, 1.535),
            (0.175, 1.49), (0.20, 1.48), (0.225, 1.52), (0.26, 1.44), (0.32, 1.44), (0.46, 1.245)) {
    let cx = AX(p.at(0))
    let cy = AY(p.at(1))
    ln(((cx, cy - 4.2), (cx - 4.4, cy + 3.8), (cx + 4.4, cy + 3.8)), close: true, fill: white, stroke: c-ink + 1.1pt)
  }
  // 曲线标注与公式
  txt(184, 104, [$sigma_100^"HP"$], size: 4.7pt)
  txt(236, 167, [$sigma_300^"HP"$], size: 4.7pt)
  txt(288, 271, [$sigma_500^"HP"$], size: 4.7pt)
  txt(182, 188, [$sigma_100^"HP" = sigma_(0,100)^"HP" + k_100^"HP" d^(-1/2)$], size: 4.4pt)
  txt(135, 293, [$sigma_500^"HP" = sigma_(0,500)^"HP" + k_500^"HP" d^(-1/2)$], size: 4.4pt)

  // =================== (b) 面板 ===================
  four-pane-title(404, 22, [(b)])
  rect(420, 38, 700, 300, fill: none, stroke: black + 1.2pt)
  axis-ticks-x(BX, 420, 700, 38, 300, top: ((100, "100"), (40, "40"), (20, "20"), (10, "10"), (5, "5")))
  txt(560, 20, [晶粒尺寸 $d$（nm）], size: 5.5pt)
  for (k, lab) in ((0, "1.4"), (1, "1.5"), (2, "1.6"), (3, "1.7"), (4, "1.8"), (5, "1.9"), (6, "2.0")) {
    let yy = BY(1.4 + k * 0.1)
    draw.line(P(420, yy), P(427, yy), stroke: black + 1.0pt)
    txt(415, yy, lab, size: 4.7pt, anchor: "east")
  }
  txt(390, 169, [应力（GPa）], size: 5.5pt, rot: -90deg)
  txt(560, 326, [$d^(-1/2)$ (nm#super[−1/2])], size: 5.5pt)

  // case-1：实心圆 + 误差棒
  for p in ((0.128, 1.795, 0.03), (0.138, 1.84, 0.035), (0.145, 1.80, 0.03), (0.152, 1.895, 0.035),
            (0.16, 1.93, 0.035), (0.172, 1.935, 0.04), (0.182, 1.88, 0.04), (0.20, 1.895, 0.04),
            (0.245, 1.845, 0.035), (0.315, 1.765, 0.035), (0.445, 1.635, 0.03)) {
    dot-err(BX, BY, p.at(0), p.at(1), p.at(2), filled: true)
  }
  // case-2：空心三角 + 误差棒
  for p in ((0.13, 1.72, 0.04), (0.14, 1.79, 0.04), (0.15, 1.795, 0.04), (0.16, 1.80, 0.035),
            (0.19, 1.80, 0.035), (0.21, 1.79, 0.035), (0.235, 1.715, 0.035), (0.315, 1.635, 0.03),
            (0.445, 1.525, 0.03)) {
    dot-err(BX, BY, p.at(0), p.at(1), p.at(2), tri: true)
  }
  // 图例
  txt(646, 60, [情况 1], size: 5.0pt, anchor: "east")
  draw.line(P(650, 60), P(680, 60), stroke: c-ink + 1.0pt)
  circ(665, 60, 4.0, fill: c-ink, stroke: none)
  txt(646, 78, [情况 2], size: 5.0pt, anchor: "east")
  draw.line(P(650, 78), P(680, 78), stroke: c-ink + 1.0pt)
  ln(((665, 74), (660, 82), (670, 82)), close: true, fill: white, stroke: c-ink + 1.0pt)

  // =================== (c) 位错 TEM 像（灰阶示意） ===================
  rect(18, 365, 358, 808, fill: rgb("#bcbcbc"), stroke: black + 1.0pt)
  // 多个明暗晶粒/衬度块
  ln(((40, 380), (150, 372), (210, 420), (170, 500), (60, 490)), close: true, fill: rgb("#c8c8c8"), stroke: none)
  ln(((200, 372), (345, 430), (350, 560), (240, 540), (205, 470)), close: true, fill: rgb("#d2d2d2"), stroke: none)
  ln(((25, 520), (110, 500), (175, 600), (140, 760), (30, 730)), close: true, fill: rgb("#b0b0b0"), stroke: none)
  ln(((180, 560), (320, 540), (350, 700), (250, 790), (160, 710)), close: true, fill: rgb("#c4c4c4"), stroke: none)
  // 位错线（沿滑移带的大量细斜线）
  for i in range(0, 16) {
    let y0 = 390 + i * 4.5
    draw.line(P(75 + i * 3, y0), P(255 + i * 5, y0 + 95), stroke: rgb("#8a8a8a") + 0.7pt)
  }
  for i in range(0, 12) {
    let y0 = 620 + i * 4.8
    draw.line(P(60 + i * 5, y0), P(110 + i * 8, y0 - 60), stroke: rgb("#7e7e7e") + 0.7pt)
  }
  // 晶界暗线
  ln(((20, 470), (80, 520), (130, 505), (170, 560), (150, 650), (60, 690), (20, 700)), stroke: rgb("#555555") + 1.6pt)
  draw.line(..((180, 560), (230, 590), (300, 610), (355, 590)).map(p => P(p.at(0), p.at(1))), stroke: rgb("#555555") + 1.4pt)
  // 标注框与箭头
  rect(82, 520, 186, 546, fill: white, stroke: rgb("#888888") + 0.7pt)
  txt(134, 533, [位错], size: 6.1pt)
  arrow((150, 548), (182, 582), stroke: white + 2.2pt, fill: white, head: 12, wing: 5)
  arrow((228, 588), (272, 628), stroke: white + 2.2pt, fill: white, head: 12, wing: 5)
  // 比例尺
  draw.line(P(232, 790), P(346, 790), stroke: black + 2.2pt)
  draw.line(P(232, 782), P(232, 798), stroke: black + 2.2pt)
  draw.line(P(346, 782), P(346, 798), stroke: black + 2.2pt)
  txt(289, 776, [20 nm], size: 6.1pt)
  four-pane-title(24, 380, [(c)])

  // =================== (d) HAADF 原子像（灰阶示意） ===================
  rect(365, 365, 700, 808, fill: rgb("#2b2b2b"), stroke: black + 1.0pt)
  // 若干亮原子柱团簇（六角点阵小块）
  let cluster(cx, cy, cols, rows, tilt: 0deg, r: 2.4) = {
    for j in range(0, rows) {
      for i in range(0, cols) {
        let x = cx + (i - cols / 2) * 6.2 + (if calc.rem(j, 2) == 1 { 3.1 } else { 0 })
        let y = cy + (j - rows / 2) * 5.4
        circ(x, y, r, fill: rgb("#d8d8d8"), stroke: none)
      }
    }
  }
  cluster(415, 410, 12, 8)
  cluster(500, 395, 13, 7)
  cluster(600, 430, 12, 9)
  cluster(445, 500, 11, 8)
  cluster(545, 485, 14, 8)
  cluster(635, 535, 9, 8)
  cluster(405, 590, 10, 7)
  cluster(505, 585, 12, 8)
  cluster(600, 620, 11, 8)
  cluster(450, 690, 13, 8)
  cluster(560, 700, 12, 9)
  cluster(650, 710, 8, 8)
  cluster(410, 770, 10, 6)
  cluster(510, 780, 13, 7)
  cluster(610, 780, 10, 7)
  // 黑晶界勾缝（暗色宽线）
  for p in (
    ((375, 440), (450, 455)), ((450, 455), (540, 435)), ((540, 435), (640, 470)),
    ((390, 545), (470, 560)), ((470, 560), (560, 540)), ((560, 540), (660, 570)),
    ((380, 650), (470, 660)), ((470, 660), (590, 650)), ((590, 650), (670, 650)),
    ((440, 450), (455, 555)), ((545, 430), (560, 540)), ((640, 470), (650, 570)),
    ((450, 560), (470, 660)), ((560, 545), (590, 650)), ((630, 620), (650, 650)),
  ) {
    draw.line(P(p.at(0).at(0), p.at(0).at(1)), P(p.at(1).at(0), p.at(1).at(1)), stroke: rgb("#1c1c1c") + 5.5pt)
  }
  // 标注圈 A–D 与箭头
  for (lab, x, y, ax, ay, bx, by) in (
    ("A", 428, 628, 445, 615, 462, 590),
    ("B", 608, 594, 610, 580, 588, 548),
    ("C", 646, 704, 640, 690, 612, 662),
    ("D", 440, 688, 452, 674, 478, 650),
  ) {
    circ(x, y, 15, fill: white, stroke: rgb("#888888") + 1.0pt)
    txt(x, y, lab, size: 7.2pt, weight: "bold")
    arrow((ax, ay), (bx, by), stroke: white + 2.0pt, fill: white, head: 14, wing: 5.5)
  }
  // 比例尺 5 nm
  draw.line(P(585, 790), P(690, 790), stroke: black + 2.4pt)
  draw.line(P(585, 782), P(585, 798), stroke: black + 2.4pt)
  draw.line(P(690, 782), P(690, 798), stroke: black + 2.4pt)
  txt(638, 776, [5 nm], size: 6.1pt)
  four-pane-title(372, 380, [(d)])
})
