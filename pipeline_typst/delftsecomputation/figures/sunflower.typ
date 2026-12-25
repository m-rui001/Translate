// =====================================================================
// 图 3.1 —— 向日葵花序中的斐波那契螺旋（CeTZ 手绘）
// 原图：sunflower.png（1000×1000 px）—— 1..500 号圆点按黄金角 137.508°
// 排列成叶序螺旋，颜色按编号 mod 5 循环（红/棕/绿/蓝/紫），白色数字标号。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 12 / 1000
#let Wp = 1000
#let Hp = 1000
#let W = Wp * u
#let H = Hp * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let P(x, y) = (x * u, (Hp - y) * u)
// 五种循环颜色（取自原图）
#let cols = (
  rgb("#cc0000"),
  rgb("#996600"),
  rgb("#006600"),
  rgb("#0066cc"),
  rgb("#6600cc"),
)
// 黄金角（度）与初相位
#let ga = 137.50776
#let phi0 = -16.5
#let cx = 500
#let cy = 492
#let R = 486
#let N = 500
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  // 按半径从小到大（编号递增）绘制，避免大圆盖住小圆
  for n in range(1, N + 1) {
    let r = R * calc.sqrt((n - 1) / (N - 1))
    let th = (n - 1) * ga + phi0
    let x = cx + r * calc.cos(th * 1deg)
    let y = cy + r * calc.sin(th * 1deg)
    let c = cols.at(calc.rem(n - 1, 5))
    draw.circle(P(x, y), radius: 10.5 * u, fill: c, stroke: none)
    draw.content(
      P(x, y),
      text(size: 3.7pt, fill: white, weight: "bold", str(n)),
    )
  }
})
