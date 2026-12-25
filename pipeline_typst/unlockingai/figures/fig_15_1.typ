// =====================================================================
// 图 15.1  需求曲线：主产品销售 vs 备件观测需求（SOP / EOP / EDO）
// 原图：fig_15_1.png（956×283 px）。青绿色主产品销售曲线、蓝色备件需求
// 曲线、浅蓝阴影（All-Time Buy 区间）、底部两段箭头与标签。
// 布局按原图像素定位：绘图框 (9,10)-(945,272)、基线 y=210、
// 图例位于右上 (667,35)/(708,74)/(708,114)，避免与 All-Time Buy 框相压。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 956
#let H = 283
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.6pt, lang: "zh")
#let teal = rgb("#3aa88a")
#let blue = rgb("#4a90d9")
#let grid = luma(228)

#let interp(x, pts) = {
  if x <= pts.at(0).at(0) { return pts.at(0).at(1) }
  for i in range(pts.len() - 1) {
    let a = pts.at(i); let b = pts.at(i + 1)
    if x <= b.at(0) {
      let t = (x - a.at(0)) / (b.at(0) - a.at(0))
      return a.at(1) + (b.at(1) - a.at(1)) * t
    }
  }
  pts.at(pts.len() - 1).at(1)
}

#canvas({
  draw.rect(P(0, 0), P(956, 283), fill: white, stroke: none)
  // 坐标映射：数据 x∈[0,50] → 像素 52..902；v=0 基线 y=210，刻度 1.48 px/单位
  let X(x) = 52 + x / 50 * 850
  let Y(v) = 210 - v * 1.48
  // 网格（与原图位置一致）
  for y in (21, 59, 97, 135, 173, 212, 250) {
    draw.line(P(10, y), P(945, y), stroke: 0.35pt + grid)
  }
  for x in (51.5, 173, 294.5, 416, 537.5, 659, 780.5, 902) {
    draw.line(P(x, 10), P(x, 272), stroke: 0.35pt + grid)
  }
  // 主产品销售（青绿）
  let p1 = ((0, 0), (2, 0), (5, 0), (6.5, 2), (9, 32), (11, 68), (12, 98), (13, 115), (14, 104), (16, 87), (18, 70), (20, 56), (23, 42), (26, 33), (29, 26), (32, 21), (36, 15), (41, 10), (46, 7), (50, 6))
  let pts1 = ()
  for i in range(0, 201) {
    let x = i / 201 * 50
    pts1.push(P(X(x), Y(interp(x, p1))))
  }
  // 备件需求（蓝）
  let p2 = ((0, 0), (2, 0), (5, 0), (6.5, 1), (9, 6), (12, 14), (15, 23), (17.5, 33), (20, 31), (22, 28), (25, 22), (28, 17), (31, 12), (35, 8), (40, 5), (45, 3), (50, 2))
  // 阴影：All-Time Buy 区间（x 20..29.5，曲线下方）
  let shade = ()
  for i in range(0, 41) {
    let x = 20 + i / 40 * 9.5
    shade.push(P(X(x), Y(interp(x, p2))))
  }
  shade.push(P(X(29.5), Y(0)))
  shade.push(P(X(20), Y(0)))
  draw.line(..shade, close: true, fill: rgb("#a9d0ea"), stroke: none)
  let pts2 = ()
  for i in range(0, 201) {
    let x = i / 201 * 50
    pts2.push(P(X(x), Y(interp(x, p2))))
  }
  draw.line(..pts2, stroke: 1.6pt + blue)
  draw.line(..pts1, stroke: 1.6pt + teal)
  // 绘图框与底部刻度
  draw.rect(P(9, 10), P(945, 272), stroke: 0.7pt + black)
  for x in (51.5, 294.5, 537.5, 780.5) {
    draw.line(P(x, 272), P(x, 278), stroke: 0.7pt + black)
  }
  // SOP/EOP/EDO 标签框（压在基线上，x 按原图像素）
  let tag(cx, t) = {
    draw.rect(P(cx - 23.5, 203), P(cx + 23.5, 231), fill: white, stroke: 0.7pt + black, radius: 3pt)
    draw.content(P(cx, 217), text(size: 4.6pt)[#t], anchor: "center")
  }
  tag(51.5, [SOP]); tag(392, [EOP]); tag(902, [EDO])
  // 底部阶段箭头与标签
  draw.line(P(48, 264), P(376, 264), stroke: 0.7pt + black, mark: (start: ">", end: ">", fill: black, scale: 0.9))
  draw.content(P(221, 248), text(size: 4.8pt)[批量生产], anchor: "center")
  draw.line(P(390, 264), P(915, 264), stroke: 0.7pt + black, mark: (start: ">", end: ">", fill: black, scale: 0.9))
  draw.content(P(647, 248), text(size: 4.8pt)[停产后续供应], anchor: "center")
  // All-Time Buy 标注框与引线
  draw.line(P(600, 132), P(512, 190), stroke: 0.8pt + black)
  draw.rect(P(511, 102), P(613, 132), fill: white, stroke: 0.7pt + black, radius: 3pt)
  draw.content(P(562, 117), text(size: 4.6pt)[全生命周期采购], anchor: "center")
  // 图例（右上，与原图一致；位于 All-Time Buy 框上方不重叠）
  draw.content(P(667, 35), text(size: 5.6pt)[需求曲线], anchor: "west")
  draw.line(P(668, 74), P(700, 74), stroke: 1.6pt + teal)
  draw.content(P(708, 74), text(size: 4.4pt)[主产品销售], anchor: "west")
  draw.line(P(668, 114), P(700, 114), stroke: 1.6pt + blue)
  draw.content(P(708, 114), text(size: 4.4pt)[观测备件需求], anchor: "west")
})
