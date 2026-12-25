// ============================================================
// 图 11.7 Sweetpotato Ontology 网站截图（概念详情页）
// 原图：figures/fig11-7.png（1442×1019 px，截图底部被裁切）
// 顶部信息卡（标题、照片、策展人/科学家列表、CIP/NARO 标志）+
// 搜索框 + 左侧 Navigation 树 + 右侧 Concept details 表格。
// 照片与机构标志为矢量示意近似。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_sweet_lib.typ": ink, pr

#let PW = 1442
#let PH = 1019
#let W = 16.0
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#let R(x0, y0, x1, y1, fill: none, stroke: none, r: 0) = draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: stroke, radius: r * u)
#let T(x, y, body, size: 6pt, fill: ink, anchor: "center", weight: "regular") = draw.content(P(x, y), anchor: anchor, text(size: size, fill: fill, weight: weight, body))
#let S(col, t) = (paint: col, thickness: t)

#let pagebg = rgb("#f5f6f7")
#let cardbg = white
#let cardln = rgb("#e2e2e2")
#let txc = rgb("#333333")
#let bluetxt = rgb("#2b8ac6")
#let badgecol = rgb("#6d7a86")
#let hl = rgb("#cfe6f5")

// 圆形徽章（带两字母缩写）
#let badge(cx, cy, ch, col) = {
  draw.circle(P(cx, cy), radius: 8.5 * u, fill: col, stroke: none)
  T(cx, cy, ch, size: 4.2pt, fill: white, weight: "bold")
}

// 树节点（灰色 TE 徽章 + 文字）
#let treenode(y, label, badgech: "TE") = {
  badge(82, y, badgech, badgecol)
  T(96, y, label, size: 5.4pt, fill: txc, anchor: "west")
}

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "zh")

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: pagebg, stroke: none)

  // ============ 顶部信息卡 ============
  R(8, 8, 1418, 466, fill: cardbg, stroke: S(cardln, 1.0pt), r: 4)
  T(42, 72, [甘薯本体], size: 12pt, fill: rgb("#333333"), anchor: "west")

  // ---- 甜薯照片（矢量示意：重叠的纺锤形块根）----
  R(46, 140, 208, 336, fill: rgb("#3d2a22"), stroke: none)
  let tubers = (
    (70, 180, 20, 44, rgb("#c4662e")), (110, 165, 18, 40, rgb("#a63a34")),
    (150, 175, 22, 46, rgb("#d98a3a")), (185, 190, 18, 42, rgb("#b8482e")),
    (75, 260, 20, 48, rgb("#d1782c")), (118, 250, 22, 46, rgb("#8e3b6e")),
    (160, 245, 20, 48, rgb("#e0903a")), (190, 280, 20, 44, rgb("#b64d2e")),
    (105, 315, 22, 22, rgb("#c97a30")), (145, 310, 22, 24, rgb("#a8452c")),
    (65, 320, 16, 16, rgb("#9c5c24")),
  )
  for (cx, cy, rx, ry, col) in tubers {
    draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: col, stroke: none)
    draw.circle(P(cx - rx * 0.25, cy - ry * 0.2), radius: (rx * 0.45 * u, ry * 0.55 * u), fill: col.lighten(18%), stroke: none)
  }
  // 小红椒/叶片点缀
  draw.circle(P(90, 155), radius: (6 * u, 14 * u), fill: rgb("#a83a30"), stroke: none)
  draw.circle(P(175, 145), radius: (10 * u, 8 * u), fill: rgb("#c98a2e"), stroke: none)

  // ---- 列标题 ----
  T(222, 134, [策展人], size: 5pt, fill: bluetxt, anchor: "west", weight: "bold")
  T(408, 134, [贡献科学家], size: 5.0pt, fill: txc, anchor: "west", weight: "bold")
  T(634, 134, [牵头中心], size: 5.0pt, fill: txc, anchor: "west", weight: "bold")
  T(768, 134, [合作者], size: 5.0pt, fill: txc, anchor: "west", weight: "bold")

  // ---- Curators 列表 ----
  draw.circle(P(252, 186), radius: 2.2 * u, fill: txc)
  T(270, 186, [Bert de Boeck], size: 5.0pt, fill: txc, anchor: "west", weight: "bold")

  // ---- Contributing Scientists 列表 ----
  let sci = (
    "Vilma Hualla Mamani, CIP", "Raúl Eyzaguirre, CIP", "Godwill Makunde, CIP",
    "Genoveva Rossel, CIP", "Wolfgang J. Gruneberg, CIP", "Maria Andrade, CIP",
    "Rueben Ssali, CIP", "Bernard Yada, NARO",
  )
  for (i, s) in sci.enumerate() {
    let yy = 186 + i * 29.5
    draw.circle(P(420, yy - 1), radius: 2.2 * u, fill: txc)
    T(438, yy, s, size: 5.0pt, fill: txc, anchor: "west", weight: "bold")
  }

  // ---- Lead Center: CIP 标志（简化）----
  R(634, 170, 678, 215, fill: rgb("#e8712a"), stroke: none, r: 4)
  // 方框内白色“CIP”抽象图形（三块白色形状）
  draw.circle(P(647, 185), radius: 5 * u, fill: white, stroke: none)
  draw.line(P(656, 183), P(670, 183), P(670, 197), P(656, 197), stroke: S(white, 2.4pt))
  T(662, 207, [CIP], size: 4pt, fill: white, weight: "bold")
  T(684, 183, [CIP], size: 11pt, fill: rgb("#e8712a"), anchor: "west", weight: "bold")
  T(684, 202, [国际], size: 3.1pt, fill: rgb("#e8712a"), anchor: "west")
  T(684, 210, [马铃薯中心], size: 3.1pt, fill: rgb("#e8712a"), anchor: "west")

  // ---- Collaborators: NARO 标志（简化）----
  let nx = 821
  let ny = 197
  draw.circle(P(nx, ny), radius: 44 * u, fill: white, stroke: S(rgb("#2e7d32"), 2pt))
  // 上半黄色太阳与弧线
  draw.circle(P(nx - 14, ny - 20), radius: 10 * u, fill: rgb("#f2c230"), stroke: none)
  // 绿色山丘/叶片
  draw.arc(P(nx, ny - 4), start: 20deg, stop: 160deg, radius: 35 * u, stroke: S(rgb("#4c9a3a"), 2.2pt))
  // 下半蓝色水面
  draw.arc(P(nx, ny + 12), start: 190deg, stop: 350deg, radius: 32 * u, stroke: S(rgb("#2a7ab5"), 9pt))
  draw.line(P(nx - 18, ny - 2), P(nx + 18, ny - 2), stroke: S(rgb("#333333"), 1.2pt))
  // 中央鱼/船剪影
  draw.circle(P(nx, ny + 2), radius: (10 * u, 4 * u), fill: rgb("#333333"), stroke: none)
  draw.line(P(nx + 8, ny + 2), P(nx + 16, ny - 2), P(nx + 16, ny + 6), fill: rgb("#333333"), stroke: none, close: true)
  // NARO 字样
  T(822, 252, [NARO], size: 10pt, fill: rgb("#2e7d32"), weight: "bold")
  draw.line(P(770, 264), P(874, 264), stroke: S(rgb("#e8712a"), 2.2pt))
  draw.line(P(788, 271), P(856, 271), stroke: S(rgb("#e8712a"), 2.2pt))

  // ============ 搜索框卡片 ============
  R(8, 488, 1418, 580, fill: cardbg, stroke: S(cardln, 1.0pt), r: 4)
  R(38, 512, 1378, 560, fill: white, stroke: S(rgb("#d6d6d6"), 1.0pt), r: 5)
  T(58, 536, [搜索], size: 6pt, fill: rgb("#9a9a9a"), anchor: "west")
  draw.circle(P(1362, 532), radius: 8 * u, stroke: S(rgb("#333333"), 1.5pt))
  draw.line(P(1368, 538), P(1376, 546), stroke: S(rgb("#333333"), 1.8pt))

  // ============ 左侧 Navigation 卡片 ============
  R(8, 600, 706, 1019, fill: cardbg, stroke: S(cardln, 1.0pt), r: 4)
  T(38, 640, [导航], size: 8.4pt, fill: txc, anchor: "west")
  draw.line(P(28, 662), P(686, 662), stroke: S(rgb("#eeeeee"), 0.8pt))
  // 图例：TE=Term, Tr=Trait, Me=Method, Sc=Scale
  badge(49, 692, "TE", badgecol)
  T(61, 692, [=术语], size: 5pt, fill: txc, anchor: "west")
  badge(113, 692, "Tr", rgb("#2e9b46"))
  T(124, 692, [=性状], size: 5pt, fill: txc, anchor: "west")
  badge(172, 692, "Me", rgb("#e6b422"))
  T(183, 692, [=方法，以及], size: 5pt, fill: txc, anchor: "west")
  badge(292, 692, "Sc", rgb("#1f6fb5"))
  T(303, 692, [=量表], size: 5pt, fill: txc, anchor: "west")
  draw.line(P(28, 708), P(686, 708), stroke: S(rgb("#eeeeee"), 0.8pt))

  // 树结构：根节点高亮 + 竖线 + 各分支
  R(70, 749, 268, 779, fill: hl, stroke: none, r: 3)
  // 根上方小连接符（“⊥”形）
  draw.line(P(61, 748), P(61, 760), stroke: S(rgb("#bbbbbb"), 1.2pt))
  draw.line(P(48, 754), P(74, 754), stroke: S(rgb("#bbbbbb"), 1.2pt))
  draw.line(P(74, 754), P(74, 784), stroke: S(rgb("#bbbbbb"), 1.2pt))
  treenode(763, [甘薯性状])
  // 竖向树干
  draw.line(P(75, 784), P(75, 1019), stroke: S(rgb("#bbbbbb"), 1.2pt))
  let navs = ("Abitotic stress", "Agronomic", "Biochemical", "Biotic stress", "Morphological", "Other/Crop research", "Physiological", "Quality")
  for (i, s) in navs.enumerate() {
    let yy = 795 + i * 29.5
    draw.line(P(75, yy), P(82, yy), stroke: S(rgb("#bbbbbb"), 1.2pt))
    treenode(yy, s)
  }
  // 滚动条
  R(689, 728, 702, 1019, fill: rgb("#f0f0f0"), stroke: S(rgb("#dddddd"), 0.7pt), r: 2)
  R(691, 745, 700, 880, fill: rgb("#b8b8b8"), stroke: none, r: 2)

  // ============ 右侧 Concept details 卡片 ============
  R(730, 602, 1414, 1019, fill: cardbg, stroke: S(cardln, 1.0pt), r: 4)
  T(752, 640, [概念详情], size: 8.4pt, fill: txc, anchor: "west")
  draw.line(P(748, 662), P(1408, 662), stroke: S(rgb("#eeeeee"), 0.8pt))
  // 表头
  T(766, 725, [键], size: 6.4pt, fill: txc, anchor: "west", weight: "bold")
  T(1094, 725, [值], size: 6.4pt, fill: txc, anchor: "west", weight: "bold")
  let rows = (
    ("term_id", "CO_331:ROOT"),
    ("ontology_id", "CO_331"),
    ("ontology_name", "Sweet Potato"),
    ("language", "EN"),
  )
  for (i, (k, v)) in rows.enumerate() {
    let yline = 750 + i * 47
    draw.line(P(748, yline), P(1408, yline), stroke: S(rgb("#e8e8e8"), 0.8pt))
    let ytxt = yline + 27
    T(766, ytxt, k, size: 6.2pt, fill: txc, anchor: "west")
    T(1094, ytxt, v, size: 6.2pt, fill: txc, anchor: "west")
  }
  draw.line(P(748, 938), P(1408, 938), stroke: S(rgb("#e8e8e8"), 0.8pt))
  // 滚动条
  R(1398, 728, 1411, 1012, fill: rgb("#f0f0f0"), stroke: S(rgb("#dddddd"), 0.7pt), r: 2)
  R(1400, 738, 1409, 800, fill: rgb("#b8b8b8"), stroke: none, r: 2)
})
