// =====================================================================
// 图 9.8 -- 领头链与滞后链的疑问(Leading vs Lagging Strand Question)
// 原图:figures/fig_9.8.png(1254×698)
// 复制叉处一条新生链(红箭头)可连续合成,另一条模板链(下方蓝线)
// 方向相反,形成"?"——引出冈崎片段假说。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1254
#let H = 698
#let U = 0.03 * 1cm
#let P(x, y) = (x * U, -y * U)
#let bluec = rgb("#0000cc")
#let redc = rgb("#dd0000")

#canvas({
  draw.rect((0, 0), (W * U, -H * U), fill: white, stroke: none)

  // 顶部两行问题
  draw.content(P(620, 45), text(size: 25.19pt, weight: "bold")[
    If one new DNA strand at an RF is synthesized #emph[不停的], what
  ])
  draw.content(P(620, 95), text(size: 25.19pt, weight: "bold")[
    about the DNA against the opposite template?
  ])

  // 复制叉骨架:右侧水平双链 + 左上臂 + 左下臂
  // 右侧水平双链(上下两条蓝线)
  draw.line(P(825, 400), P(990, 400), stroke: (paint: bluec, thickness: 3pt))
  draw.line(P(825, 418), P(990, 418), stroke: (paint: bluec, thickness: 3pt))
  // 上方臂:两条模板蓝线之一(通向 3' 端)
  draw.line(P(825, 390), P(440, 150), stroke: (paint: bluec, thickness: 3pt))
  // 下方臂:另一条模板蓝线(通向 5' 端)
  draw.line(P(825, 412), P(440, 630), stroke: (paint: bluec, thickness: 3pt))

  // 新生领头链(红色,带箭头,沿上方臂向右下复制)
  draw.line(P(440, 165), P(760, 370), stroke: (paint: redc, thickness: 4pt),
    mark: (end: "stealth", scale: 1.0, paint: redc))

  // 端点 3'/5' 标注
  draw.content(P(415, 140), text(size: 14.58pt, weight: "bold")[3'])
  draw.content(P(415, 170), text(size: 14.58pt, weight: "bold")[5'])
  draw.content(P(415, 600), text(size: 14.58pt, weight: "bold")[3'])
  draw.content(P(415, 630), text(size: 14.58pt, weight: "bold")[5'])

  // 标签文字
  draw.content(P(600, 168), anchor: "west", text(size: 18.56pt, weight: "bold")[前导链模板])
  draw.content(P(365, 268), anchor: "west", text(size: 18.56pt, weight: "bold")[前导])
  draw.content(P(365, 305), anchor: "west", text(size: 18.56pt, weight: "bold")[链])
  draw.content(P(845, 355), anchor: "west", text(size: 31.82pt, weight: "bold")[RF])

  // 中间的疑问号
  draw.content(P(600, 505), text(size: 47.73pt, weight: "bold")[?])

  // 细引线
  draw.line(P(575, 215), P(510, 255), stroke: (paint: rgb("#999999"), thickness: 1.5pt))
  draw.line(P(495, 325), P(540, 315), stroke: (paint: rgb("#999999"), thickness: 1.5pt))
})
