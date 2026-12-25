// =====================================================================
// 图 5.12 —— 单径迹作用（线性）与双径迹作用（非线性）的放射损伤机制
// 原图：pipeline_typst/radiobiology/figures/fig_5.12.png（934×610 px）
// 左侧：X 射线照射癌细胞；右侧放大图：单径迹与双径迹击中染色体，
// 下方为效应比例（Proportion of full effect）对每次分次剂量的曲线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 934
#set page(width: W * 1cm, height: 610 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-purp = rgb(150, 80, 170)
#let c-lpurp = rgb(195, 160, 210)
#let c-blue = rgb(40, 95, 175)

// 电子（深灰圆 + E-）
#let electron(x, y) = {
  draw.circle(P(x, y), radius: 12 * u, fill: rgb(80, 80, 80), stroke: none)
  draw.content(P(x, y), text(size: 8pt, fill: white)[E-], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(934, 610), fill: white, stroke: none)

  // ================= 左侧：X 射线与癌细胞 =================
  // 辐射标志（黄圆 + 黑三叶）
  draw.circle(P(55, 345), radius: 44 * u, fill: rgb(250, 205, 40), stroke: black + 2pt)
  draw.circle(P(55, 345), radius: 11 * u, fill: black, stroke: none)
  for a in (30deg, 150deg, 270deg) {
    // 三个扇叶
    let pts = ()
    for i in range(7) {
      let aa = a + (i - 3) * 9deg
      pts.push(P(55 + 32 * calc.cos(aa), 345 + 32 * calc.sin(aa)))
    }
    for i in range(7) {
      let aa = a + (3 - i) * 9deg
      pts.push(P(55 + 15 * calc.cos(aa), 345 + 15 * calc.sin(aa)))
    }
    draw.line(..pts, fill: black, stroke: none, close: true)
  }
  draw.content(P(52, 465), text(size: 13pt)[X 射线], anchor: "center")

  // 橙色闪电（X 射线束）
  draw.line(P(125, 335), P(170, 348), P(150, 358), P(195, 368), P(172, 378), P(215, 388),
    fill: rgb(240, 140, 40), stroke: rgb(220, 110, 20) + 1pt, close: true)

  // 癌细胞（不规则蓝色细胞 + 细胞核）
  for (dx, dy, r) in ((0, 0, 50), (-30, -22, 26), (28, -26, 24), (-32, 20, 26), (30, 26, 26),
    (0, -40, 22), (2, 40, 22), (44, 0, 20), (-44, 4, 20)) {
    draw.circle(P(255 + dx, 330 + dy), radius: r * u, fill: rgb(145, 195, 225), stroke: none)
  }
  draw.circle(P(255, 330), radius: 30 * u, fill: rgb(110, 165, 205), stroke: rgb(80, 130, 175) + 1.5pt)
  draw.content(P(240, 468), text(size: 13pt)[癌细胞], anchor: "center")

  // 放大虚线
  draw.line(P(290, 300), P(462, 120), stroke: (paint: black, thickness: 1.4pt, dash: "dotted"))
  draw.line(P(285, 365), P(448, 540), stroke: (paint: black, thickness: 1.4pt, dash: "dotted"))

  // ================= 右侧放大圆 =================
  draw.circle(P(650, 310), radius: 285 * u, fill: white, stroke: black + 2pt)

  // ---------- 单径迹作用 ----------
  draw.content(P(545, 72), text(size: 12pt, weight: "bold")[单径迹作用], anchor: "center")
  // X 形染色体（两染色单体，紫色）
  for s in (-1, 1) {
    draw.line(P(530 + s * 14, 122), P(530 + s * 5, 165), P(530 - s * 14, 238),
      stroke: 11pt + c-purp, line-cap: "round")
  }
  draw.circle(P(530, 165), radius: 9 * u, fill: rgb(220, 210, 230), stroke: none)
  draw.circle(P(518, 165), radius: 7 * u, fill: rgb(220, 210, 230), stroke: none)
  draw.circle(P(542, 165), radius: 7 * u, fill: rgb(220, 210, 230), stroke: none)
  // 电子：左 E- → 箭头；右侧 E-
  electron(458, 210)
  draw.line(P(478, 210), P(518, 210), stroke: 4pt + black)
  draw.line(P(518, 210), P(505, 203), stroke: 4pt + black)
  draw.line(P(518, 210), P(505, 217), stroke: 4pt + black)
  electron(555, 212)

  // ---------- 双径迹作用 ----------
  draw.content(P(740, 72), text(size: 12pt, weight: "bold")[双径迹作用], anchor: "center")
  // 两条分开的染色单体（浅紫）
  for (x, y0, y1) in ((702, 122, 242), (755, 122, 242)) {
    draw.line(P(x, y0), P(x, y1), stroke: 11pt + c-lpurp, line-cap: "round")
    draw.circle(P(x, 165), radius: 9 * u, fill: rgb(170, 140, 190), stroke: none)
  }
  electron(622, 212)
  draw.line(P(642, 212), P(686, 212), stroke: 4pt + black)
  draw.line(P(686, 212), P(673, 205), stroke: 4pt + black)
  draw.line(P(686, 212), P(673, 219), stroke: 4pt + black)
  draw.circle(P(730, 212), radius: 9 * u, fill: rgb(90, 90, 90), stroke: none)
  electron(828, 162)
  draw.line(P(806, 162), P(770, 162), stroke: 4pt + black)
  draw.line(P(770, 162), P(783, 155), stroke: 4pt + black)
  draw.line(P(770, 162), P(783, 169), stroke: 4pt + black)

  // ---------- 曲线图 ----------
  // 坐标轴
  draw.line(P(535, 445), P(535, 272), stroke: 2pt + black)
  draw.line(P(535, 272), P(529, 285), stroke: 2pt + black)
  draw.line(P(535, 272), P(541, 285), stroke: 2pt + black)
  draw.line(P(535, 445), P(775, 445), stroke: 2pt + black)
  draw.line(P(775, 445), P(761, 439), stroke: 2pt + black)
  draw.line(P(775, 445), P(761, 451), stroke: 2pt + black)
  draw.content(P(502, 360), rotate(-90deg, reflow: true, text(size: 11.5pt)[占全部效应的比例]), anchor: "center")
  draw.content(P(660, 468), text(size: 11.5pt)[每次分次剂量], anchor: "center")

  // 蓝色曲线：先线性平台，后非线性陡降
  let pts = ((0, 0), (25, 0.3), (55, 1.2), (95, 4), (135, 11), (165, 23), (190, 45), (210, 80), (222, 120), (230, 165), (234, 170))
  let cp = ()
  for (d, y) in pts {
    cp.push(P(535 + d, 300 + y))
  }
  draw.line(..cp, stroke: 2.4pt + c-blue)
  draw.content(P(560, 315), text(size: 12pt)[线性], anchor: "center")
  draw.content(P(660, 375), rotate(-46deg, reflow: true, text(size: 12pt)[非线性]), anchor: "center")

  // 箭头：单径迹 → 曲线线性段
  draw.line(P(550, 250), P(550, 285), stroke: 6pt + black)
  draw.line(P(550, 285), P(540, 268), stroke: 6pt + black)
  draw.line(P(550, 285), P(560, 268), stroke: 6pt + black)
  // 箭头：双径迹 → 曲线非线性段
  draw.line(P(742, 275), P(700, 342), stroke: 6pt + black)
  draw.line(P(700, 342), P(700, 326), stroke: 6pt + black)
  draw.line(P(700, 342), P(714, 334), stroke: 6pt + black)

  // 底部注释
  draw.content(P(660, 535), text(size: 12pt)[E = 负电子], anchor: "center")
})
