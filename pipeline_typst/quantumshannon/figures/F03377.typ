// F03377：量子信道（Bell 态上的条件操作 X/Z + 量子信道 + Bell 测量）线路示意
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 498 / 963, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 963
#let H = 498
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
// 粗实心箭头（指向 (bx,by)）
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

  // 左侧 Bell 态
  T(76, 298, [$|Phi^+ angle_(A B)$], sz: 40)

  // 红线（上支）：apex → X → Z → 斜下
  draw.line(P(164, 293), P(270, 190), P(323, 190), stroke: (paint: red, thickness: L(6)), join: "round")
  Box(323, 151, 400, 232)
  T(361, 191, [$X$], sz: 40)
  draw.line(P(400, 190), P(412, 190), stroke: (paint: red, thickness: L(6)))
  Box(412, 151, 491, 232)
  T(451, 191, [$Z$], sz: 40)
  draw.line(P(491, 190), P(520, 190), P(629, 293), stroke: (paint: red, thickness: L(6)), join: "round")

  // 蓝线（下支）：apex → 斜下 → 水平 → 测量箱
  draw.line(P(164, 293), P(270, 395), P(726, 395), stroke: (paint: blue, thickness: L(6)), join: "round")
  // 红线在分界处接蓝线，进入测量箱上路
  draw.line(P(629, 293), P(660, 325), P(726, 325), stroke: (paint: blue, thickness: L(6)), join: "round")

  // 分界虚线
  draw.line(P(164, 293), P(950, 293), stroke: (paint: gray, thickness: L(4), dash: "dashed"))

  // 条件操作控制线：x1 → Z 顶，x2 → X 顶（粗黑）
  draw.line(P(164, 88), P(454, 88), P(454, 151), stroke: (paint: ink, thickness: L(13)), join: "round")
  draw.line(P(164, 125), P(366, 125), P(366, 151), stroke: (paint: ink, thickness: L(13)), join: "round")
  T(140, 88, [$x_1$], sz: 34)
  T(140, 125, [$x_2$], sz: 34)

  // Bell 测量箱与表盘
  Box(726, 311, 866, 421)
  let cx = 796
  let cy = 405
  let pts = ()
  for i in range(25) {
    let ang = 180deg - i * 180deg / 24
    pts.push(P(cx + 34 * calc.cos(ang), cy - 34 * calc.sin(ang)))
  }
  draw.line(..pts, stroke: (paint: ink, thickness: L(4)))
  draw.line(P(796, 400), P(822, 340), P(827, 346), close: true, fill: ink, stroke: none)

  // 测量输出（经典双线 x1, x2）
  draw.line(P(866, 327), P(921, 327), stroke: (paint: ink, thickness: L(12)))
  draw.line(P(866, 397), P(921, 397), stroke: (paint: ink, thickness: L(12)))
  T(942, 327, [$x_1$], sz: 34)
  T(942, 397, [$x_2$], sz: 34)

  // 注释文字与指示箭头
  T(430, 26, "条件操作", sz: 26, fnt: "Arial")
  T(790, 116, "量子比特", sz: 26, fnt: "Arial")
  T(790, 168, "信道", sz: 26, fnt: "Arial")
  FatArrow(690, 205, 606, 240)
  T(770, 476, "Bell 测量", sz: 26, fnt: "Arial")
})
