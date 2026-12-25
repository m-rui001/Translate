// =====================================================================
// 图 2.9 —— 一天内的车速分布 V(t) 及阶梯状离散（黎曼和）
// 原图：figures/fig2.9.png（453×328）
// 早高峰与晚高峰两条平滑曲线，竖直虚线为离散采样点、水平点线为阶梯近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 453
#let H = 328
#let k = kit(W, H, wcm: 10.0)
#let (P, arr, txt, curve, u) = (k.P, k.arr, k.txt, k.curve, k.u)

#set page(width: 10.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 15pt, lang: "zh", region: "cn")

#let dot = (1.0pt, 2.6pt)

// 早高峰曲线（实测点，y 为像素）
#let morning = ((55, 260), (58, 250), (63, 228), (70, 194), (77, 156), (83, 118),
  (88, 96), (95, 88), (105, 86), (130, 85), (160, 86), (190, 86), (200, 88),
  (206, 93), (212, 104), (218, 130), (222, 175), (226, 220), (230, 260))
// 晚高峰曲线
#let evening = ((242, 260), (250, 250), (258, 236), (268, 213), (278, 190),
  (287, 170), (297, 151), (307, 137), (318, 128), (330, 123), (342, 120),
  (355, 120), (364, 123), (372, 131), (378, 146), (382, 172), (386, 208), (389, 260))

// 线性插值求曲线上给定 x 的 y
#let yof(pts, x) = {
  if x <= pts.first().at(0) { return pts.first().at(1) }
  if x >= pts.last().at(0) { return pts.last().at(1) }
  for i in range(pts.len() - 1) {
    let (x0, y0) = (pts.at(i).at(0), pts.at(i).at(1))
    let (x1, y1) = (pts.at(i + 1).at(0), pts.at(i + 1).at(1))
    if x >= x0 and x <= x1 { return y0 + (y1 - y0) * (x - x0) / (x1 - x0) }
  }
  return pts.last().at(1)
}

// 离散采样点（虚线竖线）与阶梯水平线
#let left-stems = (70, 85, 100, 114, 129, 143, 158, 173, 188, 202, 217)
#let right-stems = (240, 255, 270, 285, 300, 315, 330, 344, 359, 374, 388)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 阶梯近似（先画，位于曲线下层）
  let steps(pts, xs) = {
    for i in range(xs.len() - 1) {
      let xa = xs.at(i)
      let xb = xs.at(i + 1)
      let ym = yof(pts, (xa + xb) / 2)
      draw.line(P(xa, ym), P(xb, ym), stroke: st(ink, 0.9pt, dash: dot))
    }
    for x in xs {
      draw.line(P(x, yof(pts, x)), P(x, 260), stroke: st(ink, 0.9pt, dash: dot))
    }
  }
  steps(morning, left-stems)
  steps(evening, right-stems)

  // 坐标轴
  arr((55, 260), (55, 34), t: 1.8pt, scale: 1.05)
  arr((55, 260), (408, 260), t: 1.8pt, scale: 1.05)
  txt(38, 32, [V], size: 19pt)
  txt(422, 252, [t], size: 17pt)

  // 平滑曲线
  curve(morning, stroke: st(ink, 1.8pt))
  curve(evening, stroke: st(ink, 1.8pt))

  // 时间标注（下标）
  txt(88, 298, [t#sub[morning]], size: 15pt)
  txt(236, 296, [t#sub[b,b]], size: 15pt)
  txt(274, 296, [t#sub[b,e]], size: 15pt)
  txt(412, 296, [t#sub[evening]], size: 15pt)
})
