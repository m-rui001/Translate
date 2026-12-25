// =====================================================================
// 图 5.3 —— 充水/充气气球的拉伸实验照片（示意近似）
// 原图：figures/fig5.3.png（723×640）
// 左：单个悬挂的绿色气球；右：颈部被扎住的气球（上方带小帽）。
// 原图为灰度/彩色照片，此处以矢量渐变与椭圆近似重绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 723
#let H = 640
#let k = kit(W, H, wcm: 11.5)
#let (P, u) = (k.P, k.u)

#set page(width: 11.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let gdark = rgb("#1f8a35")
#let gmid = rgb("#34b04a")
#let glight = rgb("#7fe08a")
#let ghigh = rgb("#b6f5bc")

// 气球体（椭圆 + 颈部 + 高光 + 阴影）
#let balloon(cx, cy, rx, ry, neck_x: none, neck_top: none, nw: 15) = {
  // 颈部
  if neck_top != none {
    draw.line(P(cx - nw, neck_top), P(cx + nw, neck_top), P(cx + nw * 1.1, cy - ry * 0.75), P(cx - nw * 1.1, cy - ry * 0.75),
      close: true, fill: gdark, stroke: st(gdark, 1pt))
  }
  // 主体
  draw.circle(P(cx, cy), radius: (rx + ry) / 2 * u, fill: gmid, stroke: st(gdark, 1.6pt))
  // 高光
  draw.circle(P(cx + rx * 0.22, cy - ry * 0.25), radius: rx * 0.48 * u, fill: glight, stroke: none)
  draw.circle(P(cx + rx * 0.30, cy - ry * 0.33), radius: rx * 0.20 * u, fill: ghigh, stroke: none)
  // 左下暗部（新月形近似）
  draw.circle(P(cx - rx * 0.45, cy + ry * 0.35), radius: rx * 0.42 * u, fill: gdark, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 两块灰色背景板
  draw.rect(P(22, 22), P(318, 608), fill: rgb("#d9d9d9"), stroke: none)
  draw.rect(P(405, 22), P(701, 608), fill: rgb("#cccccc"), stroke: none)

  // ============ 左气球 ============
  // 颈部从画面上缘伸入
  draw.line(P(150, 22), P(182, 22), P(190, 75), P(143, 75), close: true,
    fill: gdark, stroke: st(gdark, 1.2pt))
  // 主体
  draw.circle(P(154, 105), radius: 46 * u, fill: rgb("#a9a9a9"), stroke: none)
  draw.circle(P(166, 104), radius: 47 * u, fill: gmid, stroke: st(gdark, 1.6pt))
  draw.circle(P(177, 92), radius: 24 * u, fill: glight, stroke: none)
  draw.circle(P(178, 88), radius: 10 * u, fill: ghigh, stroke: none)

  // ============ 右气球 ============
  // 上方小帽（瘪掉的袋口）
  draw.line(P(556, 300), P(592, 300), P(588, 330), P(575, 345), P(562, 330),
    close: true, fill: gmid, stroke: st(gdark, 1.4pt))
  // 颈部
  draw.line(P(556, 345), P(586, 345), P(592, 368), P(550, 368), close: true,
    fill: gdark, stroke: st(gdark, 1.2pt))
  // 扎带（黑色）
  draw.line(P(556, 345), P(586, 345), stroke: st(ink, 2.6pt))
  // 主体
  draw.circle(P(558, 411), radius: 50 * u, fill: rgb("#9e9e9e"), stroke: none)
  draw.circle(P(570, 406), radius: 51 * u, fill: gmid, stroke: st(gdark, 1.6pt))
  draw.circle(P(582, 392), radius: 26 * u, fill: glight, stroke: none)
  draw.circle(P(584, 388), radius: 11 * u, fill: ghigh, stroke: none)
})
