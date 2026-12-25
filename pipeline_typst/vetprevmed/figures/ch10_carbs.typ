// =====================================================================
// 图 ch10_carbs —— 碳水化合物（Carbohydrates）图标：酒红圆底 + 麦穗面包
// 原图：ch10_carbs.png（1000 × 1000 px）
// =====================================================================
#set page(width: 8cm, height: 8cm, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 8
#let u = W / 1000
#let P(x, y) = (x * u, -y * u)

#let maroon = rgb("#b62743")
#let maroon-dark = rgb("#8c0b25")
#let gold = rgb("#ffbf00")
#let gold-deep = rgb("#f2a900")
#let wheat-red = rgb("#c8304f")
#let bread-beige = rgb("#dbbaa5")
#let cream = rgb("#f5e6c8")

// 一支麦穗：x 为茎中心，y0 穗顶，y1 穗底，n 节数，color 麦粒色
#let ear(x, y0, y1, n, color) = {
  // 茎
  draw.line(P(x, y0), P(x, y1 + 40), stroke: (paint: color, thickness: 1.4pt))
  let step = (y1 - y0) / n
  for i in range(n) {
    let y = y0 + i * step
    // 顶部单粒
    if i == 0 {
      draw.catmull(
        P(x, y - 25), P(x + 16, y + 14), P(x, y + 34), P(x - 16, y + 14),
        close: true, fill: color, stroke: none,
      )
    } else {
      // 左右对称麦粒
      for s in (-1, 1) {
        draw.catmull(
          P(x + s * 5, y + 20),
          P(x + s * 46, y + 4),
          P(x + s * 62, y + 18),
          P(x + s * 48, y + 38),
          P(x + s * 8, y + 40),
          close: true, fill: color, stroke: none,
        )
      }
    }
  }
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1000, 1000), fill: white, stroke: none)

  // 酒红圆形底色 + 深红外圈
  draw.circle(P(500, 500), radius: 400 * u, fill: maroon, stroke: (paint: maroon-dark, thickness: 3.2pt))

  // 三支麦穗：左深黄、中亮黄、右暗红
  ear(430, 250, 520, 6, gold-deep)
  ear(520, 230, 520, 7, gold)
  ear(600, 230, 520, 6, wheat-red)

  // 左侧米色圆面包（半圆拱形 + 斜刀口）
  draw.catmull(
    P(200, 645), P(215, 520), P(320, 460), P(420, 475), P(465, 590), P(420, 655), P(280, 655),
    close: true, fill: bread-beige, stroke: none,
  )
  for (a, b) in (((275, 500), (300, 590)), ((340, 480), (355, 575)), ((400, 490), (405, 580))) {
    draw.line(P(..a), P(..b), stroke: (paint: cream, thickness: 2.2pt))
  }

  // 前方黄色长面包（圆角长条 + 浅色竖刀口）
  draw.rect(P(280, 580), P(820, 710), radius: 60 * u, fill: gold, stroke: none)
  for x in (370, 455, 545, 640, 735) {
    draw.rect(P(x, 590), P(x + 34, 690), radius: 16 * u, fill: rgb("#ffd766"), stroke: none)
  }
})
