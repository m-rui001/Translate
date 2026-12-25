// =====================================================================
// 图 7.2  分支定界中解值与上下界随时间收敛示意
// 原图：fig_7_2.png（1032×626 px）。纵轴 Solution Value，横轴 Time。
// 上曲线（蓝方块，新解）下降、下曲线（绿三角，新界）上升，在右端汇合。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 1032
#let H = 626
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let blue = rgb("#1f6fa8")
#let teal = rgb("#1a9e78")

#canvas({
  draw.rect(P(0, 0), P(1032, 626), fill: white, stroke: none)
  // 坐标轴
  draw.line(P(212, 522), P(700, 522), stroke: 1.6pt + black, mark: (end: ">", fill: black, scale: 0.5))
  draw.line(P(212, 522), P(212, 46), stroke: 1.6pt + black, mark: (end: ">", fill: black, scale: 0.5))
  draw.content(P(665, 556), text(size: 13pt)[时间], anchor: "center")
  draw.content(P(192, 190), text(size: 13pt, rotate(-90deg)[解的值]), anchor: "center")
  // 上曲线（新解下界下降）用二次贝塞尔近似：从 (228,68) 经 (300,270) 到 (565,301)
  let up = ()
  for i in range(31) {
    let t = i / 30
    let x = (1 - t) * (1 - t) * 228 + 2 * (1 - t) * t * 300 + t * t * 565
    let y = (1 - t) * (1 - t) * 68 + 2 * (1 - t) * t * 290 + t * t * 301
    up.push(P(x, y))
  }
  draw.line(..up, stroke: 1.4pt + luma(70))
  // 下曲线（新界上升）：从 (228,520) 经 (300,270) 到 (565,301)
  let lo = ()
  for i in range(31) {
    let t = i / 30
    let x = (1 - t) * (1 - t) * 228 + 2 * (1 - t) * t * 330 + t * t * 565
    let y = (1 - t) * (1 - t) * 520 + 2 * (1 - t) * t * 280 + t * t * 301
    lo.push(P(x, y))
  }
  draw.line(..lo, stroke: 1.4pt + luma(70))
  // 解点（蓝方块）
  let sols = ((237, 122), (303, 204), (375, 250), (447, 281))
  for (x, y) in sols { draw.rect(P(x - 7, y - 7), P(x + 7, y + 7), fill: blue, stroke: none) }
  // 界点（绿三角）
  for (x, y) in ((237, 484), (305, 398), (368, 350), (445, 318)) {
    draw.line(P(x, y - 9), P(x + 8, y + 7), P(x - 8, y + 7), close: true, fill: teal, stroke: none)
  }
  // 最优点
  draw.rect(P(559, 294), P(573, 308), fill: teal, stroke: none)
  // 灰色引线：新解 → 右上标签
  let tie(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: 0.6pt + luma(120))
  tie(244, 122, 512, 118)
  tie(310, 204, 512, 118)
  tie(382, 250, 512, 118)
  tie(454, 281, 512, 118)
  draw.content(P(545, 122), text(size: 12pt)[新解], anchor: "west")
  // 新界 → 右下标签
  tie(244, 484, 512, 480)
  tie(312, 398, 512, 480)
  tie(375, 350, 512, 480)
  tie(452, 318, 512, 480)
  draw.content(P(545, 480), text(size: 12pt)[新界], anchor: "west")
  // 最优点标签
  tie(573, 298, 664, 212)
  draw.content(P(672, 204), text(size: 12pt)[Optimal Solution], anchor: "west")
  draw.content(P(672, 230), text(size: 12pt)[and Optimal Bound], anchor: "west")
  // 剩余潜力标注
  draw.line(P(322, 258), P(322, 360), stroke: 0.8pt + luma(100))
  draw.line(P(250, 355), P(720, 176), stroke: 0.8pt + luma(100))
  draw.line(P(322, 310), P(360, 310), stroke: 0.8pt + luma(100))
  draw.line(P(250, 355), P(322, 310), stroke: 0.8pt + luma(100))
  draw.content(P(74, 372), text(size: 12pt)[Remaining], anchor: "west")
  draw.content(P(74, 398), text(size: 12pt)[Potential in], anchor: "west")
  draw.content(P(74, 424), text(size: 12pt)[the System], anchor: "west")
})
