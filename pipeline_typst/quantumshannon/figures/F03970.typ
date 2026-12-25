// F03970：区分 ρ 与 σ 的两种测量策略对比（左：仅对上支测量；右：对两比特联合测量）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 289 / 1232, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 1232
#let H = 289
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let red = rgb("#e02020")
#let blue = rgb("#26348f")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 30, fnt: "Times New Roman") = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: ink, body)
)
#let Box(x0, y0, x1, y1) = {
  draw.rect(P(x0 + 7, y0 + 7), P(x1 + 7, y1 + 7), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(5)))
}
// 测量表盘
#let Gauge(cx, cy, r, tipx, tipy, sw: 4) = {
  let pts = ()
  for i in range(25) {
    let ang = 180deg - i * 180deg / 24
    pts.push(P(cx + r * calc.cos(ang), cy - r * 0.94 * calc.sin(ang)))
  }
  draw.line(..pts, stroke: (paint: ink, thickness: L(sw)))
  draw.line(P(cx - r * 0.12, cy - r * 0.1), P(tipx, tipy), P(tipx + 6, tipy + 5), close: true, fill: ink, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 左：只测量上支 ============
  draw.line(P(4, 155), P(90, 70), P(204, 70), stroke: (paint: red, thickness: L(7)), join: "round")
  draw.line(P(4, 155), P(90, 243), P(235, 243), stroke: (paint: blue, thickness: L(7)), join: "round")
  T(118, 48, [$A$], sz: 32)
  T(118, 202, [$B$], sz: 32)
  Box(204, 11, 342, 122)
  Gauge(272, 110, 32, 290, 56)
  // 输出粗黑经典比特
  draw.line(P(342, 69), P(399, 69), stroke: (paint: ink, thickness: L(13)))
  T(478, 78, [$rho " or " sigma ?$], sz: 30)

  // 中间 VS.
  T(590, 160, "VS.", sz: 32, fnt: "Arial")

  // ============ 右：联合测量 ============
  draw.line(P(720, 155), P(800, 71), P(920, 71), stroke: (paint: red, thickness: L(7)), join: "round")
  draw.line(P(720, 155), P(800, 232), P(920, 232), stroke: (paint: blue, thickness: L(7)), join: "round")
  T(835, 48, [$A$], sz: 32)
  T(835, 200, [$B$], sz: 32)
  Box(920, 37, 1059, 274)
  Gauge(992, 205, 48, 1024, 118, sw: 5)
  draw.line(P(1059, 158), P(1115, 158), stroke: (paint: ink, thickness: L(13)))
  T(1180, 160, [$rho " or " sigma ?$], sz: 30)
})
