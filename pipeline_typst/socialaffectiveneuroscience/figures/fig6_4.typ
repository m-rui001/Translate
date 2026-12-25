// =====================================================================
// 图 6.4 —— 按性别与面部表情类型的 P1 成分平均潜伏期
// 原图：fig6_4.png（600×412 px）
// 左：P1 latency 折线图（Women/Men，DISTRESS 实线蓝、NEUTRAL 虚线红，
// 均带 ±SD 误差棒）；右：DISTRESS 与 NEUTRAL 婴儿面部表情照片（矢量示意）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let PW = 600
#let PH = 412
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 8.6pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let c-blue = rgb("#1f4e9c")
#let c-red = rgb("#c00000")

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 左图：折线图 ----------
  draw.content(P(200, 18), text(size: 8.8pt)[P1 潜伏期], anchor: "center")
  draw.content(P(200, 40), text(size: 8.8pt)[性别效应], anchor: "center")
  draw.content(P(200, 61), text(size: 8.6pt)[F1,38=7.56; p\<0.009], anchor: "center")

  let vy(v) = 360 - (v - 102) / 20 * 290
  // 坐标轴与网格
  draw.rect(P(100, 70), P(345, 360), fill: none, stroke: (paint: black, thickness: 1.2pt))
  for i in range(0, 11) {
    let v = 102 + i * 2
    let y = vy(v)
    draw.line(P(100, y), P(345, y), stroke: (paint: rgb("#dddddd"), thickness: 0.6pt))
    draw.line(P(94, y), P(100, y), stroke: (paint: black, thickness: 1pt))
    draw.content(P(88, y), text(size: 8.2pt)[#v], anchor: "east")
  }
  draw.content(P(52, 215), rotate(-90deg, reflow: true, text(size: 9pt)[潜伏期（ms）]), anchor: "center")
  draw.content(P(175, 385), text(size: 9pt)[女性], anchor: "center")
  draw.content(P(285, 385), text(size: 9pt)[男性], anchor: "center")

  // 数据点与误差棒
  let data = (
    (175, 108.2, 3.7, c-blue), (285, 114.3, 3.5, c-blue),
    (175, 112.7, 4.0, c-red), (285, 115.5, 3.8, c-red),
  )
  // 折线
  draw.line(P(175, vy(108.2)), P(285, vy(114.3)), stroke: (paint: c-blue, thickness: 1.6pt))
  draw.line(P(175, vy(112.7)), P(285, vy(115.5)), stroke: (paint: c-red, thickness: 1.6pt, dash: (4pt, 3pt)))
  for (x, v, err, col) in data {
    draw.line(P(x, vy(v + err)), P(x, vy(v - err)), stroke: (paint: col, thickness: 1.4pt))
    draw.line(P(x - 6, vy(v + err)), P(x + 6, vy(v + err)), stroke: (paint: col, thickness: 1.4pt))
    draw.line(P(x - 6, vy(v - err)), P(x + 6, vy(v - err)), stroke: (paint: col, thickness: 1.4pt))
    draw.circle(P(x, vy(v)), radius: 3 * u, fill: white, stroke: (paint: col, thickness: 1.4pt))
  }

  // 图例
  draw.line(P(352, 305), P(382, 305), stroke: (paint: c-blue, thickness: 1.6pt))
  draw.line(P(360, 299), P(360, 311), stroke: (paint: c-blue, thickness: 1.2pt))
  draw.line(P(352, 311), P(368, 311), stroke: (paint: c-blue, thickness: 1.2pt))
  draw.line(P(368, 299), P(382, 299), stroke: (paint: c-blue, thickness: 1.2pt))
  draw.content(P(386, 305), text(size: 8pt)[痛苦], anchor: "west")
  draw.line(P(352, 332), P(382, 332), stroke: (paint: c-red, thickness: 1.6pt, dash: (4pt, 3pt)))
  draw.line(P(360, 326), P(360, 338), stroke: (paint: c-red, thickness: 1.2pt))
  draw.line(P(352, 338), P(368, 338), stroke: (paint: c-red, thickness: 1.2pt))
  draw.line(P(368, 326), P(382, 326), stroke: (paint: c-red, thickness: 1.2pt))
  draw.content(P(386, 332), text(size: 8pt)[中性], anchor: "west")

  // ---------- 右上：DISTRESS 婴儿面孔（灰阶矢量示意） ----------
  draw.rect(P(455, 8), P(585, 165), fill: rgb("#1c1c1c"), stroke: none)
  // 面部轮廓与头部
  draw.line(P(520, 20), P(555, 28), P(575, 60), P(580, 105), P(565, 142), P(530, 160), P(490, 158),
    P(465, 135), P(458, 95), P(466, 55), P(488, 28), close: true, fill: rgb("#c9c9c9"), stroke: none)
  // 额头/头发细节
  draw.line(P(478, 45), P(510, 30), P(548, 38), P(566, 60), stroke: (paint: rgb("#8c8c8c"), thickness: 3pt))
  // 皱起的眉眼
  draw.line(P(484, 84), P(501, 92), stroke: (paint: rgb("#3a3a3a"), thickness: 2.4pt))
  draw.line(P(534, 92), P(552, 84), stroke: (paint: rgb("#3a3a3a"), thickness: 2.4pt))
  draw.line(P(490, 96), P(502, 98), stroke: (paint: rgb("#2a2a2a"), thickness: 2pt))
  draw.line(P(532, 98), P(544, 96), stroke: (paint: rgb("#2a2a2a"), thickness: 2pt))
  // 鼻子与哭的口
  draw.bezier(P(516, 100), P(524, 116), P(518, 108), P(522, 112), stroke: (paint: rgb("#777777"), thickness: 1.4pt))
  draw.circle(P(520, 130), radius: (12 * u, 9 * u), fill: rgb("#4a3030"), stroke: (paint: rgb("#7a5a5a"), thickness: 1.2pt))
  draw.content(P(520, 188), text(size: 8.6pt)[痛苦], anchor: "center")

  // ---------- 右下：NEUTRAL 婴儿面孔（灰阶矢量示意） ----------
  draw.rect(P(455, 205), P(585, 370), fill: rgb("#1c1c1c"), stroke: none)
  draw.line(P(520, 216), P(555, 225), P(575, 258), P(580, 300), P(565, 338), P(532, 358), P(492, 357),
    P(468, 336), P(460, 296), P(466, 252), P(486, 224), close: true, fill: rgb("#dedede"), stroke: none)
  // 短发
  draw.line(P(478, 242), P(512, 224), P(550, 234), P(568, 256), stroke: (paint: rgb("#8c8c8c"), thickness: 3pt))
  // 大而圆的眼睛
  draw.circle(P(495, 282), radius: (10 * u, 8 * u), fill: rgb("#3a3a3a"), stroke: none)
  draw.circle(P(546, 282), radius: (10 * u, 8 * u), fill: rgb("#3a3a3a"), stroke: none)
  draw.circle(P(498, 280), radius: 2.4 * u, fill: white, stroke: none)
  draw.circle(P(549, 280), radius: 2.4 * u, fill: white, stroke: none)
  // 鼻子与闭合的嘴
  draw.bezier(P(516, 295), P(525, 318), P(520, 306), P(522, 312), stroke: (paint: rgb("#999999"), thickness: 1.4pt))
  draw.line(P(509, 334), P(524, 337), P(538, 332), stroke: (paint: rgb("#6a6a6a"), thickness: 1.8pt))
  draw.content(P(520, 392), text(size: 8.6pt)[中性], anchor: "center")
})
