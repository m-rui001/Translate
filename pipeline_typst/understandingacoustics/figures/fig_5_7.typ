// =====================================================================
// 图 5.7 —— 一端固定一端自由的杆的频散关系：分岔曲线与虚/实根直线
// 原图：pipeline_typst/understandingacoustics/figures/fig_5_7.png（661×466 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 661
#let Hp = 466
#let Wc = 11
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")

#let x0 = 13        // 纵轴位置
#let y0 = 240       // 横轴位置
#let dx = 103.7     // 横轴每单位像素
#let dy = 103.7     // 纵轴每单位像素

// 数据坐标 (k 横向无量纲, v 纵向) -> 像素
#let D(k, v) = P(x0 + k * dx, y0 - v * dy)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(x0, 6), P(x0, 460), stroke: 0.6pt + luma(150))
  draw.line(P(10, y0), P(632, y0), stroke: 0.6pt + luma(150))
  // 横轴箭头
  draw.line(P(632, y0), P(620, y0 - 4), stroke: 0.6pt + luma(150))
  draw.line(P(632, y0), P(620, y0 + 4), stroke: 0.6pt + luma(150))

  // 横轴刻度 0..6
  for i in range(0, 7) {
    let x = x0 + i * dx
    draw.line(P(x, y0 - 5), P(x, y0 + 5), stroke: 0.5pt + luma(150))
    if i > 0 {
      draw.content(P(x, y0 + 18), text(size: 8pt, fill: luma(90))[#i], anchor: "center")
    }
  }
  draw.content(P(x0 - 4, y0 + 18), text(size: 8pt, fill: luma(90))[0], anchor: "center")
  // 纵轴刻度
  for i in range(-2, 3) {
    let y = y0 - i * dy
    draw.line(P(x0 - 5, y), P(x0 + 5, y), stroke: 0.5pt + luma(150))
  }
  draw.content(P(642, y0 - 28), text(size: 9pt)[$x = omega L' slash c$], anchor: "east")

  // 上下对称的频散主曲线（实线）
  let vf(k) = 1.45 * (1 - calc.exp(-1.55 * k))
  let n = 120
  for s in (1, -1) {
    for i in range(0, n) {
      let k1 = 6 * i / n
      let k2 = 6 * (i + 1) / n
      draw.line(D(k1, s * vf(k1)), D(k2, s * vf(k2)), stroke: 0.9pt)
    }
  }

  // 点划线：虚根分支（两条斜线）
  for kc in (1.65, 4.55) {
    let k_top = kc - 0.55 * 1.55
    let k_bot = kc + 0.55 * 1.55
    draw.line(D(k_top, 1.55), D(k_bot, -1.55), stroke: (paint: black, thickness: 0.7pt, dash: (8pt, 3pt)))
    // 点划线中的点
    for j in range(-3, 4) {
      draw.circle(D(kc + 0.55 * j * 0.5, -j * 0.5), radius: 1.2 * u, fill: black, stroke: none)
    }
  }
})
