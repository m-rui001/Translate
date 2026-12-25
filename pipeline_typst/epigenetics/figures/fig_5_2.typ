// 图 5.2：雌原核（MAT）与雄原核（PAT）来源差异及雌核/雄核发育胚胎（基因组印记）
#set page(width: 12cm, height: (12 * 1282 / 1403) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1403
#let H = 1282
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let grey = rgb("#8a8a8a")
#let pale = rgb("#e8e8e8")
#let pink = rgb("#f0a0b0")
#let blue = rgb("#6a7ac0")

// 细胞/胚胎：灰色粗外圈 + 浅灰内腔
#let cell(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, fill: grey, stroke: 1.2pt + ink)
  draw.circle(P(cx, cy), radius: (r - 14) * u, fill: pale, stroke: 1.2pt + ink)
  draw.circle(P(cx, cy), radius: (r - 22) * u, fill: rgb("#f2f2f2"), stroke: none)
}

// 小核（粉/蓝椭圆）
#let nuc(x, y, col, rx: 30, ry: 22) = {
  draw.circle(P(x, y), radius: (rx * u, ry * u), fill: col, stroke: 1pt + rgb("#555555"))
  draw.circle(P(x - rx * 0.25, y - ry * 0.25), radius: (rx * 0.45 * u, ry * 0.45 * u), fill: white.transparentize(55%), stroke: none)
}

// 小极体（白圆）
#let pb(x, y) = {
  draw.circle(P(x, y), radius: 19 * u, fill: white, stroke: 1.8pt + ink)
}

// 虚点箭头
#let darr(p0, p3, p1, p2) = {
  draw.bezier(P(..p0), P(..p3), P(..p1), P(..p2),
    stroke: (paint: ink, thickness: 2.2pt, dash: "dashed"), mark: (end: "stealth", scale: 1.1, fill: ink))
}

// 实心三角箭头（向下）
#let tri(x, y) = {
  draw.line(P(x - 14, y), P(x + 14, y), P(x, y + 28), close: true, fill: ink, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 顶部：卵与精子 =====
  cell(385, 145, 155)
  draw.content(P(395, 108), text(size: 12pt, "卵子"), anchor: "center")
  nuc(322, 175, pink)
  pb(500, 125)

  // 精子
  draw.circle(P(875, 145), radius: (55 * u, 35 * u), fill: rgb("#e0e0e0"), stroke: 2.2pt + ink)
  // 蓝星
  let star = ()
  for i in range(10) {
    let a = (i * 36 - 90) * 1deg
    let rr = if calc.rem(i, 2) == 0 { 24 } else { 10 }
    star.push(P(858 + rr * calc.cos(a), 138 + rr * calc.sin(a)))
  }
  draw.line(..star, close: true, fill: rgb("#3a5ab0"), stroke: 0.8pt + ink)
  // 尾部波动
  draw.bezier(P(930, 160), P(1010, 125), P(950, 185), P(985, 125), stroke: 2.6pt + ink)
  draw.bezier(P(1010, 125), P(1110, 185), P(1040, 110), P(1070, 195), stroke: 2.6pt + ink)
  draw.bezier(P(925, 165), P(945, 175), P(930, 180), P(940, 185), stroke: 2.6pt + ink)
  draw.content(P(990, 92), text(size: 12pt, "精子"), anchor: "center")

  // 汇聚箭头
  draw.bezier(P(510, 130), P(660, 372), P(590, 260), P(635, 340), stroke: (paint: ink, thickness: 2.6pt), mark: (end: "stealth", scale: 1.8, fill: ink))
  draw.bezier(P(770, 140), P(668, 372), P(720, 250), P(690, 340), stroke: (paint: ink, thickness: 2.6pt), mark: (end: "stealth", scale: 1.8, fill: ink))
  draw.line(P(660, 385), P(660, 438), stroke: (paint: ink, thickness: 2.8pt), mark: (end: "stealth", scale: 1.8, fill: ink))

  // ===== 受精卵（zygote） =====
  cell(675, 555, 100)
  draw.content(P(600, 420), text(size: 9pt, "母源"), anchor: "center")
  draw.content(P(746, 420), text(size: 9pt, "父源"), anchor: "center")
  draw.line(P(608, 438), P(615, 522), stroke: 1.2pt + grey)
  draw.line(P(738, 438), P(708, 543), stroke: 1.2pt + grey)
  nuc(615, 545, pink, rx: 28, ry: 22)
  nuc(700, 565, blue, rx: 38, ry: 25)
  pb(770, 480)
  pb(775, 525)
  draw.content(P(985, 492), text(size: 11pt, "受精的二倍体胚胎"), anchor: "center")
  draw.content(P(985, 536), text(size: 11pt, "（受精卵）"), anchor: "center")

  // ===== 两侧吸管（去除原核示意） =====
  // 左侧
  draw.line(P(42, 555), P(318, 648), stroke: 2.4pt + ink)
  draw.line(P(42, 592), P(315, 698), stroke: 2.4pt + ink)
  draw.circle(P(320, 673), radius: (22 * u, 32 * u), fill: pale, stroke: 2.4pt + ink)
  nuc(220, 635, pink, rx: 24, ry: 18)
  // 右侧
  draw.line(P(1090, 600), P(1390, 540), stroke: 2.4pt + ink)
  draw.line(P(1090, 648), P(1390, 578), stroke: 2.4pt + ink)
  draw.circle(P(1088, 624), radius: (22 * u, 32 * u), fill: pale, stroke: 2.4pt + ink)
  nuc(1180, 625, blue, rx: 24, ry: 18)

  // ===== 虚点箭头到四个组合 =====
  darr((520, 608), (252, 718), (430, 690), (330, 712))
  darr((648, 660), (562, 718), (635, 690), (600, 710))
  darr((680, 660), (762, 718), (700, 690), (735, 712))
  darr((822, 608), (1122, 718), (960, 680), (1050, 705))

  // 组合标签框
  for (x1, x2, cx, s) in ((150, 360, 255, "2 × 母源"), (480, 660, 570, "1 × 母源"), (690, 870, 780, "1 × 父源"), (1000, 1225, 1112, "2 × 父源")) {
    draw.rect(P(x1, 715), P(x2, 755), fill: white, stroke: 2pt + ink)
    draw.content(P(cx, 735), text(size: 10.5pt, s), anchor: "center")
  }
  tri(255, 782)
  tri(570, 782)
  tri(780, 782)
  tri(1112, 782)

  // ===== 底部三类胚胎 =====
  // 雌核发育
  cell(275, 985, 150)
  nuc(222, 940, pink, rx: 32, ry: 24)
  nuc(292, 990, pink, rx: 32, ry: 24)
  pb(382, 948)
  pb(392, 982)
  draw.content(P(275, 1190), text(size: 13pt, "雌核发育"), anchor: "center")
  draw.content(P(275, 1232), text(size: 13pt, "致死"), anchor: "center")

  // 野生型
  cell(650, 985, 150)
  nuc(605, 955, pink, rx: 30, ry: 22)
  nuc(710, 988, blue, rx: 44, ry: 27)
  pb(770, 950)
  pb(782, 980)
  draw.content(P(650, 1190), text(size: 13pt, "野生型"), anchor: "center")
  draw.content(P(650, 1232), text(size: 13pt, "可存活"), anchor: "center")

  // 雄核发育
  cell(1090, 985, 150)
  nuc(1035, 932, blue, rx: 42, ry: 28)
  nuc(1090, 982, blue, rx: 38, ry: 26)
  pb(1198, 946)
  pb(1208, 980)
  draw.content(P(1090, 1190), text(size: 13pt, "雄核发育"), anchor: "center")
  draw.content(P(1090, 1232), text(size: 13pt, "致死"), anchor: "center")
})
