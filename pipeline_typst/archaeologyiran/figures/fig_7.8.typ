// =====================================================================
// 图 7.8 —— 原始埃兰文献的语义结构与条目顺序
// 原图：figures/fig_7.8.jpg（397×382）
// 左侧为语义结构（Semantic structure）树状框图，右侧虚线框内为
// 条目顺序（Sequence of entries），以箭头对应各语义成分。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 397
#let H = 382
#let u = 12.5 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 12.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.6pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let line = (paint: ink, thickness: 0.65pt)
#let box = (paint: ink, thickness: 0.65pt)

// 空框 + 居中多行文字
#let node(x1, y1, x2, y2, lines) = {
  draw.rect(P(x1, y1), P(x2, y2), stroke: box, fill: white)
  let cx = (x1 + x2) / 2
  let cy = (y1 + y2) / 2
  let n = lines.len()
  for (i, t) in lines.enumerate() {
    draw.content(P(cx, cy + (i - (n - 1) / 2) * 13), text(size: 7.5pt)[#t], anchor: "center")
  }
}
// 带箭头的折线/直线
#let arrow(pts) = {
  let n = pts.len()
  let (x1, y1) = pts.at(n - 2)
  let (x2, y2) = pts.at(n - 1)
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: line)
  let ang = calc.atan2(-(y2 - y1), x2 - x1)
  let a1 = ang + 150deg
  let a2 = ang - 150deg
  draw.line(P(x2, y2), P(x2 + 6 * calc.cos(a1), y2 - 6 * calc.sin(a1)), stroke: line)
  draw.line(P(x2, y2), P(x2 + 6 * calc.cos(a2), y2 - 6 * calc.sin(a2)), stroke: line)
}
// 分叉连接线（无箭头）
#let fork(x, y, targets) = {
  for (tx, ty) in targets { draw.line(P(x, y), P(tx, ty), stroke: line) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  draw.content(P(160, 12), text(size: 9.2pt, weight: "bold")[Semantic 结构], anchor: "center")
  draw.content(P(346, 12), text(size: 9.2pt, weight: "bold")[序列 的 entries], anchor: "center")

  // 右侧虚线框
  draw.rect(P(294, 26), P(396, 380), stroke: (paint: ink, thickness: 0.7pt, dash: (3pt, 2.5pt)))

  // ---------------- 左侧节点 ----------------
  node(2, 46, 82, 66, ("Heading",))
  node(2, 174, 88, 214, ("Individual", "entry(ies)"))
  node(2, 330, 82, 350, ("总计",))

  node(110, 116, 184, 148, ("表意", "记数"))
  node(106, 252, 190, 286, ("数字", "记数"))

  node(206, 88, 288, 120, ("Involved", "person(s)"))
  node(206, 152, 288, 184, ("定量", "器物"))

  node(144, 320, 288, 362, ("Collective", "表意 记数"))
  node(148, 368, 288, 398, ("总计", "数字 记数"))

  // ---------------- 右侧条目框 ----------------
  node(306, 34, 392, 70, ("实质性", "(person/institution)"))
  node(306, 74, 392, 98, ("性质",))
  node(306, 108, 392, 132, ("实质性",))
  node(306, 136, 392, 160, ("性质",))
  node(306, 170, 392, 194, ("实质性",))
  node(306, 198, 392, 222, ("性质",))
  node(306, 236, 392, 256, ("数量",))
  node(306, 288, 392, 324, ("实质性", "(person/institution)"))
  node(306, 334, 392, 360, ("定量", "器物"))
  node(306, 368, 392, 394, ("总计", "quantities"))

  // ---------------- 连线与箭头 ----------------
  // Heading -> 右侧前两个框
  draw.line(P(82, 56), P(206, 56), stroke: line)
  arrow(((206, 56), (306, 48)))
  arrow(((206, 56), (306, 84)))

  // Individual entry(ies) 分叉到 ideographic / numerical
  draw.line(P(88, 194), P(100, 194), stroke: line)
  fork(100, 194, ((110, 132), (110, 269)))
  arrow(((88, 190), (110, 132)))
  arrow(((88, 198), (110, 269)))

  // ideographic notation 分叉到 involved / quantified
  fork(184, 132, ((206, 104), (206, 168)))
  arrow(((184, 128), (206, 104)))
  arrow(((184, 136), (206, 168)))

  // numerical notation -> Quantity
  arrow(((190, 269), (306, 246)))

  // involved person(s) 分叉到 substantive/qualification
  fork(288, 104, ((298, 120), (298, 148)))
  arrow(((288, 100), (306, 120)))
  arrow(((288, 108), (306, 148)))
  // quantified object(s) 分叉到后两个 substantive/qualification
  fork(288, 168, ((298, 182), (298, 210)))
  arrow(((288, 162), (306, 182)))
  arrow(((288, 172), (306, 210)))

  // Quantity 向下虚线箭头
  draw.line(P(349, 256), P(349, 282), stroke: (paint: ink, thickness: 0.6pt, dash: (3pt, 2pt)))
  draw.line(P(349, 282), P(345, 277), stroke: line)
  draw.line(P(349, 282), P(353, 277), stroke: line)

  // Total(s) 分叉到 collective / totaled
  draw.line(P(82, 340), P(98, 340), stroke: line)
  fork(98, 340, ((144, 340), (148, 382)))
  arrow(((84, 336), (144, 340)))
  arrow(((84, 344), (148, 382)))
  // collective -> 两个右侧框
  fork(288, 340, ((298, 306), (298, 348)))
  arrow(((288, 334), (306, 306)))
  arrow(((288, 344), (306, 348)))
  // totaled numerical -> totaled quantities
  arrow(((288, 382), (306, 380)))
})