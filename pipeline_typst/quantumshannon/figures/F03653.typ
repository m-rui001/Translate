// F03653：受控操作 X/Z、量子信道与 Bell 测量（H 与 X 组合）的线路示意
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 541 / 969, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 969
#let H = 541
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
  T(55, 88, [$|a_1 angle_(A_1)$], sz: 36)
  T(55, 160, [$|a_2 angle_(A_2)$], sz: 36)
  T(72, 366, [$|Phi^+ angle_(A B)$], sz: 38)

  // 上方两条红线（A1、A2）
  draw.line(P(165, 82), P(968, 82), stroke: (paint: red, thickness: L(6.5)))
  draw.line(P(165, 157), P(968, 157), stroke: (paint: red, thickness: L(6.5)))
  T(935, 62, [$A_1$], sz: 34)
  T(935, 136, [$A_2$], sz: 34)

  // 红色上支：apex → X → Z → 斜下
  draw.line(P(165, 365), P(270, 262), P(323, 262), stroke: (paint: red, thickness: L(6)), join: "round")
  Box(323, 221, 400, 303)
  T(361, 262, [$X$], sz: 40)
  draw.line(P(400, 262), P(412, 262), stroke: (paint: red, thickness: L(6)))
  Box(412, 221, 491, 303)
  T(451, 262, [$Z$], sz: 40)
  draw.line(P(491, 262), P(520, 262), P(600, 340), stroke: (paint: red, thickness: L(6)), join: "round")

  // 蓝色下支：apex → 斜下 → 水平（B2）
  draw.line(P(165, 365), P(270, 485), P(713, 485), stroke: (paint: blue, thickness: L(6)), join: "round")
  // 红线接蓝线，水平进入 H 箱（B1），另有控制点向下连到 X 箱
  draw.line(P(600, 340), P(680, 415), P(813, 415), stroke: (paint: blue, thickness: L(6)), join: "round")
  draw.circle(P(750, 415), radius: L(12), fill: ink, stroke: none)
  draw.line(P(750, 415), P(750, 445), stroke: (paint: ink, thickness: L(5)))

  // 分界虚线
  draw.line(P(165, 365), P(969, 365), stroke: (paint: gray, thickness: L(4), dash: "dashed"))

  // 条件操作控制线（粗黑）：从左侧 x1/x2 到 Z、X 顶部
  draw.line(P(250, 82), P(450, 82), P(450, 221), stroke: (paint: ink, thickness: L(13)), join: "round")
  draw.line(P(250, 157), P(361, 157), P(361, 221), stroke: (paint: ink, thickness: L(13)), join: "round")

  // X 箱（B2 上）、H 箱（B1 上）
  Box(713, 445, 791, 527)
  T(752, 486, [$X$], sz: 40)
  Box(813, 380, 890, 460)
  T(852, 420, [$H$], sz: 40)
  draw.line(P(791, 485), P(963, 485), stroke: (paint: blue, thickness: L(6)))
  draw.line(P(890, 415), P(963, 415), stroke: (paint: blue, thickness: L(6)))
  T(935, 388, [$B_1$], sz: 34)
  T(935, 458, [$B_2$], sz: 34)

  // 注释与箭头
  T(430, 24, "受控操作", sz: 26, fnt: "Arial")
  T(792, 178, "量子比特", sz: 26, fnt: "Arial")
  T(792, 230, "信道", sz: 26, fnt: "Arial")
  FatArrow(700, 250, 612, 306)
})
