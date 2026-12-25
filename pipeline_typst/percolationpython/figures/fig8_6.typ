// 图 8.6：左转/右转行走者的示意图
// 黑色线框为走过的格子路径，红色/蓝色箭头表示两条不同的行进轨迹。
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 8.51cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let W = 849
#let H = 602
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)

// 黑色线框：水平线段 (x0, x1, y) 与竖直线段 (y0, y1, x)
#let hsegs = (
  (423,507,12), (259,589,94), (259,589,177), (259,342,259), (505,589,259),
  (12,424,342), (505,836,342), (65,125,372), (147,207,372), (230,290,372),
  (558,618,372), (641,701,372), (723,783,372), (65,125,393), (147,208,393),
  (229,289,393), (312,372,393), (558,618,393), (641,701,393), (723,783,393),
  (12,836,424), (393,454,475), (476,536,475), (177,260,506), (341,589,506), (341,424,588),
)
#let vsegs = (
  (341,424,12), (341,424,95), (341,506,178), (393,454,208), (94,506,260),
  (94,588,342), (475,536,393), (12,178,424), (341,588,424), (65,124,455),
  (12,506,506), (147,207,537), (229,289,537), (311,371,537), (94,506,588),
  (341,424,670), (341,424,753), (341,424,836),
)

// 红色箭头线段（水平向右或竖直向上/向下）
#let red = rgb("#df3224")
#let blue = rgb("#3045a0")

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let st = (thickness: 0.9pt, paint: luma(25))
  for (x0, x1, y) in hsegs { draw.line(P(x0, y), P(x1, y), stroke: st) }
  for (y0, y1, x) in vsegs { draw.line(P(x, y0), P(x, y1), stroke: st) }

  // ---- 红色轨迹箭头 ----
  for (x0, x1, y) in ((311,372,126), (393,455,126), (475,537,126),
      (64,126,372), (147,208,372), (229,291,372),
      (558,619,372), (640,701,372), (722,783,372)) {
    draw.line(P(x0, y), P(x1, y), stroke: (thickness: 1.0pt, paint: red), mark: (end: "stealth"))
  }
  // 左侧竖直向上三段
  for (ya, yb) in ((311, 372), (229, 290), (146, 207)) {
    draw.line(P(290, ya), P(290, yb), stroke: (thickness: 1.0pt, paint: red), mark: (end: "stealth"))
  }
  // 右侧竖直向下三段
  for (ya, yb) in ((146, 207), (228, 290), (311, 372)) {
    draw.line(P(537, ya), P(537, yb), stroke: (thickness: 1.0pt, paint: red), mark: (end: "stealth"))
  }
  // 顶部小竖箭头（上、下各一）
  draw.line(P(454, 126), P(454, 64), stroke: (thickness: 1.0pt, paint: red), mark: (end: "stealth"))
  draw.line(P(476, 64), P(476, 126), stroke: (thickness: 1.0pt, paint: red), mark: (end: "stealth"))

  // ---- 蓝色轨迹箭头 ----
  for (x0, x1) in ((64,126),(147,208),(229,290),(311,372),(393,454),(476,536),(558,619),(640,701),(723,783)) {
    draw.line(P(x0, 393), P(x1, 393), stroke: (thickness: 1.0pt, paint: blue), mark: (end: "stealth"))
  }
  for (x0, x1) in ((393,454),(476,537)) {
    draw.line(P(x0, 475), P(x1, 475), stroke: (thickness: 1.0pt, paint: blue), mark: (end: "stealth"))
  }
  // 左侧下方下行/上行箭头
  draw.line(P(208, 393), P(208, 454), stroke: (thickness: 1.0pt, paint: blue), mark: (end: "stealth"))
  draw.line(P(229, 454), P(229, 393), stroke: (thickness: 1.0pt, paint: blue), mark: (end: "stealth"))
  // 中央下方下行/上行箭头
  draw.line(P(372, 393), P(372, 454), stroke: (thickness: 1.0pt, paint: blue), mark: (end: "stealth"))
  draw.line(P(372, 476), P(372, 537), stroke: (thickness: 1.0pt, paint: blue), mark: (end: "stealth"))
  draw.line(P(399, 537), P(399, 476), stroke: (thickness: 1.0pt, paint: blue), mark: (end: "stealth"))
  draw.line(P(537, 454), P(537, 393), stroke: (thickness: 1.0pt, paint: blue), mark: (end: "stealth"))
})
