// ============================================================
// 图 39.6 —— 词语预测/补全界面的三个画面：
//   (上) 句子“sales to imports and cars and trucks are ...”的候选词网格 + 蓝色手绘轨迹；
//   (中) 句子“the constitution is be worked out but”的候选词网格（含红色插入词 to）；
//   (下) 正在输入“constitutional”时的候选词条与 OK / Cancel 按钮
// 原图：figures/fig_39_6.png（1195×1393 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1195
#let H = 1393
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1c1c1c")
#let green-t = (fill: rgb("#c8e0a4"), stroke: (paint: rgb("#5a7ab8"), thickness: 1.4pt))
#let gray-t = (fill: rgb("#e0e0e0"), stroke: (paint: rgb("#666666"), thickness: 1.4pt))

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en", size: 12.5pt)

// 候选词方块
#let tile(x0, y0, x1, y1, body, fill: rgb("#e0e0e0"), stroke-c: rgb("#666666"), size: 12.5pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: (paint: stroke-c, thickness: 1.4pt))
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), anchor: "center", text(size: size)[#body])
}
// 带叉的占位框
#let xbox(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#e8e8e8"), stroke: (paint: rgb("#555555"), thickness: 1.4pt))
  draw.line(P(x0, y0), P(x1, y1), stroke: (paint: rgb("#555555"), thickness: 1.2pt))
  draw.line(P(x0, y1), P(x1, y0), stroke: (paint: rgb("#555555"), thickness: 1.2pt))
}
// 顶部短语栏中的词
#let pw(x, y, s) = {
  draw.content(P(x, y), anchor: "center", text(size: 13pt)[#s])
}
// Catmull 平滑折线
#let smooth(c, n: 10) = {
  let out = ()
  let m = c.len()
  for i in range(m - 1) {
    let p0 = if i == 0 { c.at(0) } else { c.at(i - 1) }
    let p1 = c.at(i)
    let p2 = c.at(i + 1)
    let p3 = if i + 2 < m { c.at(i + 2) } else { c.at(i + 1) }
    for k in range(n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push(P(x, y))
    }
  }
  out.push(P(c.last().at(0), c.last().at(1)))
  out
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // =================== 画面一（上） ===================
  // 左右灰色滚动条
  draw.rect(P(10, 10), P(80, 650), fill: rgb("#e0e0e0"), stroke: (paint: rgb("#999999"), thickness: 1pt))
  draw.rect(P(996, 10), P(1066, 650), fill: rgb("#e0e0e0"), stroke: (paint: rgb("#999999"), thickness: 1pt))
  draw.line(P(22, 332), P(68, 312), P(68, 352), fill: rgb("#888888"), stroke: none, close: true)
  draw.line(P(998, 315), P(1048, 332), P(998, 350), fill: ink, stroke: none, close: true)
  // 顶部短语栏
  draw.rect(P(80, 16), P(996, 86), fill: rgb("#e6c8e6"), stroke: (paint: rgb("#b090b0"), thickness: 1.4pt))
  for (xx, s) in ((146, [sales]), (256, [to]), (388, [imports]), (530, [and]), (650, [cars]),
      (762, [and]), (880, [trucks]), (974, [are])) {
    pw(xx, 54, s)
  }
  // 第一行（绿色候选词）
  let row1 = ((106, 196, [sales]), (216, 274, [to]), (326, 480, [imports]), (492, 568, [and]),
    (606, 686, [cars]), (704, 780, [and]), (812, 932, [trucks]), (940, 994, [are]))
  for (x0, x1, s) in row1 {
    tile(x0, 118, x1, 180, s, fill: green-t.fill, stroke-c: green-t.stroke.paint)
  }
  // 其余候选词行
  let row2 = ((106, 188, [still]), (214, 308, [some]), (326, 474, [imported]), (492, 574, [but]),
    (598, 682, [car]), (700, 768, [of]), (936, 994, [or]))
  for (x0, x1, s) in row2 {
    tile(x0, 208, x1, 270, s)
  }
  for (x0, x1, s) in ((210, 276, [of]), (322, 466, [import]), (698, 766, [on]), (934, 994, [r.])) {
    tile(x0, 298, x1, 358, s)
  }
  for (x0, x1, s) in ((214, 298, [two]), (698, 784, [some]), (934, 994, [our])) {
    tile(x0, 384, x1, 444, s)
  }
  for (x0, x1, s) in ((214, 298, [the]), (698, 766, [in]), (934, 994, [for])) {
    tile(x0, 468, x1, 530, s)
  }
  // 底部一排带叉占位框
  for (x0, x1) in ((106, 190), (216, 302), (328, 472), (494, 578), (600, 684),
      (704, 788), (814, 930), (936, 990)) {
    xbox(x0, 556, x1, 612)
  }
  // 蓝色手绘轨迹（从左下弯到右上再落到右下方框）
  let bluepts = smooth(((150, 360), (190, 338), (218, 330), (250, 318), (290, 306),
    (322, 280), (350, 240), (384, 218), (420, 208), (470, 203), (500, 214), (505, 250),
    (512, 290), (522, 340), (522, 400), (518, 450), (530, 500), (552, 548), (566, 592),
    (576, 612)), n: 8)
  draw.line(..bluepts, stroke: (paint: rgb("#3040d0"), thickness: 3pt, join: "round"))

  // =================== 画面二（中） ===================
  draw.rect(P(12, 695), P(80, 1020), fill: rgb("#e0e0e0"), stroke: (paint: rgb("#999999"), thickness: 1pt))
  draw.rect(P(88, 700), P(1025, 770), fill: rgb("#e6c8e6"), stroke: (paint: rgb("#b090b0"), thickness: 1.4pt))
  // 黄色插入位置标记
  draw.rect(P(532, 701), P(570, 769), fill: rgb("#f0e890"), stroke: none)
  for (xx, s) in ((160, [the]), (296, [constitution]), (480, [is]), (614, [be]),
      (746, [worked]), (888, [out]), (986, [but])) {
    pw(xx, 740, s)
  }
  draw.rect(P(88, 770), P(1025, 1020), fill: white, stroke: (paint: rgb("#999999"), thickness: 1.4pt))
  draw.rect(P(1025, 695), P(1095, 1020), fill: rgb("#e0e0e0"), stroke: (paint: rgb("#999999"), thickness: 1pt))
  draw.line(P(1030, 1016), P(1066, 1000), P(1066, 1016), fill: ink, stroke: none, close: true)
  draw.line(P(12, 1016), P(60, 1000), P(60, 1016), fill: rgb("#888888"), stroke: none, close: true)
  // 第一行绿色候选词
  for (x0, x1, s) in ((106, 182, [the]), (218, 416, [constitution]), (448, 532, [is]),
      (550, 632, [be]), (658, 794, [worked]), (806, 878, [out]), (906, 994, [but])) {
    tile(x0, 800, x1, 862, s, fill: green-t.fill, stroke-c: green-t.stroke.paint)
  }
  // 第二行灰色候选词
  for (x0, x1, s) in ((216, 416, [constitutional]), (558, 634, [to]), (658, 794, [work]),
      (914, 994, [by])) {
    tile(x0, 892, x1, 954, s)
  }
  // 红色插入候选“to”
  tile(510, 852, 590, 914, [to], fill: rgb("#f08060"), stroke-c: rgb("#5a7ab8"))
  // 第三行（底部被裁切的 p / were）
  tile(558, 988, 634, 1020, [p])
  tile(658, 988, 794, 1020, [were])

  // =================== 画面三（下） ===================
  draw.rect(P(14, 1082), P(1180, 1390), fill: rgb("#f4f1c8"), stroke: (paint: rgb("#555555"), thickness: 2pt))
  draw.rect(P(88, 1082), P(1108, 1156), fill: rgb("#e6c8e6"), stroke: (paint: rgb("#b090b0"), thickness: 1.4pt))
  // 黄色高亮“constitutional”
  draw.rect(P(232, 1083), P(452, 1155), fill: rgb("#f0e890"), stroke: none)
  for (xx, s) in ((146, [the]), (340, [constitutional]), (516, [is]), (636, [be]),
      (766, [worked]), (920, [out]), (1034, [but])) {
    pw(xx, 1126, s)
  }
  // 文本输入框
  draw.rect(P(28, 1168), P(592, 1258), fill: white, stroke: (paint: ink, thickness: 2pt))
  draw.content(P(78, 1218), anchor: "west", text(size: 15pt)[constitutional|])
  // OK / Cancel 按钮
  draw.rect(P(604, 1168), P(884, 1258), fill: rgb("#b8c4e8"), stroke: (paint: rgb("#555555"), thickness: 2pt))
  draw.content(P(744, 1216), anchor: "center", text(size: 14pt)[OK])
  draw.rect(P(892, 1168), P(1180, 1258), fill: rgb("#b8c4e8"), stroke: (paint: rgb("#555555"), thickness: 2pt))
  draw.content(P(1036, 1216), anchor: "center", text(size: 14pt)[Cancel])
  // 候选词条
  xbox(36, 1282, 184, 1356)
  for (x0, x1, s) in ((200, 364, [constitute]), (380, 556, [constitutes]),
      (584, 778, [constitution]), (800, 1064, [constitutionality])) {
    tile(x0, 1282, x1, 1356, s, fill: rgb("#dcdcdc"), stroke-c: rgb("#999999"), size: 13pt)
  }
  // 底部一排空白小键
  for k in range(14) {
    let kx = 18 + k * 84
    draw.rect(P(kx, 1368), P(kx + 76, 1388), radius: 4 * u, fill: rgb("#e8e8e8"),
      stroke: (paint: rgb("#bbbbbb"), thickness: 1pt))
  }
}, length: 1cm)
