// =====================================================================
// 图 7.2 —— 2023–2030 年电池技术就绪/成熟度路线图（CeTZ 手工重绘）
// 原图：figures/fig7.2.png（1382×767 px）
// 横轴为年份（2023–2030），左侧为技术方向；
// 灰色横条表示时间跨度，彩色方块内的数字表示成熟度等级（TRL 3–7）。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1382
#let H = 767
#let u = 16.2 / W
#set page(width: 16.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.7pt, fill: black, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 颜色
#let c-head = rgb("#a6a6a6")
#let c-boxfill = rgb("#d6e8f8")
#let c-boxstroke = rgb("#8fb0d4")
#let c-bar = rgb("#c6c6c6")
#let c-y = rgb("#f5b21a")
#let c-o = rgb("#e86f1a")
#let c-b = rgb("#2f5fa8")
#let c-r = rgb("#f05a5a")

// 年份表头：8 个等宽单元格（2023–2030）
#let yx0 = 238
#let ystep = 142.5

// 左侧每个技术行的圆角框
#let tech-box(y0, body) = {
  draw.rect(P(4, y0), P(216, y0 + 70), fill: c-boxfill, stroke: 1.2pt + c-boxstroke, radius: 14 * u * 1cm)
  draw.content(P(110, y0 + 35), text(size: 6.6pt, body), anchor: "center")
}

// 成熟度方块：中心 (cx, cy)，数字 n，颜色 col
#let trl(cx, cy, n, col) = {
  draw.rect(P(cx - 16, cy - 16), P(cx + 16, cy + 16), fill: col, stroke: none)
  draw.content(P(cx, cy), text(size: 8.2pt, fill: white, weight: "bold", str(n)), anchor: "center")
}

// 灰色时间横条
#let bar(xa, xb, cy) = {
  draw.rect(P(xa, cy - 8), P(xb, cy + 8), fill: c-bar, stroke: none)
}

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 年份表头 ----------------
  for i in range(8) {
    let xa = yx0 + ystep * i
    let xb = xa + ystep
    draw.rect(P(xa, 5), P(xb, 72), fill: c-head, stroke: 1pt + white)
    draw.content(P((xa + xb) / 2, 38), text(size: 7.8pt, fill: white, weight: "bold", str(2023 + i)), anchor: "center")
  }

  // ---------------- 左侧技术名称框 ----------------
  let row-y = (100, 185, 270, 355, 440, 525, 610, 696)
  tech-box(row-y.at(0), [第 3 代锂离子 \ 动力电池])
  tech-box(row-y.at(1), [第 4 代锂离子 \ 动力电池])
  tech-box(row-y.at(2), [第 5 代锂离子 \ 动力电池])
  tech-box(row-y.at(3), [锂离子 \ 储能应用])
  tech-box(row-y.at(4), [改进型固态 \ 电池（SSB）])
  tech-box(row-y.at(5), [锂离子可持续 \ 加工技术])
  tech-box(row-y.at(6), [先进 \ 数字孪生])
  tech-box(row-y.at(7), [电池单体 \ 智能功能集成])

  // ---------------- 横条与成熟度方块 ----------------
  // 第 1 行：Gen. 3
  let c1 = 140
  bar(240, 580, c1)
  trl(248, c1, 3, c-y)
  trl(587, c1, 7, c-b)

  // 第 2 行：Gen. 4（带年份内子代标注）
  let c2 = 225
  bar(240, 1250, c2)
  trl(248, c2, 3, c-y)
  trl(377, c2, 5, c-o)
  trl(660, c2, 5, c-o)
  trl(806, c2, 7, c-b)
  trl(950, c2, 7, c-b)
  trl(1247, c2, 7, c-b)
  // 子代标签（位于横条上方）
  draw.content(P(377, 193), text(size: 6.5pt)[第 4a-b 代], anchor: "center")
  draw.content(P(660, 193), text(size: 6.5pt)[第 4c 代], anchor: "center")
  draw.content(P(806, 193), text(size: 6.5pt)[第 4a 代], anchor: "center")
  draw.content(P(950, 193), text(size: 6.5pt)[第 4b 代], anchor: "center")
  draw.content(P(1250, 193), text(size: 6.5pt)[第 4c 代], anchor: "center")

  // 第 3 行：Gen. 5
  let c3 = 310
  bar(365, 1250, c3)
  trl(377, c3, 3, c-y)
  trl(812, c3, 5, c-o)
  trl(1247, c3, 7, c-b)

  // 第 4 行：固定式储能
  let c4 = 395
  bar(365, 812, c4)
  trl(377, c4, 5, c-o)
  trl(806, c4, 7, c-b)

  // 第 5 行：固态电池
  let c5 = 480
  bar(240, 1247, c5)
  trl(1247, c5, 7, c-b)

  // 第 6 行：可持续锂加工
  let c6 = 565
  bar(240, 1247, c6)
  trl(1247, c6, 7, c-b)

  // 第 7 行：数字孪生
  let c7 = 650
  bar(240, 950, c7)
  trl(950, c7, 5, c-o)

  // 第 8 行：智能功能集成
  let c8 = 735
  bar(240, 1093, c8)
  trl(1093, c8, 6, c-r)
})
