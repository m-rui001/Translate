// =====================================================================
// 图 ch10_fats —— 脂肪（Fats）图标：酒红圆底 + 三滴黄色油滴
// 原图：ch10_fats.png（300 × 300 px）
// =====================================================================
#set page(width: 8cm, height: 8cm, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 8
#let H = 8
#let u = W / 300
#let P(x, y) = (x * u, -y * u)

// 主色：酒红圆底 / 深红描边 / 亮黄油滴
#let maroon = rgb("#b62743")
#let maroon-dark = rgb("#8c0b25")
#let oil = rgb("#ffd65f")
#let oil-dark = rgb("#f0a51e")

// 油滴路径：cx 中心，top 滴尖 y，r 底部半径
#let drop(cx, top, r, fill, stroke) = {
  draw.catmull(
    P(cx, top),
    P(cx + 0.55 * r, top + 0.75 * r),
    P(cx + r, top + 2.0 * r),
    P(cx + 0.70 * r, top + 3.2 * r),
    P(cx, top + 3.55 * r),
    P(cx - 0.70 * r, top + 3.2 * r),
    P(cx - r, top + 2.0 * r),
    P(cx - 0.55 * r, top + 0.75 * r),
    close: true,
    fill: fill,
    stroke: stroke,
  )
}

#context canvas({
  // 白色满幅底板，固定页面包围盒
  draw.rect(P(0, 0), P(300, 300), fill: white, stroke: none)

  // 酒红圆形底色 + 深红外圈
  draw.circle(P(150, 150), radius: 115 * u, fill: maroon, stroke: (paint: maroon-dark, thickness: 3.2pt))

  // 三滴油：左大、右上中、右下小
  drop(120, 88, 33, oil, (paint: oil-dark, thickness: 1.1pt))
  drop(195, 58, 25, oil, (paint: oil-dark, thickness: 1.1pt))
  drop(205, 160, 13, oil, (paint: oil-dark, thickness: 0.9pt))
})
