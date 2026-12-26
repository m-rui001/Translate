// =====================================================================
// 图 4.1 —— 单自由度质量—弹簧—阻尼器系统及其受力图
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-01.png（661×376 px）
// (a) 质量 m 悬于基础（位移 w(t)）之上，由阻尼器 b、弹簧 k 和作动器 -g 支承；
//     质量位移 z(t)，顶部速度传感器 ż(t) 经导线与作动器相连构成控制回路。
// (b) 隔离体受力图：F_b、F_k（向上）与作动器力 F_a（向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 661
#set page(width: 14cm, height: 376 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")

// 固定端/地面符号：水平线 + 斜向阴影线
#let ground(x0, x1, y, depth: 11, step: 10) = {
  draw.line(P(x0, y), P(x1, y), stroke: 1.2pt + c-ink)
  let x = x0 + 4
  while x < x1 {
    draw.line(P(x, y), P(x - 8, y + depth), stroke: 0.9pt + c-ink)
    x += step
  }
}

// 弹簧：竖直、从 y0 到 y1、中心 x、半宽 w，端部各有短直段
#let spring(x, y0, y1, w: 11, coils: 6) = {
  let lead = 9
  let ys = y0 + lead
  let ye = y1 - lead
  let pts = ((x, y0), (x, ys))
  for i in range(coils * 2) {
    let frac = (i + 0.5) / (coils * 2)
    let xx = if calc.rem(i, 2) == 0 { x + w } else { x - w }
    pts.push((xx, ys + (ye - ys) * frac))
  }
  pts.push((x, ye))
  pts.push((x, y1))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.2pt + c-ink)
}

// 阻尼器：缸筒 + 活塞杆
#let dashpot(x, y0, y1, hw: 12, ytop: 0.55, ybot: 0.80) = {
  draw.line(P(x, y0), P(x, y0 + (y1 - y0) * 0.30), stroke: 1.2pt + c-ink)
  draw.line(P(x, y0 + (y1 - y0) * ybot), P(x, y1), stroke: 1.2pt + c-ink)
  // 缸筒（上方开口的 U 形）
  let yt = y0 + (y1 - y0) * ytop
  let yb = y1 - (y1 - y0) * (1 - ybot)
  draw.line(P(x - hw, yt), P(x - hw, yb), P(x + hw, yb), P(x + hw, yt), stroke: 1.2pt + c-ink)
  // 活塞
  draw.line(P(x - hw * 0.75, yt + (yb - yt) * 0.35), P(x + hw * 0.75, yt + (yb - yt) * 0.35), stroke: 1.2pt + c-ink)
}

// 实心箭头：从 (x,y0) 指向 (x,y1)（y 向下坐标）
#let varrow(x, y0, y1, lw: 1.4pt, head: 11) = {
  let dir = if y1 < y0 { -1 } else { 1 }
  draw.line(P(x, y0), P(x, y1 - dir * head * 0.7), stroke: lw + c-ink)
  draw.line(P(x, y1), P(x - 5, y1 - dir * head), P(x + 5, y1 - dir * head), close: true, fill: c-ink, stroke: none)
}

// 小圆铰支座
#let pin(x, y, r: 3.6) = {
  draw.circle(P(x, y), radius: r * u, fill: white, stroke: 1.1pt + c-ink)
}

#canvas({
  draw.rect(P(0, 0), P(661, 376), fill: white, stroke: none)

  // ======================= (a) 单自由度系统 =======================
  // 质量块 m
  draw.rect(P(122, 41), P(317, 161), fill: white, stroke: 1.5pt + c-ink)
  draw.content(P(218, 86), text(size: 12pt, style: "italic")[m], anchor: "center")
  // 质心黑点
  draw.circle(P(218, 100), radius: 2.2 * u, fill: c-ink, stroke: none)

  // 位移 z(t) 与固定参考地面（左上）
  ground(10, 65, 153)
  draw.line(P(23, 103), P(110, 103), stroke: 1.0pt + c-ink)
  varrow(41, 137, 103, lw: 1.1pt, head: 9)
  draw.content(P(67, 122), text(size: 10pt)[$z(t)$], anchor: "center")

  // 基础位移 w(t) 与固定参考地面（左下）
  ground(10, 65, 320)
  draw.line(P(17, 300), P(110, 300), stroke: 1.0pt + c-ink)
  varrow(41, 320, 300, lw: 1.1pt, head: 9)
  draw.content(P(67, 290), text(size: 10pt)[$w(t)$], anchor: "center")

  // 基础横梁
  draw.line(P(137, 300), P(330, 300), stroke: 2.0pt + c-ink)

  // 阻尼器 b（左侧）
  pin(167, 161)
  pin(167, 300)
  dashpot(167, 161, 300, hw: 12, ytop: 0.32, ybot: 0.62)
  draw.content(P(135, 203), text(size: 11pt, style: "italic")[b], anchor: "center")

  // 弹簧 k（中间）
  pin(217, 161)
  pin(217, 300)
  spring(217, 161, 300, w: 11, coils: 6)
  draw.content(P(247, 203), text(size: 11pt, style: "italic")[k], anchor: "center")

  // 作动器 -g（双向箭头）及测量导线
  varrow(265, 168, 280, lw: 1.2pt, head: 10)
  varrow(265, 280, 168, lw: 1.2pt, head: 10)
  draw.circle(P(272, 205), radius: 3.0 * u, fill: white, stroke: 1.0pt + c-ink)
  draw.line(P(272, 205), P(380, 205), P(380, 30), P(292, 30), P(292, 34), stroke: 0.9pt + c-ink)
  draw.content(P(288, 220), text(size: 10pt)[$-g$], anchor: "center")

  // 顶部速度传感器 ż(t)
  draw.rect(P(275, 34), P(292, 41), fill: white, stroke: 1.0pt + c-ink)
  draw.content(P(278, 15), text(size: 10pt)[$dot(z)(t)$], anchor: "center")

  draw.content(P(222, 350), text(size: 11pt)[(a)], anchor: "center")

  // ======================= (b) 隔离体受力图 =======================
  draw.rect(P(453, 41), P(650, 161), fill: white, stroke: 1.5pt + c-ink)
  draw.content(P(551, 86), text(size: 12pt, style: "italic")[m], anchor: "center")
  draw.circle(P(552, 100), radius: 2.2 * u, fill: c-ink, stroke: none)

  // 三个力箭头：F_b、F_k 向上，F_a 向下
  varrow(499, 228, 170, lw: 1.5pt, head: 12)
  varrow(547, 228, 170, lw: 1.5pt, head: 12)
  varrow(600, 170, 228, lw: 1.5pt, head: 12)
  draw.content(P(497, 250), text(size: 10.5pt)[$F_b$], anchor: "center")
  draw.content(P(545, 250), text(size: 10.5pt)[$F_k$], anchor: "center")
  draw.content(P(598, 250), text(size: 10.5pt)[$F_a$], anchor: "center")

  draw.content(P(533, 350), text(size: 11pt)[(b)], anchor: "center")
})
