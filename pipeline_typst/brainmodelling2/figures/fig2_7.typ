// 图 2.7  将多个表面合并为单一表面的过程（三维脑表面渲染的矢量示意）
#set page(width: 12cm, height: 6.10cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let PXW = 814
#let PXH = 414
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)

// 灰色填充团块（用多层椭圆模拟三维着色）
#let blob(cx, cy, rx, ry, col: rgb(140, 140, 140)) = {
  draw.circle(P(cx + 4, cy + 5), radius: (rx * u, ry * u), fill: rgb(105, 105, 105), stroke: none)
  draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: col, stroke: none)
  draw.circle(P(cx - rx * 0.25, cy - ry * 0.28), radius: (rx * 0.62 * u, ry * 0.55 * u), fill: rgb(175, 175, 175).transparentize(25%), stroke: none)
}

// 脑干（细长下延）；小脑；大脑半球
#let brainstem(cx, cy, col: rgb(140, 140, 140)) = {
  // 中脑-脑桥-延髓
  blob(cx, cy - 45, 38, 46, col: col)
  blob(cx + 10, cy + 22, 26, 52, col: col)
  blob(cx + 22, cy + 82, 18, 44, col: col)
  // 小脑
  blob(cx - 42, cy - 22, 44, 36, col: col)
  // 小脑叶纹
  for k in range(3) {
    draw.line(P(cx - 78, cy - 28 + k * 12), P(cx - 8, cy - 34 + k * 12), stroke: (paint: rgb(100, 100, 100), thickness: 0.6pt))
  }
}
#let hemisphere(cx, cy, col: rgb(145, 145, 145)) = {
  blob(cx - 12, cy - 55, 105, 74, col: col)
  // 脑回沟纹
  for k in range(4) {
    let a = -0.9 + k * 0.5
    draw.line(P(cx - 80, cy - 55 + a * 42), P(cx + 45, cy - 80 + a * 30), stroke: (paint: rgb(105, 105, 105), thickness: 0.55pt))
  }
}

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  // 左：脑干 + 小脑
  brainstem(150, 155)
  // 中：小脑/脑干合并
  brainstem(400, 155)
  hemisphere(390, 170)
  // 右：完整大脑表面
  brainstem(660, 160)
  hemisphere(650, 160)
})
