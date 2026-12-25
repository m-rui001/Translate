// 图 7.2：多能干细胞的来源（ES、EG、gPS、iPS、NT-ES、杂交细胞）
// 说明：小鼠、胚胎、培养皿等以简化矢量卡通示意。
#set page(width: 12.5cm, height: (12.5 * 1180 / 1402) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1402
#let H = 1180
#let u = 12.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let blue-c = rgb("#7a8ac8")
#let blue-d = rgb("#4a5a98")
#let pink-c = rgb("#e8a8c0")
#let pink-d = rgb("#b85078")

// 蓝色多能细胞（圆 + 深色核）
#let bcell(x, y, r) = {
  draw.circle(P(x, y), radius: r * u, fill: blue-c, stroke: 1.4pt + blue-d)
  draw.circle(P(x - r * 0.15, y - r * 0.12), radius: r * 0.55 * u, fill: blue-d, stroke: none)
}

// 粉色体细胞（不规则椭圆 + 红核）
#let pcell(x, y, r) = {
  draw.circle(P(x, y), radius: (r * 1.25 * u, r * u), fill: pink-c, stroke: 1.6pt + pink-d)
  draw.circle(P(x, y), radius: r * 0.42 * u, fill: rgb("#d85060"), stroke: 1.2pt + pink-d)
}

// 黑色箭头
#let arr(x1, y1, x2, y2, lw: 2.8pt) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: ink, thickness: lw), mark: (end: "stealth", scale: 1.2, fill: ink))
}

// 囊胚（外圈 + 内细胞团）
#let blasto(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, fill: rgb("#f0f0e8"), stroke: 1.6pt + rgb("#8a8a8a"))
  for i in range(18) {
    let a = (i * 20) * 1deg
    draw.circle(P(cx + (r - 7) * calc.cos(a), cy + (r - 7) * calc.sin(a)), radius: 5 * u, fill: rgb("#c0c0d8"), stroke: 0.6pt + rgb("#666666"))
  }
  // 内细胞团
  for (dx, dy) in ((-24, -22), (-12, -26), (0, -25), (12, -23), (-18, -14), (-6, -16), (6, -15), (18, -13), (-10, -6), (2, -7), (14, -5)) {
    bcell(cx + dx * r / 45, cy + dy * r / 45, r * 0.12)
  }
}

// 转录因子圈
#let tf(x, y) = {
  draw.circle(P(x, y), radius: 17 * u, fill: white, stroke: 2.4pt + rgb("#e8902a"))
  for i in range(8) {
    let a = (i * 45) * 1deg
    draw.line(P(x + 19 * calc.cos(a), y + 19 * calc.sin(a)), P(x + 27 * calc.cos(a), y + 27 * calc.sin(a)), stroke: 4pt + rgb("#e8902a"))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 培养皿（中心） =================
  // 皿壁
  draw.circle(P(680, 520), radius: (195 * u, 65 * u), fill: rgb("#e8eef8"), stroke: 2pt + rgb("#6a7a9a"))
  draw.line(P(485, 520), P(485, 555), stroke: 2pt + rgb("#6a7a9a"))
  draw.line(P(875, 520), P(875, 555), stroke: 2pt + rgb("#6a7a9a"))
  draw.bezier(P(485, 555), P(875, 555), P(570, 640), P(790, 640), stroke: 2pt + rgb("#6a7a9a"))
  draw.circle(P(680, 520), radius: (195 * u, 65 * u), fill: rgb("#e8eef8"), stroke: 2pt + rgb("#6a7a9a"))
  // 培养皿中的细胞团
  for (cx, cy) in ((590, 490), (660, 475), (735, 500), (640, 525), (710, 540), (775, 520), (600, 545), (680, 505)) {
    for k in range(6) {
      let a = k * 60 * 1deg
      bcell(cx + 13 * calc.cos(a), cy + 8 * calc.sin(a), 8)
    }
    bcell(cx, cy, 8)
  }
  // 标签略向右移，为下方进入培养皿的箭头留出空间
  draw.content(P(735, 670), text(size: 12pt, weight: "bold", "多能干细胞"), anchor: "center")

  // ================= ES 细胞 =================
  draw.content(P(300, 270), text(size: 11.5pt, weight: "bold", "ES 细胞"), anchor: "center")
  blasto(330, 360, 47)
  draw.content(P(130, 370), text(size: 10.5pt, "内细胞团"), anchor: "center")
  draw.line(P(212, 365), P(286, 345), stroke: 1.4pt + ink)
  draw.content(P(330, 460), text(size: 10pt, "囊胚（E3.5）"), anchor: "center")
  arr(430, 400, 528, 482)

  // ================= EG 细胞 =================
  draw.content(P(680, 35), text(size: 11.5pt, weight: "bold", "EG 细胞"), anchor: "center")
  // 胚胎轮廓
  draw.bezier(P(700, 80), P(790, 150), P(740, 55), P(810, 105), stroke: 1.8pt + ink)
  draw.bezier(P(700, 80), P(640, 130), P(630, 90), P(620, 150), stroke: 1.8pt + ink)
  draw.bezier(P(640, 130), P(660, 285), P(590, 220), P(640, 300), stroke: 1.8pt + ink)
  draw.bezier(P(660, 285), P(790, 230), P(730, 340), P(800, 190), stroke: 1.8pt + ink)
  draw.circle(P(700, 105), radius: 22 * u, fill: rgb("#b8c8d0"), stroke: 1.4pt + ink)
  // 蓝色 PGCs 细胞簇
  for (dx, dy) in ((-10, -8), (2, -12), (12, -4), (-4, 4), (8, 8), (-14, 8)) {
    bcell(665 + dx, 205 + dy, 9)
  }
  draw.line(P(615, 232), P(648, 212), stroke: 1.4pt + ink)
  draw.content(P(548, 235), text(size: 10pt, "PGCs"), anchor: "center")
  draw.content(P(680, 330), text(size: 10pt, "胚胎（E8.5–12.5）"), anchor: "center")
  arr(690, 365, 690, 450)

  // ================= gPS 细胞 =================
  draw.content(P(1080, 155), text(size: 11.5pt, weight: "bold", "gPS 细胞"), anchor: "center")
  // 小鼠（身体 + 头 + 耳 + 尾 + 腿）
  draw.bezier(P(1030, 255), P(1205, 300), P(1050, 245), P(1205, 255), stroke: 1.8pt + ink)
  draw.bezier(P(1205, 300), P(1100, 380), P(1250, 370), P(1120, 375), stroke: 1.8pt + ink)
  draw.circle(P(1090, 315), radius: (95 * u, 55 * u), fill: white, stroke: 1.8pt + ink)
  draw.circle(P(975, 335), radius: (48 * u, 38 * u), fill: white, stroke: 1.8pt + ink)
  // 耳朵
  draw.bezier(P(950, 310), P(995, 292), P(935, 285), P(975, 280), stroke: 1.8pt + ink)
  draw.circle(P(955, 332), radius: 5 * u, fill: ink, stroke: none)
  // 尾部
  draw.bezier(P(1180, 330), P(1310, 420), P(1180, 280), P(1285, 330), stroke: 1.8pt + ink)
  // 腿
  for x in (1035, 1090, 1140) {
    draw.line(P(x, 360), P(x - 5, 400), stroke: 1.8pt + ink)
  }
  // 蓝色精原干细胞
  for (dx, dy) in ((-10, -6), (4, -8), (12, 4), (-4, 6), (6, 10)) {
    bcell(1135 + dx, 335 + dy, 9)
  }
  draw.content(P(1080, 215), text(size: 10.5pt, "精原干细胞"), anchor: "center")
  draw.content(P(1080, 450), text(size: 10.5pt, "小鼠"), anchor: "center")
  draw.content(P(1080, 486), text(size: 10pt, "（成年或新生）"), anchor: "center")
  arr(930, 420, 875, 490)

  // ================= iPS 细胞（左） =================
  pcell(225, 755, 45)
  draw.content(P(225, 665), text(size: 10.5pt, "体细胞"), anchor: "center")
  tf(135, 765)
  tf(135, 845)
  tf(335, 765)
  tf(335, 845)
  draw.content(P(52, 765), text(size: 9pt, "SOX2"), anchor: "center")
  draw.content(P(52, 845), text(size: 9pt, "OCT4"), anchor: "center")
  draw.content(P(418, 765), text(size: 10pt, "KLF4"), anchor: "center")
  draw.content(P(416, 845), text(size: 10pt, "MYC"), anchor: "center")
  draw.content(P(225, 915), text(size: 11.5pt, weight: "bold", "iPS 细胞"), anchor: "center")
  // 体细胞 → 多能细胞 → 培养皿
  arr(285, 730, 378, 694)
  bcell(410, 685, 26)
  arr(445, 675, 540, 600)

  // ================= 细胞融合（右） =================
  bcell(980, 650, 35)
  pcell(1195, 650, 42)
  bcell(1075, 800, 28)
  arr(1140, 650, 1022, 650)
  arr(1053, 774, 1005, 685)
  arr(952, 625, 872, 565)
  draw.content(P(905, 740), text(size: 10.5pt, "杂交细胞"), anchor: "center")
  draw.content(P(905, 778), text(size: 10pt, "（4n）"), anchor: "center")
  draw.content(P(1200, 730), text(size: 10pt, "体细胞（2n）"), anchor: "center")
  draw.content(P(1210, 800), text(size: 11.5pt, weight: "bold", "细胞融合"), anchor: "center")
  draw.content(P(1110, 875), text(size: 10pt, "ES 细胞（2n）"), anchor: "center")

  // ================= NT-ES 细胞（下） =================
  // 去核卵母细胞
  draw.circle(P(560, 1040), radius: 44 * u, fill: rgb("#e8e8f0"), stroke: 1.8pt + rgb("#6a6a8a"))
  draw.content(P(385, 1014), text(size: 10.5pt, "去核"), anchor: "center")
  draw.content(P(385, 1060), text(size: 10.5pt, "卵母细胞"), anchor: "center")
  draw.line(P(470, 1040), P(515, 1040), stroke: 1.4pt + ink)
  // 体细胞供体
  pcell(790, 1040, 40)
  draw.content(P(970, 1040), text(size: 10pt, "供体体细胞"), anchor: "center")
  draw.line(P(846, 1040), P(866, 1040), stroke: 1.4pt + ink)
  // 融合/核移植
  bcell(680, 950, 29)
  arr(600, 1008, 652, 975)
  arr(758, 1002, 708, 972)
  arr(680, 918, 680, 852)
  draw.content(P(690, 1120), text(size: 11.5pt, weight: "bold", "NT-ES 细胞"), anchor: "center")
  // 囊胚 → 培养皿
  blasto(680, 800, 47)
  draw.content(P(560, 865), text(size: 10.5pt, "囊胚"), anchor: "center")
  draw.line(P(606, 860), P(645, 831), stroke: 1.4pt + ink)
  arr(647, 767, 575, 612)
})
