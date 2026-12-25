// F00474：Bloch 球（含 ±y 轴、|±⟩ 态、|ψ⟩、θ 与 φ 角）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 11cm, height: 11cm * 675 / 829, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 829
#let H = 675
#let u = 11 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#000000")
#let gray = rgb("#8c8c8c")

#let T(x, y, body, sz: 28, col: ink) = draw.content(
  P(x, y), anchor: "center", text(font: "Times New Roman", size: L(sz * 1.55), fill: col, body)
)
// 细箭头（实心三角头）
#let Arr(ax, ay, bx, by, w: 3.2, head: 28, col: ink) = {
  let dx = bx - ax
  let dy = by - ay
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  draw.line(P(ax, ay), P(bx - ux * head * 0.7, by - uy * head * 0.7), stroke: (paint: col, thickness: L(w)))
  let px = -uy
  let py = ux
  let hw = head * 0.40
  let mx = bx - ux * head * 0.72
  let my = by - uy * head * 0.72
  draw.line(
    P(bx, by), P(mx + px * hw, my + py * hw), P(bx - ux * head, by - uy * head),
    P(mx - px * hw, my - py * hw), close: true, fill: col, stroke: none,
  )
}
// 椭圆弧：a0→a1（角度以竖直向上为 0，顺时针为正），用于角度标记
#let EllArc(cx, cy, rx, ry, a0, a1, n: 20, col: ink) = {
  let pts = ()
  for i in range(n + 1) {
    let a = a0 + (a1 - a0) * i / n
    pts.push(P(cx + rx * calc.sin(a), cy - ry * calc.cos(a)))
  }
  draw.line(..pts, stroke: (paint: col, thickness: L(2.8)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let cx = 412
  let cy = 337
  let rx = 252
  let ry = 273

  // 球轮廓
  let pts = ()
  for i in range(72) {
    let a = i * 360deg / 72
    pts.push(P(cx + rx * calc.sin(a), cy - ry * calc.cos(a)))
  }
  draw.line(..pts, close: true, stroke: (paint: ink, thickness: L(3.4)))

  // 赤道虚线椭圆
  let eq = ()
  for i in range(60) {
    let a = i * 360deg / 60
    eq.push(P(cx + rx * 0.92 * calc.sin(a), cy - 66 * calc.cos(a)))
  }
  draw.line(..eq, close: true, stroke: (paint: ink, thickness: L(2.6), dash: "dashed"))

  // 坐标轴：Z 上、-Z 下（灰）、Y 双向（左灰右黑）、X 左下黑、-X 右上灰
  Arr(cx, cy, cx, 4, col: ink)
  Arr(cx, cy, cx, 672, col: gray, w: 2.8)
  Arr(cx, cy, 78, cy, col: gray, w: 2.8)
  Arr(cx, cy, 749, cy, col: ink)
  Arr(cx, cy, 280, 475, col: ink)
  Arr(cx, cy, 550, 195, col: gray, w: 2.8)

  // 轴与态标签
  T(365, 56, [$z$], sz: 30)
  T(455, 58, [$|0 angle$], sz: 32)
  T(457, 636, [$|1 angle$], sz: 32)
  T(38, cy, [$|-y angle$], sz: 30)
  T(790, cy - 2, [$|+y angle$], sz: 30)
  T(690, cy - 20, [$Y$], sz: 30)
  T(265, 447, [$X$], sz: 30)
  T(332, 492, [$|+ angle$], sz: 32)
  T(588, 190, [$|- angle$], sz: 32, col: gray)

  // 极点小圆
  draw.circle(P(cx, 65), radius: L(7), fill: white, stroke: (paint: ink, thickness: L(2.4)))
  draw.circle(P(cx, 610), radius: L(7), fill: white, stroke: (paint: ink, thickness: L(2.4)))

  // 态矢量 |ψ⟩：黑点 + 实线 + 到赤道的虚线
  let px = 478
  let py = 172
  draw.line(P(cx, cy), P(px, py), stroke: (paint: ink, thickness: L(3.4)))
  draw.line(P(px, py), P(px, cy), stroke: (paint: ink, thickness: L(2.8), dash: "dashed"))
  draw.circle(P(px, py), radius: L(8.5), fill: ink, stroke: none)
  T(530, 168, [$|psi angle$], sz: 32)

  // 极角 θ 弧与标签
  EllArc(cx, cy, 90, 90, 20deg, 90deg)
  T(448, 198, [$theta$], sz: 30)

  // 方位角 φ 弧与标签
  EllArc(cx, cy, 58, 19, 55deg, 175deg)
  T(445, 378, [$phi$], sz: 30)
})
