// =====================================================================
// 图 7.25 —— 扫描速度转折点示意图
// 原图：figures/fig7.25.jpg（510×357）
// 结构：上方橙色蛇形扫描轨迹，两处转角以黑圈标出；红色向下箭头
//       指向下方速度分段条（最小速度 / 最大速度 / 最小速度）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 510
#let H = 357
#let kit = kit(W, H, wcm: 10.0)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 10.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let orange = rgb("#f08a1c")
#let red = rgb("#d82020")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 蛇形轨迹：五条水平长条，部分转角有竖直连接
  for (y, x0, x1) in ((22, 188, 300), (40, 188, 300), (64, 188, 292), (82, 188, 292), (104, 200, 300)) {
    draw.rect(P(x0, y), P(x1, y + 9), fill: orange, stroke: none)
  }
  // 右侧/左侧回折连接
  for (x, y0, y1) in ((300, 22, 42), (188, 40, 64), (292, 64, 84), (200, 82, 104)) {
    draw.rect(P(x, y0), P(x + 8, y1), fill: orange, stroke: none)
  }
  // 两个黑圈标出转角
  circle(236, 53, 18, fill: none, stroke: 2.4pt + black)
  circle(304, 20, 18, fill: none, stroke: 2.4pt + black)
  // 红色向下箭头
  pl(((242, 126), (262, 126), (262, 152), (278, 152), (252, 182), (226, 152), (242, 152)), close: true, fill: red, stroke: 1.2pt + black)
  // 下方速度分段条：上条左对齐，下条右对齐
  draw.rect(P(104, 220), P(414, 236), fill: white, stroke: 1.8pt + black)
  draw.rect(P(104, 256), P(414, 274), fill: white, stroke: 1.8pt + black)
  // 速度分界刻度：左侧 最小速度（红斜线）、中间 最大速度（红竖线）、右侧 最小速度
  ln((104, 278), (84, 300), stroke: 2.2pt + red)
  txt(88, 312, [最小速度], size: 11pt, fill: red)
  ln((254, 284), (254, 304), stroke: 2.2pt + red)
  txt(260, 324, [最大速度], size: 11pt, fill: red)
  ln((414, 278), (434, 300), stroke: 2.2pt + red)
  txt(412, 312, [最小速度], size: 11pt, fill: red)
})
