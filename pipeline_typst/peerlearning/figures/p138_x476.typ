// 原图 p138_x476.jpeg：职前教师开发与评价教学情境的流程图（黑底灰线）
#set page(width: 14.5cm, height: 14.5 * 296 / 679 * 1cm, margin: 0pt)
#set text(font: "Arial", size: 8.6pt, fill: luma(215))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 679
#let H = 296
#let u = 14.5 / W
#let P(x, y) = (x * u, -y * u)

#let line-c = luma(140)
#let txt-c = luma(215)
#let arrow-c = luma(175)

#let oval(x0, y0, x1, y1, body) = {
  // 用 64 段折线逼近椭圆（CeTZ 0.5.3 无 draw.ellipse）
  let cx = (x0 + x1) / 2
  let cy = (y0 + y1) / 2
  let rx = (x1 - x0) / 2
  let ry = (y1 - y0) / 2
  let pts = range(0, 64).map(i => {
    let t = 2 * calc.pi * i / 64
    P(cx + rx * calc.cos(t), cy + ry * calc.sin(t))
  })
  draw.line(..pts, close: true, fill: black, stroke: 1pt + line-c)
  draw.content(P(cx, cy), text(size: 7.8pt, fill: txt-c, body), anchor: "center")
}
#let box(x0, y0, x1, y1, body) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 7 * u, fill: black, stroke: 1pt + line-c)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: 7.8pt, fill: txt-c, body), anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: black, stroke: none)

  // 椭圆节点
  oval(4, 69, 123, 135, [入门 \ 环节])
  oval(1, 149, 125, 215, [培训 \ 环节])
  oval(176, 232, 298, 288, [专家评估 \ 第一轮])
  oval(380, 14, 476, 70, [同伴 \ 评估])
  oval(356, 205, 478, 268, [专家评估 \ 第二轮])
  oval(530, 120, 657, 175, [表现 \ 徽章])
  oval(537, 232, 655, 290, [情境 \ 选择])

  // 圆角矩形节点
  box(176, 121, 295, 181, [教学情境 \ 第一版])
  box(365, 121, 481, 180, [教学情境 \ 第二版])

  // 起始两条曲线汇入第一版情境
  draw.bezier(P(122, 100), P(176, 148), P(150, 100), P(168, 135), stroke: 1pt + arrow-c)
  draw.bezier(P(124, 182), P(176, 151), P(155, 184), P(168, 162), stroke: 1pt + arrow-c, mark: (end: "stealth", scale: 0.55, fill: arrow-c))

  // 第一版 → 第二版（顶部弧线）
  draw.bezier(P(270, 121), P(365, 135), P(285, 92), P(350, 92), stroke: 1pt + arrow-c, mark: (end: "stealth", scale: 0.55, fill: arrow-c))

  // 纵向与横向短箭头
  draw.line(P(237, 232), P(237, 181), stroke: 1pt + arrow-c, mark: (end: "stealth", scale: 0.55, fill: arrow-c))
  draw.line(P(428, 70), P(428, 121), stroke: 1pt + arrow-c, mark: (end: "stealth", scale: 0.55, fill: arrow-c))
  draw.line(P(417, 205), P(417, 180), stroke: 1pt + arrow-c, mark: (end: "stealth", scale: 0.55, fill: arrow-c))
  draw.bezier(P(481, 138), P(530, 138), P(500, 112), P(516, 118), stroke: 1pt + arrow-c, mark: (end: "stealth", scale: 0.55, fill: arrow-c))

  // 右上：同伴评价 → 表现徽章
  draw.bezier(P(476, 42), P(590, 120), P(535, 42), P(568, 85), stroke: 1pt + arrow-c, mark: (end: "stealth", scale: 0.55, fill: arrow-c))

  // 右下：专家评价第二轮 → 表现徽章
  draw.bezier(P(478, 236), P(587, 175), P(530, 236), P(568, 205), stroke: 1pt + arrow-c, mark: (end: "stealth", scale: 0.55, fill: arrow-c))

  // 表现徽章 → 情境选择（右侧外弧）
  draw.bezier(P(657, 150), P(654, 259), P(675, 175), P(678, 228), stroke: 1pt + arrow-c, mark: (end: "stealth", scale: 0.55, fill: arrow-c))
})
