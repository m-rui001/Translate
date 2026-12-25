// F07204：条件分布 p_{Y,Z|X}(y,z|x) 的信道示意：Alice 发 X，Bob 收到 Y，Eve 收到 Z（照片为矢量插画近似）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 10cm, height: 10cm * 490 / 873, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 873
#let H = 490
#let u = 10 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 30, fnt: "Times New Roman") = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: ink, body)
)
// 粗箭头
#let FatArrow(ax, ay, bx, by, w: 9, head: 38) = {
  let dx = bx - ax
  let dy = by - ay
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  draw.line(P(ax, ay), P(bx - ux * head * 0.6, by - uy * head * 0.6), stroke: (paint: ink, thickness: L(w)))
  let px = -uy
  let py = ux
  let hw = head * 0.46
  let mx = bx - ux * head * 0.72
  let my = by - uy * head * 0.72
  draw.line(
    P(bx, by), P(mx + px * hw, my + py * hw), P(bx - ux * head * 1.45, by - uy * head * 1.45),
    P(mx - px * hw, my - py * hw), close: true, fill: ink, stroke: none,
  )
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== Alice 照片（棕褐色调人物，矢量近似） =====
  draw.rect(P(3, 145), P(125, 310), fill: rgb("#d8c89a"), stroke: none)
  draw.line(P(42, 190), P(28, 300), P(60, 308), stroke: (paint: rgb("#7a6842"), thickness: L(16)), join: "round")
  draw.line(P(86, 190), P(108, 300), stroke: (paint: rgb("#7a6842"), thickness: L(14)), join: "round")
  draw.circle(P(64, 220), radius: L(24), fill: rgb("#efe2c8"), stroke: none)
  draw.line(P(26, 295), P(64, 268), P(102, 300), stroke: (paint: rgb("#c0aa7c"), thickness: L(20)), join: "round")
  T(54, 360, "Alice", sz: 32, fnt: "Arial")

  // ===== Bob 照片（黑白人物，矢量近似） =====
  draw.rect(P(716, 3), P(870, 205), fill: rgb("#7a7a7a"), stroke: none)
  draw.circle(P(790, 48), radius: L(32), fill: rgb("#262626"), stroke: none)
  draw.circle(P(790, 88), radius: L(24), fill: rgb("#d2d2d2"), stroke: none)
  draw.line(P(720, 205), P(790, 155), P(860, 198), stroke: (paint: rgb("#c4c4c4"), thickness: L(22)), join: "round")
  draw.line(P(850, 130), P(866, 180), stroke: (paint: rgb("#2a2a2a"), thickness: L(8)))
  T(800, 255, "Bob", sz: 32, fnt: "Arial")

  // ===== Eve 照片（黑白人物，矢量近似） =====
  draw.rect(P(738, 332), P(870, 435), fill: rgb("#cfcfcf"), stroke: none)
  draw.circle(P(800, 360), radius: L(26), fill: rgb("#3a3a3a"), stroke: none)
  draw.circle(P(800, 392), radius: L(20), fill: rgb("#e2e2e2"), stroke: none)
  draw.line(P(745, 435), P(800, 405), P(865, 432), stroke: (paint: rgb("#b0b0b0"), thickness: L(18)), join: "round")
  T(800, 468, "Eve", sz: 32, fnt: "Arial")

  // ===== 中央信道方框 =====
  draw.rect(P(314, 85), P(559, 387), fill: shd, stroke: none)
  draw.rect(P(307, 78), P(552, 380), fill: white, stroke: (paint: ink, thickness: L(5.5)))
  T(430, 232, [$p_(Y,Z|X) (y,z|x)$], sz: 34)

  // 箭头与标签
  FatArrow(128, 228, 307, 228)
  T(185, 198, [$X$], sz: 34)
  FatArrow(552, 109, 718, 109)
  T(620, 82, [$Y$], sz: 34)
  FatArrow(552, 351, 718, 351)
  T(625, 322, [$Z$], sz: 34)
})
