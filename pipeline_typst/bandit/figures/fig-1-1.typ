// =====================================================================
// 图 1.1 —— 正在学习 T 形迷宫的小鼠
// 原图：figures/fig-1-1.png（681×371）
// T 形迷宫：左臂终点为“X”（无食物），右臂终点为骰子（随机奖励），
// 小鼠位于底部竖直通道的入口处。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 681
#let H = 371
#let WCM = 12.0
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Comic Sans MS", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- T 形迷宫通道 ----
  draw.line(P(112, 78), P(560, 78), stroke: st(ink, 4pt))
  draw.line(P(112, 116), P(560, 116), stroke: st(ink, 4pt))
  // 竖直通道
  draw.line(P(288, 116), P(288, 292), stroke: st(ink, 4pt))
  draw.line(P(344, 116), P(344, 292), stroke: st(ink, 4pt))
  draw.line(P(288, 292), P(344, 292), stroke: st(ink, 4pt))

  // ---- 左臂终点：X ----
  draw.circle(P(120, 97), radius: 35 * u, fill: white, stroke: st(ink, 4pt))
  draw.line(P(104, 81), P(136, 113), stroke: st(ink, 3.4pt))
  draw.line(P(136, 81), P(104, 113), stroke: st(ink, 3.4pt))

  // ---- 右臂终点：骰子 ----
  draw.circle(P(548, 97), radius: 37 * u, fill: white, stroke: st(ink, 4pt))
  draw.line(P(528, 77), P(568, 77), P(568, 117), P(528, 117), stroke: st(ink, 3pt), close: true)
  for (dx, dy) in ((536, 85), (560, 85), (548, 97), (536, 109), (560, 109)) {
    draw.circle(P(dx, dy), radius: 3.2 * u, fill: ink, stroke: none)
  }

  // ---- 小鼠（背面，位于底部入口）----
  // 竖直通道内的小鼠身体
  draw.line(P(304, 238), P(304, 292), P(328, 292), P(328, 238), fill: luma(120), stroke: st(ink, 3pt), close: true)
  // 两侧胡须 / 触须
  for (x, y1, y2) in ((296, 252, 268), (288, 262, 276), (296, 280, 292), (336, 252, 268), (344, 262, 276), (336, 280, 292)) {
    draw.line(P(x, y1), P(x - 12, y2), stroke: st(ink, 2pt))
  }
  // 尾部的弯曲小线
  draw.catmull(P(310, 292), P(300, 318), P(318, 334), P(338, 326), P(344, 344), stroke: st(ink, 3pt))
  // 耳朵
  draw.circle(P(302, 230), radius: 13 * u, fill: luma(120), stroke: st(ink, 3pt))
  draw.circle(P(330, 230), radius: 13 * u, fill: luma(120), stroke: st(ink, 3pt))
})
