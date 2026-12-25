// F03378：Bell 测量 + 两条经典信道 + 条件操作 X、Z 的远程态传输线路示意
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 516 / 1174, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 1174
#let H = 516
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let red = rgb("#e02020")
#let blue = rgb("#26348f")
#let gray = rgb("#8c8c8c")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 30, fnt: "Times New Roman") = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: ink, body)
)
#let Box(x0, y0, x1, y1) = {
  draw.rect(P(x0 + 7, y0 + 7), P(x1 + 7, y1 + 7), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(5)))
}
#let FatArrow(ax, ay, bx, by, w: 9, head: 46) = {
  let dx = bx - ax
  let dy = by - ay
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  draw.line(P(ax, ay), P(bx - ux * head * 0.65, by - uy * head * 0.65), stroke: (paint: ink, thickness: L(w)))
  let px = -uy
  let py = ux
  let hw = head * 0.42
  let mx = bx - ux * head * 0.74
  let my = by - uy * head * 0.74
  draw.line(
    P(bx, by), P(mx + px * hw, my + py * hw), P(bx - ux * head * 1.5, by - uy * head * 1.5),
    P(mx - px * hw, my - py * hw), close: true, fill: ink, stroke: none,
  )
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 左侧输入态
  T(72, 108, [$|psi angle_(A')$], sz: 40)
  T(82, 316, [$|Phi^+ angle_(A B)$], sz: 40)

  // 输入到 Bell 测量箱的红线
  draw.line(P(124, 106), P(463, 106), stroke: (paint: red, thickness: L(6.5)))

  // 上分支：apex → 红线 → 测量箱下路
  draw.line(P(225, 298), P(325, 199), P(463, 199), stroke: (paint: red, thickness: L(6.5)), join: "round")
  // 下分支：apex → 蓝线 → 水平至 X 箱
  draw.line(P(225, 298), P(325, 400), P(828, 400), stroke: (paint: blue, thickness: L(6.5)), join: "round")

  // 分界虚线
  draw.line(P(225, 298), P(1170, 298), stroke: (paint: gray, thickness: L(4), dash: "dashed"))

  // Bell 测量箱与表盘
  Box(463, 72, 657, 227)
  let cx = 540
  let cy = 205
  let pts = ()
  for i in range(25) {
    let ang = 180deg - i * 180deg / 24
    pts.push(P(cx + 36 * calc.cos(ang), cy - 36 * calc.sin(ang)))
  }
  draw.line(..pts, stroke: (paint: ink, thickness: L(4)))
  draw.line(P(542, 198), P(572, 132), P(577, 138), close: true, fill: ink, stroke: none)

  // 两条粗黑经典信道（测量箱 → X、Z 顶部）
  draw.line(P(657, 106), P(745, 106), P(860, 316), P(860, 361), stroke: (paint: ink, thickness: L(13)), join: "round")
  draw.line(P(657, 195), P(745, 195), P(950, 316), P(950, 361), stroke: (paint: ink, thickness: L(13)), join: "round")

  // 条件操作 X、Z 箱
  Box(828, 361, 906, 442)
  T(867, 401, [$X$], sz: 40)
  Box(918, 361, 996, 442)
  T(957, 401, [$Z$], sz: 40)
  // X→Z 之间与 Z→输出
  draw.line(P(906, 400), P(918, 400), stroke: (paint: red, thickness: L(6)))
  draw.line(P(996, 400), P(1028, 400), stroke: (paint: blue, thickness: L(6)))

  // 输出态
  T(1088, 400, [$|psi angle_B$], sz: 40)

  // 注释文字与指示箭头
  T(555, 20, "Bell 测量", sz: 26, fnt: "Arial")
  T(1005, 52, "两条经典", sz: 26, fnt: "Arial")
  T(1005, 96, "信道", sz: 26, fnt: "Arial")
  FatArrow(1030, 140, 886, 186)
  T(920, 492, "条件操作", sz: 26, fnt: "Arial")
})
