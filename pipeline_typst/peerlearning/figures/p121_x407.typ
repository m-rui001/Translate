// 原图 p121_x407.jpeg：反馈寻求网络与协作行为中的“小步”变化示意图
#set page(width: 15cm, height: 15 * 300 / 680 * 1cm, margin: 0pt)
#set text(font: "Arial", size: 8.6pt, fill: black)
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 680
#let H = 300
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)

#let node(x, y, label, halo: none) = {
  if halo != none {
    // 节点柔光光晕（三层半透明圆）
    draw.circle(P(x, y), radius: 26 * u, fill: halo.transparentize(82%), stroke: none)
    draw.circle(P(x, y), radius: 22 * u, fill: halo.transparentize(70%), stroke: none)
    draw.circle(P(x, y), radius: 18.5 * u, fill: halo.transparentize(55%), stroke: none)
  }
  draw.circle(P(x, y), radius: 16 * u, fill: white, stroke: 1.1pt + black)
  draw.content(P(x, y - 0.5), text(size: 12pt, font: "Times New Roman", style: "italic", fill: black, label), anchor: "center")
}

#let badge(x0, y0, num) = {
  draw.rect(P(x0, y0), P(x0 + 22, y0 + 21), fill: black, stroke: none)
  draw.content(P(x0 + 11, y0 + 10.5), text(size: 11pt, weight: "bold", fill: white, num), anchor: "center")
}

#let arrow(a, b, dashed: false, mark: "stealth") = {
  let st = if dashed { (paint: black, thickness: 1.6pt, dash: (4pt, 3pt)) } else { 1.6pt + black }
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st, mark: (end: mark, scale: 0.55, fill: black))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 两个浅灰圆角背景面板
  draw.rect(P(0, 0), P(316, 299), radius: 26 * u, fill: rgb("#f4f4f2"), stroke: none)
  draw.rect(P(363, 0), P(679, 299), radius: 26 * u, fill: rgb("#f4f4f2"), stroke: none)

  // 左面板标题
  draw.content(P(158, 12), text(size: 9pt, weight: "bold", fill: black)[反馈寻求网络中的 \ 小步], anchor: "center")

  // ---- 左上：寻求反馈网络 ----
  node(42, 78, [i])
  node(108, 78, [j], halo: rgb("#6f93e8"))
  node(75, 139, [k])
  arrow((58, 78), (91, 78))
  draw.line(P(51, 89), P(66, 125), stroke: 1.6pt + black, mark: (end: "stealth", scale: 0.55, fill: black))
  draw.line(P(66, 125), P(51, 89), stroke: 1.6pt + black, mark: (end: "stealth", scale: 0.55, fill: black))

  // 左上 → 右上 的黑色粗箭头
  draw.line(P(159, 112), P(176, 112), stroke: 3pt + black, mark: (end: "stealth", scale: 1.0, fill: black))

  // ---- 右上：关系变化 ----
  node(208, 78, [i])
  node(274, 78, [j], halo: rgb("#6f93e8"))
  node(240, 139, [k])
  arrow((224, 78), (257, 78))
  draw.line(P(217, 89), P(232, 125), stroke: 1.6pt + black, mark: (end: "stealth", scale: 0.55, fill: black))
  draw.line(P(232, 125), P(217, 89), stroke: 1.6pt + black, mark: (end: "stealth", scale: 0.55, fill: black))
  arrow((246, 126), (270, 92), dashed: true)

  // ---- 左下：协作行为网络 ----
  node(42, 211, [i], halo: rgb("#ee8c38"))
  node(108, 211, [j])
  node(75, 272, [k])
  arrow((58, 211), (91, 211))
  draw.line(P(51, 222), P(66, 258), stroke: 1.6pt + black, mark: (end: "stealth", scale: 0.55, fill: black))
  draw.line(P(66, 258), P(51, 222), stroke: 1.6pt + black, mark: (end: "stealth", scale: 0.55, fill: black))

  draw.line(P(159, 248), P(176, 248), stroke: 3pt + black, mark: (end: "stealth", scale: 1.0, fill: black))

  // ---- 右下：策略行为变化 ----
  node(207, 211, [i], halo: rgb("#ee8c38"))
  node(274, 211, [j])
  node(240, 272, [k])
  arrow((223, 211), (256, 211), dashed: true)
  draw.line(P(216, 222), P(232, 258), stroke: 1.6pt + black, mark: (end: "stealth", scale: 0.55, fill: black))
  draw.line(P(232, 258), P(216, 222), stroke: 1.6pt + black, mark: (end: "stealth", scale: 0.55, fill: black))

  // 右面板标题
  draw.content(P(521, 12), text(size: 9pt, weight: "bold", fill: black)[协作行为中的 \ 小步], anchor: "center")

  // ---- 右面板：合作分数随小步变化 ----
  node(395, 187, [i])
  badge(413, 146, [5])
  draw.line(P(413, 165), P(402, 174), stroke: 1.2pt + black)

  draw.line(P(442, 187), P(468, 187), stroke: 3pt + black, mark: (end: "stealth", scale: 1.0, fill: black))

  node(527, 113, [i])
  badge(546, 71, [6])
  draw.line(P(546, 91), P(535, 99), stroke: 1.2pt + black)
  draw.content(P(585, 82), text(size: 8.4pt, fill: black, "提升"), anchor: "west")

  node(528, 187, [i])
  badge(546, 146, [5])
  draw.line(P(546, 165), P(535, 173), stroke: 1.2pt + black)
  draw.content(P(585, 156), text(size: 8.4pt, fill: black, "不变"), anchor: "west")

  node(528, 262, [i])
  badge(546, 221, [4])
  draw.line(P(546, 240), P(535, 248), stroke: 1.2pt + black)
  draw.content(P(585, 227), text(size: 8.4pt, fill: black, "下降"), anchor: "west")
})
