// =====================================================================
// 图 13.1 —— 新兴关注污染物 (CEC) 的常见时间进展
// 原图：figures/fig13.1.jpg（1306×697 px，书内中文版）
// 横轴为时间、纵轴为关注程度；由灰色圆点（缺乏关注）→ 上升 → 初始峰值
// → 下降至新基线 → 第二峰 → 应用新知识与风险管理策略 → 残余关注。
// 全部用 CeTZ 手绘，坐标取原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let px-w = 1306
#let px-h = 697
#let u = W / px-w
#let P(x, y) = (x * u, -y * u)
#let L(v) = v * u * 1cm

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let c-ink = rgb("#222222")
#let c-grey = rgb("#a8a8a8")
#let c-pink = rgb("#f2a0a0")
#let c-red = rgb("#e01f26")
#let c-dark = rgb("#c01020")

// 圆点（半径 14 px）
#let dot(x, y, col, r: 14) = draw.circle(P(x, y), radius: L(r), fill: col, stroke: none)
// 多行文字
#let tcblock(x, y0, lines, dy: 24, sz: 10.5pt) = {
  for i in range(lines.len()) {
    draw.content(P(x, y0 + i * dy), anchor: "center", text(size: sz, fill: c-ink, lines.at(i)))
  }
}
// 点状箭头（手绘三角头）
#let darrow(a, b) = {
  let (x1, y1) = a
  let (x2, y2) = b
  let dx = x2 - x1
  let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let nx = -uy
  let ny = ux
  draw.line(P(x1, y1), P(x2 - ux * 14, y2 - uy * 14),
    stroke: (paint: c-ink, thickness: 2.2pt, dash: (2pt, 4pt)))
  draw.line(P(x2, y2), P(x2 - ux * 18 + nx * 7, y2 - uy * 18 + ny * 7),
    P(x2 - ux * 18 - nx * 7, y2 - uy * 18 - ny * 7), close: true, fill: c-ink, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  draw.line(P(70, 6), P(70, 602), stroke: (paint: c-ink, thickness: 2pt))
  draw.line(P(70, 602), P(1230, 602), stroke: (paint: c-ink, thickness: 2pt))
  // 纵轴向上箭头
  draw.line(P(14, 210), P(14, 40), stroke: (paint: c-ink, thickness: 4pt))
  draw.line(P(14, 28), P(2, 58), P(26, 58), close: true, fill: c-ink, stroke: none)
  draw.content(P(8, 372), anchor: "center",
    text(size: 7pt, fill: c-ink, rotate(-90deg, reflow: true)[关注程度]))
  // 时间轴箭头
  draw.content(P(365, 672), anchor: "center", text(size: 11pt, fill: c-ink)[时间])
  draw.line(P(400, 672), P(550, 672), stroke: (paint: c-ink, thickness: 3pt))
  draw.line(P(562, 672), P(534, 662), P(534, 682), close: true, fill: c-ink, stroke: none)

  // ---------- 数据圆点（按原图逐点取色） ----------
  // 缺乏关注：灰色基线
  for x in (86, 125, 164, 200, 239, 278, 317) { dot(x, 575, c-grey) }
  // 第一上升段
  dot(376, 522, c-pink)
  dot(417, 478, c-pink)
  dot(457, 436, c-red.lighten(25%))
  dot(497, 393, c-red.lighten(15%))
  dot(538, 353, c-red)
  // 初始峰值
  dot(545, 330, c-red, r: 16)
  // 下降段
  dot(581, 391, c-red)
  dot(591, 393, c-red)
  dot(630, 479, c-red.lighten(15%))
  // 新基线（残余关注）
  for x in (731, 784, 840, 889) { dot(x, 513, rgb("#ec8a8a")) }
  // 第二上升段
  dot(921, 467, rgb("#f0a5a5"))
  dot(966, 429, rgb("#ec8080"))
  dot(1010, 386, c-red)
  dot(1050, 335, c-red)
  // 第二峰
  dot(1071, 268, c-dark, r: 16)
  // 下降与残余
  dot(1106, 346, rgb("#e84545"))
  dot(1140, 382, rgb("#f0a0a0"))
  dot(1182, 386, rgb("#f0a0a0"))

  // ---------- 点状箭头 ----------
  darrow((350, 502), (478, 370))
  darrow((587, 341), (721, 462))
  darrow((889, 450), (1030, 296))
  draw.line(P(1118, 262), P(1132, 352), stroke: (paint: c-ink, thickness: 2pt, dash: (2pt, 4pt)))

  // ---------- 文字标注 ----------
  tcblock(300, 395, ([关注增加], [实现潜力], [威胁者知识差距]))
  tcblock(200, 610, ([缺乏关注（可能是由于], [对潜在危险或风险的未知）]))
  tcblock(545, 270, ([初始峰值], [关注的]))
  tcblock(705, 300, ([减少担忧], [积累的结果], [知识和风险], [管理策略]))
  tcblock(795, 557, ([成立], [新基线], [残余关注]))
  tcblock(950, 178, ([对于某些 CEC:], [更新增加], [担忧（可能是由于], [对新的不利], [观察到的影响]))
  tcblock(1148, 215, ([第二峰], [关注的]))
  tcblock(1235, 290, ([应用新], [知识与风险], [管理], [策略]))
  tcblock(1148, 430, ([减少至新], [的基线], [残余关注]))
})
