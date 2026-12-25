// =====================================================================
// 图 ch10_water —— 水（Water）图标：酒红圆底 + 四滴线描水滴
// 原图：ch10_water.png（1000 × 1000 px）
// =====================================================================
#set page(width: 8cm, height: 8cm, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 8
#let u = W / 1000
#let P(x, y) = (x * u, -y * u)

#let maroon = rgb("#b62743")
#let maroon-dark = rgb("#8c0b25")
#let pale = rgb("#e8a3b0")

// 线描水滴：cx 中心，top 滴尖 y，r 底部半径，stroke 描边，sw 线宽(pt)
#let drop-outline(cx, top, r, stroke, sw) = {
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
    fill: none,
    stroke: (paint: stroke, thickness: sw),
  )
}

// 水滴内部小高光弧线
#let glint(cx, y, r, stroke, sw) = {
  draw.catmull(
    P(cx - 0.35 * r, y),
    P(cx - 0.15 * r, y + 0.30 * r),
    P(cx + 0.30 * r, y - 0.10 * r),
    stroke: (paint: stroke, thickness: sw),
  )
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1000, 1000), fill: white, stroke: none)

  // 酒红圆形底色 + 深红外圈
  draw.circle(P(500, 500), radius: 400 * u, fill: maroon, stroke: (paint: maroon-dark, thickness: 3.2pt))

  // 左侧淡粉小水滴
  drop-outline(262, 290, 62, pale, 1.8pt)
  glint(262, 385, 62, pale, 1.2pt)

  // 中央大水滴（白色粗描边）+ 高光
  drop-outline(420, 300, 140, white, 3.8pt)
  glint(430, 560, 140, white, 2.6pt)

  // 右上中水滴（白色粗描边）+ 高光
  drop-outline(650, 200, 92, white, 3.6pt)
  glint(655, 355, 92, white, 2.4pt)

  // 右下小水滴（淡粉描边）
  drop-outline(672, 555, 35, pale, 1.5pt)
  glint(672, 610, 35, pale, 1.0pt)
})
