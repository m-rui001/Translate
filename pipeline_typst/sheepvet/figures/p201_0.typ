// =====================================================================
// p201_0 —— TCA 循环与糖、脂肪、氨基酸代谢的联系（代谢途径示意图）
// 原图：p201_0.jpg（957×563）
// 内容：糖酵解（葡萄糖→丙酮酸→乙酰辅酶A）、脂肪酸/甘油三酯/乙酸/
//       酮体、乳酸/甘油/氨基酸、丙酸与 TCA 循环各中间产物（草酰乙酸、
//       柠檬酸、α-酮戊二酸、琥珀酸）之间的物质流向；蓝色粗箭头为不可逆
//       或主要流向，双向箭头为可逆途径，浅粉色箭头为回补途径，红色弯箭头
//       表示脱羧/脱氢释放 CO₂ 与 NADH。
// 说明：所有方框、椭圆、箭头与文字位置均按原图像素坐标量取后重绘；
//       原图为立体渐变/阴影风格，此处用同色系扁平色块加圆角边框近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 957
#let H = 563
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

// ---------------- 配色 ----------------
#let ink = rgb("#111111")
#let arrow-blue = rgb("#2e9bd8")
#let arrow-pink = rgb("#f4c2b8")
#let arrow-red = rgb("#b01212")
#let c-yellow = rgb("#f2ea3a")
#let c-yellow-b = rgb("#c9c214")
#let c-pink = rgb("#f58fbe")
#let c-pink-b = rgb("#d94f8a")
#let c-green = rgb("#74cc3a")
#let c-green-b = rgb("#3f9a1a")
#let c-grey = rgb("#a9c0c7")
#let c-grey-b = rgb("#708c94")
#let c-lightblue = rgb("#b9e0ea")
#let c-lightblue-b = rgb("#6da8b8")
#let c-hatch = rgb("#e4f2f7")
#let c-oval = rgb("#f3ede2")
#let c-oval-b = rgb("#d8ccb6")

// ---------------- 绘图辅助 ----------------
// 圆角矩形代谢物框：中心 (cx, cy)、宽 w、高 h，标题与下标分子式
#let metabox(cx, cy, w, h, fill, border, name, formula: none, size: 9pt) = {
  draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), radius: 0.11cm, fill: fill, stroke: 0.8pt + border)
  if formula == none {
    draw.content(P(cx, cy), anchor: "center", text(size: size, weight: "bold", fill: ink, name))
  } else {
    draw.content(P(cx, cy - 7), anchor: "center", text(size: size, weight: "bold", fill: ink, name))
    draw.content(P(cx, cy + 12), anchor: "center", text(size: size - 1pt, weight: "bold", fill: ink, formula))
  }
}

// CO2 / NADH 交叉网纹框
#let co2box(cx, cy, w, h) = {
  draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), radius: 0.05cm, fill: c-hatch, stroke: 0.7pt + rgb("#6f93a3"))
  // 交叉斜线网纹：在框内按网格画小十字斜线（近似原图菱形网纹）
  let m = 5
  let x0 = cx - w / 2 + m
  let x1 = cx + w / 2 - m
  let y0 = cy - h / 2 + m
  let y1 = cy + h / 2 - m
  let nx = calc.floor((x1 - x0) / 7)
  let ny = calc.floor((y1 - y0) / 7)
  for ix in range(0, nx + 1) {
    for iy in range(0, ny + 1) {
      let gx = x0 + ix * 7 + (if calc.rem(iy, 2) == 1 { 3.5 } else { 0 })
      let gy = y0 + iy * 7
      if gx <= x1 {
        draw.line(P(gx - 3, gy - 3), P(gx + 3, gy + 3), stroke: 0.45pt + rgb("#a7c6d2"))
        draw.line(P(gx - 3, gy + 3), P(gx + 3, gy - 3), stroke: 0.45pt + rgb("#a7c6d2"))
      }
    }
  }
  draw.content(P(cx, cy - 7.5), anchor: "center", text(size: 6.2pt, weight: "bold", fill: ink, [CO#sub[2]]))
  draw.content(P(cx, cy + 7.5), anchor: "center", text(size: 6.2pt, weight: "bold", fill: ink, [NADH]))
}

// 浅色椭圆（汇入前体池）
#let oval(cx, cy, rx, ry, lines, size: 9pt) = {
  draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: c-oval, stroke: 0.7pt + c-oval-b)
  let n = lines.len()
  for (i, l) in lines.enumerate() {
    draw.content(P(cx, cy + (i - (n - 1) / 2) * 20), anchor: "center", text(size: size, weight: "bold", fill: ink, l))
  }
}

// 蓝色粗箭头（沿路径折线/曲线）
#let blue-arrow(pts, both: false) = {
  let m = if both { (start: "stealth", end: "stealth", scale: 0.58, fill: arrow-blue) } else { (end: "stealth", scale: 0.58, fill: arrow-blue) }
  if pts.len() == 2 {
    draw.line(P(pts.at(0).at(0), pts.at(0).at(1)), P(pts.at(1).at(0), pts.at(1).at(1)), stroke: 3.1pt + arrow-blue, mark: m)
  } else {
    draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: 3.1pt + arrow-blue, mark: m)
  }
}

// 浅粉色回补箭头
#let pink-arrow(pts) = {
  let m = (end: "stealth", scale: 0.55, fill: arrow-pink)
  if pts.len() == 2 {
    draw.line(P(pts.at(0).at(0), pts.at(0).at(1)), P(pts.at(1).at(0), pts.at(1).at(1)), stroke: 2.6pt + arrow-pink, mark: m)
  } else {
    draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: 2.6pt + arrow-pink, mark: m)
  }
}

// 红色脱羧弯箭头
#let red-arrow(pts) = {
  draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: 2.4pt + arrow-red, mark: (end: "stealth", scale: 0.55, fill: arrow-red))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 浅粉色回补途径（先画，压在方框之下） ----------------
  pink-arrow(((128, 190), (140, 172), (154, 156)))
  pink-arrow(((158, 318), (170, 310), (181, 303)))
  pink-arrow(((490, 514), (367, 514), (367, 478)))

  // ---------------- 蓝色物质流箭头 ----------------
  blue-arrow(((113, 55), (134, 111)), both: true)                 // 葡萄糖 ⇄ 丙酮酸
  blue-arrow(((216, 114), (351, 97)))                             // 丙酮酸 → 乙酰辅酶A
  blue-arrow(((150, 158), (186, 262)), both: true)                // 丙酮酸 ⇄ 草酰乙酸
  blue-arrow(((361, 122), (323, 136), (312, 164), (334, 193), (376, 211), (404, 219))) // 乙酰辅酶A → 柠檬酸
  blue-arrow(((318, 188), (294, 214), (270, 245), (253, 270)))    // 分支 → 草酰乙酸
  blue-arrow(((488, 102), (805, 218)), both: true)                // 乙酰辅酶A ⇄ 乙酸
  blue-arrow(((882, 56), (882, 108)), both: true)                 // 甘油三酯 ⇄ 脂肪酸
  blue-arrow(((882, 153), (882, 213)), both: true)                // 脂肪酸 ⇄ 乙酸
  blue-arrow(((882, 257), (882, 307)), both: true)                // 乙酸 ⇄ 酮体
  // TCA 循环
  blue-arrow(((497, 282), (538, 294), (561, 322), (557, 350), (543, 372), (526, 375))) // 柠檬酸 → α-酮戊二酸
  blue-arrow(((503, 417), (498, 452), (474, 487), (422, 491)))    // α-酮戊二酸 → 琥珀酸
  blue-arrow(((313, 470), (276, 485), (236, 476), (207, 438), (198, 388), (200, 329))) // 琥珀酸 → 草酰乙酸

  // ---------------- 红色 CO₂ / NADH 释放箭头 ----------------
  red-arrow(((248, 94), (255, 110), (275, 116), (291, 105), (294, 82)))
  red-arrow(((553, 268), (548, 292), (565, 310), (598, 318)))
  red-arrow(((512, 432), (518, 462), (535, 484), (548, 491)))

  // ---------------- 代谢物方框 ----------------
  metabox(100, 32, 100, 40, c-yellow, c-yellow-b, [葡萄糖], formula: [C#sub[6]], size: 9.2pt)
  co2box(282, 57, 74, 34)
  metabox(422, 101.5, 116, 40, c-pink, c-pink-b, [乙酰辅酶A], formula: [C#sub[2]], size: 8.6pt)
  metabox(881.5, 33.5, 119, 39, c-yellow, c-yellow-b, [甘油三酯], size: 8.6pt)
  metabox(881, 131, 120, 40, c-yellow, c-yellow-b, [脂肪酸], formula: [C#sub[16–18]], size: 8.6pt)
  metabox(881.5, 235, 117, 40, c-pink, c-pink-b, [乙酸], formula: [C#sub[2]], size: 9.2pt)
  metabox(881.5, 334.5, 133, 51, c-lightblue, c-lightblue-b, [酮体], formula: [C#sub[4]], size: 9pt)
  metabox(147.5, 133, 117, 40, c-green, c-green-b, [丙酮酸], formula: [C#sub[3]], size: 9.2pt)
  metabox(243.5, 301, 121, 44, c-grey, c-grey-b, [草酰乙酸], formula: [C#sub[4]], size: 9.2pt)
  metabox(459.5, 256, 105, 50, c-lightblue, c-lightblue-b, [柠檬酸], formula: [C#sub[6]], size: 9.2pt)
  metabox(527.5, 397, 137, 42, c-yellow, c-yellow-b, [α-酮戊二酸], formula: [C#sub[5]], size: 8.4pt)
  metabox(362, 480, 102, 44, c-grey, c-grey-b, [琥珀酸], formula: [C#sub[4]], size: 9.2pt)
  co2box(638, 318.5, 72, 31)
  co2box(584.5, 476.5, 71, 33)

  // ---------------- 前体池椭圆 ----------------
  oval(80, 227, 76, 38, ([乳酸], [甘油], [氨基酸]), size: 9pt)
  oval(101, 348, 82, 32, ([氨基酸],), size: 9.2pt)
  oval(553, 516, 82, 30, ([丙酸],), size: 9.6pt)

  // ---------------- 循环名称 ----------------
  draw.content(P(380, 338), anchor: "center", text(size: 11pt, weight: "bold", fill: ink, [TCA 循环]))
})
