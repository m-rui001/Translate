// F00472：Bloch 球（基态 |0⟩、|1⟩，偏振态 |ψ⟩，极角 θ 与方位角 φ）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 8cm, height: 8cm * 649 / 592, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 592
#let H = 649
#let u = 8 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#000000")

#let T(x, y, body, sz: 26) = draw.content(
  P(x, y), anchor: "center", text(font: "Times New Roman", size: L(sz * 1.55), fill: ink, body)
)
// 细实线箭头（终点为实心三角）
#let Arr(ax, ay, bx, by, w: 3.2, head: 26) = {
  let dx = bx - ax
  let dy = by - ay
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  draw.line(P(ax, ay), P(bx - ux * head * 0.7, by - uy * head * 0.7), stroke: (paint: ink, thickness: L(w)))
  let px = -uy
  let py = ux
  let hw = head * 0.42
  let mx = bx - ux * head * 0.72
  let my = by - uy * head * 0.72
  draw.line(
    P(bx, by), P(mx + px * hw, my + py * hw), P(bx - ux * head, by - uy * head),
    P(mx - px * hw, my - py * hw), close: true, fill: ink, stroke: none,
  )
}
// 椭圆弧（用于 θ、φ 角度弧）
#let EllArc(cx, cy, rx, ry, a0, a1, n: 20) = {
  let pts = ()
  for i in range(n + 1) {
    let a = a0 + (a1 - a0) * i / n
    pts.push(P(cx + rx * calc.sin(a), cy - ry * calc.cos(a)))
  }
  draw.line(..pts, stroke: (paint: ink, thickness: L(2.8)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let cx = 252
  let cy = 337
  let rx = 250
  let ry = 273

  // 球体轮廓（略呈竖椭圆）
  let top = ()
  for i in range(72) {
    let a = i * 360deg / 72
    top.push(P(cx + rx * calc.sin(a), cy - ry * calc.cos(a)))
  }
  draw.line(..top, close: true, stroke: (paint: ink, thickness: L(3.4)))

  // 赤道虚椭圆
  let eq = ()
  for i in range(60) {
    let a = i * 360deg / 60
    eq.push(P(cx + rx * 0.93 * calc.sin(a), cy - 58 * calc.cos(a)))
  }
  draw.line(..eq, close: true, stroke: (paint: ink, thickness: L(2.6), dash: "dashed"))

  // 坐标轴：Z（向上）、Y（向右）、X（左下）
  Arr(cx, cy, cx, 5)
  Arr(cx, cy, 590, cy)
  Arr(cx, cy, 108, 482)
  T(198, 48, [$z$], sz: 30)
  T(538, 318, [$Y$], sz: 30)
  T(125, 447, [$X$], sz: 30)

  // 基态与激发态标记（白底小圆）
  draw.circle(P(cx, 63), radius: L(7), fill: white, stroke: (paint: ink, thickness: L(2.4)))
  draw.circle(P(cx, 610), radius: L(7), fill: white, stroke: (paint: ink, thickness: L(2.4)))
  T(288, 48, [$|0 angle$], sz: 30)
  T(282, 610, [$|1 angle$], sz: 30)

  // 态矢量 |ψ⟩：从原点到黑点，向下作虚线到赤道
  let px = 315
  let py = 174
  draw.line(P(cx, cy), P(px, py), stroke: (paint: ink, thickness: L(3)))
  draw.line(P(px, py), P(px, cy), stroke: (paint: ink, thickness: L(2.6), dash: "dashed"))
  draw.circle(P(px, py), radius: L(9), fill: ink, stroke: none)
  T(372, 172, [$|psi angle$], sz: 30)

  // 极角 θ 弧（z 轴与态矢量之间）
  EllArc(cx, cy, 88, 88, 20deg, 90deg)
  T(282, 202, [$theta$], sz: 30)

  // 方位角 φ 弧（赤道投影方向与 x 轴之间）
  EllArc(cx, cy, 56, 18, 55deg, 175deg)
  T(288, 380, [$phi$], sz: 30)
})
