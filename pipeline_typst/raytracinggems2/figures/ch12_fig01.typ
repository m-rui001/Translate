// ============================================================
// 图 12-1：运动包围盒层次（BVH）在 t=0 与 t=1 的树结构及中间时间
// 左：t=0 的蓝盒树；右：t=1 的树；中间灰色虚线框为 t=0.42 的运动包围盒。
// 坐标沿用原图 849×487 像素。
// ============================================================
#set page(width: 849pt, height: 487pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let boxblue = rgb(187, 197, 242)
#let edgeblue = rgb(96, 122, 190)
#let graybox = rgb(207, 207, 207)
#let red = rgb(215, 45, 55)

// 节点盒子
#let node(x0, y0, x1, y1, fill, edge: edgeblue, dash: none) = {
  let st = if dash == none { 1.6pt + edge } else { (paint: edge, thickness: 1.6pt, dash: dash) }
  draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: st)
}
// 箭头
#let arr(x0, y0, x1, y1, dash: none, w: 1.5pt, scale: 0.6) = {
  let st = if dash == none { w + black } else { (paint: black, thickness: w, dash: dash) }
  draw.line(P(x0, y0), P(x1, y1), stroke: st, mark: (end: "stealth", scale: scale, fill: black))
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 487), fill: white, stroke: none)

  // ---------- 左侧 t=0 树 ----------
  node(140, 100, 260, 172, boxblue)
  node(38, 268, 156, 342, boxblue)
  node(228, 268, 346, 342, boxblue)
  arr(200, 172, 120, 266)
  arr(205, 172, 280, 266)
  arr(75, 342, 38, 438, dash: "dashed", scale: 0.55)
  arr(115, 342, 168, 438, dash: "dashed", scale: 0.55)
  arr(262, 342, 228, 438, dash: "dashed", scale: 0.55)
  arr(310, 342, 372, 438, dash: "dashed", scale: 0.55)
  draw.content(P(200, 74), anchor: "center", text(size: 22pt, fill: red)[t = 0])

  // ---------- 右侧 t=1 树 ----------
  node(606, 86, 736, 158, boxblue)
  node(512, 236, 616, 302, graybox, edge: edgeblue)
  node(710, 236, 814, 302, graybox, edge: edgeblue)
  arr(660, 158, 575, 234)
  arr(680, 158, 755, 234)
  arr(548, 302, 522, 378, dash: "dashed", scale: 0.55)
  arr(580, 302, 600, 378, dash: "dashed", scale: 0.55)
  arr(740, 302, 715, 378, dash: "dashed", scale: 0.55)
  arr(780, 302, 805, 378, dash: "dashed", scale: 0.55)
  draw.content(P(676, 62), anchor: "center", text(size: 22pt, fill: red)[t = 1])

  // ---------- 中间运动包围盒与箭头 ----------
  node(332, 138, 455, 195, graybox, edge: graybox, dash: "dashed")
  // 从 t=0 根盒到中间盒、再到 t=1 根盒的虚线运动轨迹
  draw.line(P(260, 120), P(332, 146), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  draw.line(P(455, 146), P(606, 108), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  draw.line(P(260, 160), P(606, 140), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  // 黑色时间轴箭头（自下向上）
  draw.line(P(416, 468), P(452, 108), stroke: 2.2pt + black, mark: (end: "stealth", scale: 0.85, fill: black))
  draw.content(P(412, 422), anchor: "east", text(size: 22pt, fill: red)[t = 0.42])

  draw.line(P(14, 466), P(836, 466), stroke: 4pt + rgb(0, 71, 49))
})
