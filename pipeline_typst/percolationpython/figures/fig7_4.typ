// 图 7.4：重整化映射 p' = R(p) 的示意图
// 黑色 S 形曲线为 R(p)，虚线为 p'=p、p'=1 与 p=1；红/蓝折线表示 p<p* 与 p>p* 的两次迭代。
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 11cm, height: 10.44cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let W = 985
#let H = 935
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)

// 曲线 R(p) 的像素坐标（由原图逐点量取；起点 (106,870)，终点 (887,89)）
#let curve = (
  (106, 870), (130, 864), (150, 856), (170, 848), (190, 839), (210, 830),
  (230, 820), (250, 809), (270, 797), (290, 784), (310, 770), (330, 755),
  (350, 739), (370, 721), (390, 702), (410, 682), (430, 659), (450, 634),
  (470, 607), (490, 577), (510, 542), (530, 502), (550, 453), (570, 396),
  (590, 357), (610, 325), (630, 292), (650, 266), (670, 243), (690, 221),
  (710, 202), (730, 184), (750, 168), (770, 154), (790, 140), (810, 128),
  (830, 118), (850, 106), (870, 97), (887, 89),
)
#let red = rgb("#df3224")
#let blue = rgb("#3045a0")

// 画带两端箭头的竖直线段
#let varrow(x, y1, y2, col) = {
  draw.line(P(x, y1), P(x, y2), stroke: (thickness: 1.0pt, paint: col),
    mark: (start: "stealth", end: "stealth"))
}

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴（带箭头）
  draw.line(P(106, 870), P(965, 870), stroke: (thickness: 1.4pt, paint: black), mark: (end: "stealth"))
  draw.line(P(106, 870), P(106, 12), stroke: (thickness: 1.4pt, paint: black), mark: (end: "stealth"))

  // 虚线：对角线 p'=p、水平 p'=1、竖直 p=1
  let dash = (thickness: 1.1pt, paint: black, dash: (7pt, 5pt))
  draw.line(P(106, 870), P(887, 89), stroke: dash)
  draw.line(P(106, 89), P(887, 89), stroke: dash)
  draw.line(P(887, 89), P(887, 870), stroke: dash)

  // 映射曲线 R(p)
  draw.line(..curve.map(p => P(p.at(0), p.at(1))), stroke: (thickness: 1.3pt, paint: black))

  // 不动点 p* 的竖直实线
  draw.line(P(564, 419), P(564, 870), stroke: (thickness: 1.1pt, paint: black))

  // ---- 红色迭代折线（p < p*）：竖直双箭头向曲线，水平左向箭头回到对角线 ----
  varrow(498, 870, 565, red)
  draw.line(P(498, 565), P(409, 565), stroke: (thickness: 1.0pt, paint: red), mark: (end: "stealth"))
  varrow(409, 565, 683, red)
  draw.line(P(409, 683), P(290, 683), stroke: (thickness: 1.0pt, paint: red), mark: (end: "stealth"))
  varrow(290, 683, 784, red)
  draw.line(P(290, 784), P(189, 784), stroke: (thickness: 1.0pt, paint: red), mark: (end: "stealth"))
  varrow(189, 784, 840, red)
  draw.line(P(189, 840), P(133, 840), stroke: (thickness: 1.0pt, paint: red), mark: (end: "stealth"))
  draw.content(P(395, 808), text(size: 14pt, fill: red)[$p' < p$])

  // ---- 蓝色迭代折线（p > p*）：竖直双箭头向曲线，水平右向箭头回到对角线 ----
  varrow(612, 870, 320, blue)
  draw.line(P(612, 320), P(655, 320), stroke: (thickness: 1.0pt, paint: blue), mark: (end: "stealth"))
  varrow(655, 320, 260, blue)
  draw.line(P(655, 260), P(716, 260), stroke: (thickness: 1.0pt, paint: blue), mark: (end: "stealth"))
  varrow(716, 260, 197, blue)
  draw.line(P(716, 197), P(780, 197), stroke: (thickness: 1.0pt, paint: blue), mark: (end: "stealth"))
  varrow(780, 197, 147, blue)
  draw.line(P(780, 147), P(830, 147), stroke: (thickness: 1.0pt, paint: blue), mark: (end: "stealth"))
  varrow(830, 147, 116, blue)
  draw.line(P(830, 116), P(861, 116), stroke: (thickness: 1.0pt, paint: blue), mark: (end: "stealth"))
  draw.content(P(750, 282), text(size: 14pt, fill: blue)[$p' > p$])

  // 文字标注
  draw.content(P(30, 40), text(size: 14pt)[$R(p)$])
  draw.content(P(76, 92), text(size: 12pt)[$1$])
  draw.content(P(565, 905), text(size: 12pt)[$p^*$])
  draw.content(P(886, 905), text(size: 12pt)[$1$])
  draw.content(P(955, 905), text(size: 14pt)[$p$])
})
