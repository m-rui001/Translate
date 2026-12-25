// F01607：测量后得到经典结果 k，再据此选择信道 σ_k 的线路示意
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 10cm, height: 10cm * 173 / 573, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 573
#let H = 173
#let u = 10 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let red = rgb("#e02020")
#let blue = rgb("#26348f")
#let gray = rgb("#8c8c8c")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 28) = draw.content(
  P(x, y), anchor: "center", text(font: "Times New Roman", size: L(sz * 1.55), fill: ink, body)
)
#let Box(x0, y0, x1, y1) = {
  draw.rect(P(x0 + 6, y0 + 6), P(x1 + 6, y1 + 6), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(4.5)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 虚线圆角框（协议范围）
  draw.rect(P(134, 2), P(495, 166), radius: L(18), stroke: (paint: gray, thickness: L(4.5), dash: "dashed"))

  // 输入红线
  draw.line(P(0, 86), P(224, 86), stroke: (paint: red, thickness: L(6)))

  // 测量箱
  Box(224, 46, 326, 128)
  let cx = 274
  let cy = 110
  let pts = ()
  for i in range(25) {
    let ang = 180deg - i * 180deg / 24
    pts.push(P(cx + 34 * calc.cos(ang), cy - 32 * calc.sin(ang)))
  }
  draw.line(..pts, stroke: (paint: ink, thickness: L(3.6)))
  draw.line(P(273, 106), P(296, 58), P(300, 64), close: true, fill: ink, stroke: none)

  // 经典信息粗线：测量箱上方向右再向下接到 σ_k 箱
  draw.line(
    P(275, 46), P(275, 25), P(378, 25), P(378, 61),
    stroke: (paint: ink, thickness: L(11)), join: "round",
  )
  T(250, 28, [$k$], sz: 30)

  // σ_k 箱
  Box(348, 61, 423, 120)
  T(385, 91, [$sigma_k$], sz: 34)

  // 输出线：红 → 蓝（B）
  draw.line(P(423, 86), P(497, 86), stroke: (paint: red, thickness: L(6)))
  draw.line(P(497, 86), P(573, 86), stroke: (paint: blue, thickness: L(6)))

  // 标签
  T(70, 52, [$A$], sz: 34)
  T(538, 44, [$B$], sz: 34)
})
