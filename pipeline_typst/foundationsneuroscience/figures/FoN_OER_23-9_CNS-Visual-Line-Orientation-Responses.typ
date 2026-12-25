// ============================================================
//  图：视觉皮层神经元的线条朝向选择性（FoN_OER_23-9_CNS-Visual-Line-Orientation-Responses，1281x~450）
//  上排：五种朝向的线段（竖、/、横、\、竖）；
//  下排：对应放电率——横线时放电最多，斜线时中等，竖线时少。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 450 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 线段（朝向角）、中心 (cx,cy)
#let bar(cx, cy, ang: 90deg) = {
  let dx = calc.cos(ang) * 40 * u
  let dy = calc.sin(ang) * 40 * u
  draw.line(P(cx - dx / u * 1, cy - dy / u * 1), P(cx + dx / u, cy + dy / u), stroke: 12pt + black)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 450), fill: white, stroke: none)

  T(P(90, 45), [朝向], size: 11pt)
  T(P(90, 80), [线段], size: 11pt)

  // 五个刺激线段
  let xs = (330, 540, 750, 960, 1170)
  bar(xs.at(0), 70, ang: 90deg)
  bar(xs.at(1), 70, ang: -45deg)
  bar(xs.at(2), 70, ang: 0deg)
  bar(xs.at(3), 70, ang: 45deg)
  bar(xs.at(4), 70, ang: 90deg)

  // 放电率基线
  T(P(125, 250), [视觉], size: 11pt)
  T(P(125, 285), [皮层神经元放电率], size: 11pt)
  let y = 320
  draw.line(P(330, y), P(1230, y), stroke: 2pt + black)
  // 放电峰（垂直短线组）
  // 位置 1：2 个峰
  for dx in (0, 14) {
    draw.line(P(xs.at(0) - 6 + dx, y - 42), P(xs.at(0) - 6 + dx, y + 42), stroke: 2.4pt + black)
  }
  // 位置 3：6 个峰（横线响应最强）
  for i in range(6) {
    draw.line(P(xs.at(2) - 40 + i * 15, y - 46), P(xs.at(2) - 40 + i * 15, y + 46), stroke: 2.4pt + black)
  }
  // 位置 2 和 4：各 2 个峰
  for dx in (0, 14) {
    draw.line(P(xs.at(1) - 4 + dx, y - 42), P(xs.at(1) - 4 + dx, y + 42), stroke: 2.4pt + black)
    draw.line(P(xs.at(3) - 4 + dx, y - 42), P(xs.at(3) - 4 + dx, y + 42), stroke: 2.4pt + black)
  }
})
