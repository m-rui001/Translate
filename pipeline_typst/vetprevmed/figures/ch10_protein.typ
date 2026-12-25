// =====================================================================
// 图 ch10_protein —— 蛋白质（Protein）图标：酒红圆底 + 牛排与鱼
// 原图：ch10_protein.png（1000 × 1000 px）
// =====================================================================
#set page(width: 8cm, height: 8cm, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 8
#let u = W / 1000
#let P(x, y) = (x * u, -y * u)

#let maroon = rgb("#b62743")
#let maroon-dark = rgb("#8c0b25")
#let meat = rgb("#a0041e")
#let fat = rgb("#ffcf3f")
#let bone-white = rgb("#e9e9ea")
#let marrow = rgb("#8f8f8f")
#let fish-grey = rgb("#d9d9d9")
#let pink = rgb("#c8314f")

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1000, 1000), fill: white, stroke: none)

  // 酒红圆形底色 + 深红外圈
  draw.circle(P(500, 500), radius: 400 * u, fill: maroon, stroke: (paint: maroon-dark, thickness: 3.2pt))

  // 牛排外层脂肪（黄色厚边）
  draw.catmull(
    P(280, 520), P(300, 400), P(410, 310), P(570, 305), P(730, 350),
    P(810, 430), P(810, 560), P(770, 640), P(690, 655), P(620, 600), P(620, 540), P(580, 490),
    P(480, 450), P(360, 455), P(300, 480),
    close: true, fill: fat, stroke: none,
  )
  // 牛排内部瘦肉（深红）
  draw.catmull(
    P(300, 500), P(330, 410), P(430, 345), P(580, 340), P(720, 380),
    P(780, 445), P(782, 555), P(748, 610), P(690, 620), P(660, 575), P(660, 520), P(620, 470),
    P(540, 430), P(420, 415), P(330, 440),
    close: true, fill: meat, stroke: none,
  )
  // T 骨：白色椭圆 + 灰色骨髓
  draw.circle(P(595, 410), radius: 62 * u, fill: bone-white, stroke: none)
  draw.circle(P(595, 410), radius: 30 * u, fill: marrow, stroke: none)

  // 前景鱼身（浅灰，头右尾左）
  draw.catmull(
    P(215, 515), P(265, 545), P(320, 565), P(300, 690), P(200, 680),
    P(240, 610), P(190, 510),
    close: true, fill: fish-grey, stroke: none,
  )
  draw.catmull(
    P(300, 590), P(360, 520), P(470, 490), P(570, 530), P(605, 600),
    P(585, 670), P(500, 695), P(380, 670),
    close: true, fill: fish-grey, stroke: none,
  )
  // 鱼鳃弧线（粉红）
  draw.catmull(P(495, 490), P(470, 590), P(505, 692), stroke: (paint: pink, thickness: 2.2pt))
  // 鱼眼（粉红小点）
  draw.circle(P(535, 553), radius: 11 * u, fill: pink, stroke: none)
})
