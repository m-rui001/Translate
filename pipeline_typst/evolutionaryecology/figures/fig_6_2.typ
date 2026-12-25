// 图 6.2：个体卵体积与体重的双对数关系——鱼类（实心方框，实线回归）与甲壳类（空心方框，实线回归），虚线为两类合并回归
#set page(width: 13.52cm, height: 9.40cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1293
#let H = 899
#let u = 13.52 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

// 作图中使用的对数坐标映射（像素坐标 → 数据坐标，仅用于注释说明）
// 横轴：1 mg → x=322.5，每十倍 92 px；纵轴：0.001 mm³ → y=668，每十倍 94 px
#let x-tick(w) = 322.5 + 92.0 * calc.log(w, base: 10)
#let y-tick(v) = 668.0 - 94.0 * calc.log(v, base: 10)

// 实心/空心方框（边长 15 px）
#let solid-sq(x, y) = draw.rect(P(x - 7, y - 7), P(x + 7, y + 7), fill: ink, stroke: none)
#let open-sq(x, y) = draw.rect(P(x - 7, y - 7), P(x + 7, y + 7), fill: white, stroke: 0.9pt + ink)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴 ----
  draw.line(P(229, 4), P(229, 765), stroke: 1.3pt + ink)
  draw.line(P(229, 765), P(1155, 765), stroke: 1.3pt + ink)

  // ---- 横轴：体重的对数刻度（1 mg 至 100）----
  let xt = (
    (322.5, "1 mg"), (413.0, "10"), (506.5, "100"), (597.5, "1 g"), (690.5, "10"),
    (784.5, "100"), (875.0, "1 kg"), (969.5, "10"), (1060.5, "100"),
  )
  for (x, lab) in xt {
    draw.line(P(x, 765), P(x, 777), stroke: 1.2pt + ink)
    draw.content(P(x, 816), anchor: "center", text(size: 10pt, fill: ink)[#lab])
  }
  draw.content(P(714, 867), anchor: "center", text(size: 10.5pt, fill: ink)[体重])

  // ---- 纵轴：个体卵体积的对数刻度（0.001 至 1000 mm³）----
  let yt = ((104, "1000"), (197, "100"), (290, "10"), (384, "1"), (479, "0.1"), (573, "0.01"), (668, "0.001"))
  for (y, lab) in yt {
    draw.line(P(229, y), P(211, y), stroke: 1.2pt + ink)
    draw.content(P(203, y), anchor: "east", text(size: 10pt, fill: ink)[#lab])
  }
  draw.content(P(64, 392), anchor: "center", text(size: 10pt, fill: ink, rotate(-90deg, reflow: true)[个体卵体积 (mm³)]))

  // ---- 回归直线 ----
  // 合并回归（虚线）：斜率约 0.77
  draw.line(P(302, 710), P(1081, 106), stroke: (paint: ink, thickness: 1.6pt, dash: (5.0pt, 3.4pt)))
  // 鱼类回归（实线）
  draw.line(P(557, 416), P(1065, 185), stroke: 1.7pt + ink)
  // 甲壳类回归（实线）
  draw.line(P(297, 673), P(595, 552), stroke: 1.7pt + ink)

  // ---- 甲壳类：空心方框（按原图位置）----
  let crust = (
    (580, 322), (604, 326), (386, 596), (414, 609), (492, 613), (356, 619), (510, 632),
    (474, 648), (350, 665), (365, 674), (522, 606), (458, 629), (405, 663), (351, 657),
    (382, 661),
  )
  for (x, y) in crust { open-sq(x, y) }

  // ---- 鱼类：实心方框（按原图位置）----
  let fish = (
    (871, 213), (821, 218), (871, 235), (891, 235), (782, 237), (807, 237), (723, 241),
    (825, 241), (808, 255), (844, 255), (757, 265), (825, 269), (988, 288), (923, 293),
    (945, 299), (970, 298), (866, 300), (772, 314), (837, 320), (996, 321), (628, 340),
    (751, 343), (795, 352), (647, 354), (692, 372), (616, 390), (715, 416), (751, 419),
    (783, 425), (838, 428), (917, 428), (817, 429), (704, 441), (760, 460), (668, 470),
    (690, 484),
  )
  for (x, y) in fish { solid-sq(x, y) }

  // ---- 图内文字与回归方程 ----
  draw.content(P(700, 24), anchor: "west", text(size: 10.5pt, fill: ink)[合并])
  draw.content(P(912, 26), anchor: "west", text(size: 10.5pt, fill: ink)[$y = 0.06 w^(.77)$])
  draw.content(P(1104, 172), anchor: "center", text(size: 10.5pt, fill: ink)[鱼类])
  draw.content(P(1133, 211), anchor: "center", text(size: 10.5pt, fill: ink)[$y = 0.59 w^(.43)$])
  draw.content(P(790, 600), anchor: "center", text(size: 10.5pt, fill: ink)[甲壳类])
  draw.content(P(799, 659), anchor: "center", text(size: 10.5pt, fill: ink)[$y = 0.01 w^(.24)$])
})
