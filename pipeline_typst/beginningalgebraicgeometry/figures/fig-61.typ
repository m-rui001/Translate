// =====================================================================
// 图 9.4 —— 三次曲线的三个仿射限制及其粘合方式（CeTZ 手绘）
// 原图：fig-61.png（395×366 px）—— 两条蓝色曲线段、黑色虚线闭合路径、
//       左右两个紫色等同点，表示三张仿射片的粘贴。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 12 / 395
#let Wp = 395
#let Hp = 366
#let W = Wp * u
#let H = Hp * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let P(x, y) = (x * u, (Hp - y) * u)
#let c-blue = rgb("#5e81b5")
#let c-ink = rgb("#000000")
#let c-purple = rgb("#550055")
#let dashed = (array: (4pt, 4pt), phase: 0pt)
// 上/下蓝色曲线：关于 x=188 对称的弧
#let arc(yc, sign) = range(0, 121).map(i => {
  let x = 72 + 239 * i / 120
  let d = calc.abs(x - 188) / 116
  let y = yc + sign * 93 * calc.pow(d, 1.15)
  (x, y)
})
// 辅助：把折线点列平滑采样（线性足够，点已密集）
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  // 蓝色弧：上弧顶点在 (188,118)，下弧顶点在 (188,165)
  draw.line(..arc(118, -1).map(p => P(p.at(0), p.at(1))), stroke: (paint: c-blue, thickness: 4.2pt))
  draw.line(..arc(165, 1).map(p => P(p.at(0), p.at(1))), stroke: (paint: c-blue, thickness: 4.2pt))
  // 黑色虚线：上外弧（左点 → 顶部 → 右点）
  let top = (
    (6, 140), (1, 95), (5, 45), (20, 18), (55, 6), (100, 8), (150, 12), (200, 8), (250, 3),
    (300, 5), (340, 20), (362, 50), (374, 90), (377, 141),
  )
  // 黑色虚线：下外弧（右下蓝端点 → 底部 → 左点）
  let bottom = (
    (311, 262), (325, 285), (328, 315), (310, 340), (280, 358), (240, 363), (190, 362),
    (140, 360), (90, 354), (50, 340), (22, 315), (8, 280), (2, 235), (4, 185), (6, 140),
  )
  // 黑色虚线：内弧（左下蓝端点钩形 → 中腹 → 右点）
  let inner = (
    (72, 257), (55, 266), (47, 258), (55, 232), (72, 205), (95, 178), (120, 158),
    (148, 146), (172, 144), (196, 148), (220, 162), (244, 172), (272, 172), (305, 164),
    (340, 153), (377, 141),
  )
  for path in (top, bottom, inner) {
    draw.line(
      ..path.map(p => P(p.at(0), p.at(1))),
      stroke: (paint: c-ink, thickness: 1.5pt, dash: dashed),
    )
  }
  // 两个紫色等同点
  draw.circle(P(6, 140), radius: 6.5 * u, fill: c-purple, stroke: none)
  draw.circle(P(377, 141), radius: 6.5 * u, fill: c-purple, stroke: none)
})
