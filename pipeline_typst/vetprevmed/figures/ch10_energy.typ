// =====================================================================
// 图 ch10_energy —— 能量（Energy）图标：酒红圆底 + 黄色闪电
// 原图：ch10_energy.png（1000 × 1000 px）
// =====================================================================
#set page(width: 8cm, height: 8cm, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 8
#let u = W / 1000
#let P(x, y) = (x * u, -y * u)

#let maroon = rgb("#b62743")
#let maroon-dark = rgb("#8c0b25")
#let gold = rgb("#ffbf00")

// 闪电多边形：pts 为像素坐标序列
#let bolt(pts, fill) = {
  draw.line(..pts.map(p => P(..p)), close: true, fill: fill, stroke: none)
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1000, 1000), fill: white, stroke: none)

  // 酒红圆形底色 + 深红外圈
  draw.circle(P(500, 500), radius: 400 * u, fill: maroon, stroke: (paint: maroon-dark, thickness: 3.2pt))

  // 左上小闪电
  bolt(((330, 320), (390, 200), (470, 200), (420, 290), (500, 290), (360, 450), (400, 340), (320, 340)), gold)
  // 中央大闪电
  bolt(((520, 220), (640, 220), (560, 430), (700, 430), (440, 760), (520, 540), (390, 540)), gold)
  // 右下小闪电
  bolt(((650, 580), (700, 520), (760, 520), (720, 590), (780, 590), (680, 730), (705, 650), (645, 650)), gold)
})
