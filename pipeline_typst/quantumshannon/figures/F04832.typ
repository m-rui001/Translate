// F04832：信息传递示意 (a) Alice 向 Bob 发送 X；(b) Bob 之后得到 Y（照片以矢量插画近似）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 525 / 2250, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 2250
#let H = 525
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#000000")

#let T(x, y, body, sz: 34, fnt: "Times New Roman") = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: ink, body)
)
// 粗箭头
#let FatArrow(ax, ay, bx, by, w: 9, head: 44) = {
  let dx = bx - ax
  let dy = by - ay
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  draw.line(P(ax, ay), P(bx - ux * head * 0.6, by - uy * head * 0.6), stroke: (paint: ink, thickness: L(w)))
  let px = -uy
  let py = ux
  let hw = head * 0.45
  let mx = bx - ux * head * 0.72
  let my = by - uy * head * 0.72
  draw.line(
    P(bx, by), P(mx + px * hw, my + py * hw), P(bx - ux * head * 1.45, by - uy * head * 1.45),
    P(mx - px * hw, my - py * hw), close: true, fill: ink, stroke: none,
  )
}
// Alice 照片（棕褐色调）
#let AlicePhoto(x0, y0) = {
  draw.rect(P(x0, y0), P(x0 + 116, y0 + 168), fill: rgb("#c9b98c"), stroke: none)
  draw.line(P(x0 + 30, y0 + 55), P(x0 + 14, y0 + 160), P(x0 + 50, y0 + 168), stroke: (paint: rgb("#7a6842"), thickness: L(18)), join: "round")
  draw.line(P(x0 + 78, y0 + 52), P(x0 + 98, y0 + 160), stroke: (paint: rgb("#7a6842"), thickness: L(14)), join: "round")
  draw.circle(P(x0 + 58, y0 + 82), radius: L(25), fill: rgb("#e9dcc4"), stroke: none)
  draw.line(P(x0 + 24, y0 + 155), P(x0 + 58, y0 + 130), P(x0 + 96, y0 + 160), stroke: (paint: rgb("#b8a57c"), thickness: L(22)), join: "round")
}
// Bob 照片（黑白、低头演奏）
#let BobPhoto(x0, y0) = {
  draw.rect(P(x0, y0), P(x0 + 128, y0 + 168), fill: rgb("#8a8a8a"), stroke: none)
  draw.circle(P(x0 + 70, y0 + 46), radius: L(34), fill: rgb("#2a2a2a"), stroke: none)
  draw.circle(P(x0 + 74, y0 + 78), radius: L(26), fill: rgb("#d6d6d6"), stroke: none)
  draw.line(P(x0 + 10, y0 + 168), P(x0 + 70, y0 + 120), P(x0 + 122, y0 + 160), stroke: (paint: rgb("#c8c8c8"), thickness: L(22)), join: "round")
  // 手风琴/乐器示意
  draw.line(P(x0 + 90, y0 + 110), P(x0 + 118, y0 + 144), stroke: (paint: rgb("#3a3a3a"), thickness: L(9)))
}
// 思想气泡：两个小圆 + 带 X? 的大圆
#let Bubble(cx, cy) = {
  draw.circle(P(cx - 58, cy + 44), radius: L(7), fill: white, stroke: (paint: ink, thickness: L(2)))
  draw.circle(P(cx - 40, cy + 24), radius: L(11), fill: white, stroke: (paint: ink, thickness: L(2)))
  draw.circle(P(cx, cy), radius: L(38), fill: white, stroke: (paint: ink, thickness: L(2.4)))
  T(cx, cy, [$X ?$], sz: 26)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 两个子图灰色外框
  draw.rect(P(1, 1), P(1074, 523), stroke: (paint: rgb("#808080"), thickness: L(2)))
  draw.rect(P(1175, 1), P(2249, 523), stroke: (paint: rgb("#808080"), thickness: L(2)))

  // ============ (a) ============
  AlicePhoto(28, 253)
  BobPhoto(694, 253)
  FatArrow(233, 300, 678, 300)
  T(225, 262, [$X$], sz: 36)
  T(160, 505, "Alice", sz: 34, fnt: "Arial")
  T(786, 505, "Bob", sz: 34, fnt: "Arial")
  Bubble(880, 60)
  T(497, 506, [(a)], sz: 34, fnt: "Arial")

  // ============ (b) ============
  AlicePhoto(28 + 1174, 253)
  BobPhoto(694 + 1174, 253)
  FatArrow(233 + 1174, 300, 678 + 1174, 300)
  T(225 + 1174, 262, [$X$], sz: 36)
  T(160 + 1174, 505, "Alice", sz: 34, fnt: "Arial")
  T(786 + 1174, 505, "Bob", sz: 34, fnt: "Arial")
  Bubble(880 + 1174, 60)
  T(867 + 1174, 290, [$Y$], sz: 36)
  T(497 + 1174, 506, [(b)], sz: 34, fnt: "Arial")
})
