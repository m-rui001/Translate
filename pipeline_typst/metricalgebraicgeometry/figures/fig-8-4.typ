// 图 8.4：两个圆角方形上的光滑渐变着色曲面及其红色边界曲线
// （左：橙棕色系；右：紫黑色系）。原图为光滑渐变渲染，用线性渐变+贝塞尔曲线近似。
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：与原图 (1026, 393) 同比例
#let W = 15.0
#let H = 15.0 * 393 / 1026
#let u = W / 1026
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)

// 构造圆角矩形边界（像素坐标，左上原点）
#let rounded-rect(x0, y0, x1, y1, rad) = {
  let pts = ()
  let n = 8
  // 四个圆角圆心与起始角（屏幕坐标 y 向下）
  let corners = (
    (x1 - rad, y0 + rad, -90deg), // 右上
    (x1 - rad, y1 - rad, 0deg),   // 右下
    (x0 + rad, y1 - rad, 90deg),  // 左下
    (x0 + rad, y0 + rad, 180deg), // 左上
  )
  for (cx, cy, a0) in corners {
    for i in range(n + 1) {
      let a = a0 + 90deg * i / n
      pts.push(P(cx + rad * calc.cos(a), cy + rad * calc.sin(a)))
    }
  }
  pts
}

#let red = rgb("#c8201a")

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#context canvas({
  // 白色满幅底板，固定包围盒
  draw.rect(P(0, 0), P(1026, 393), fill: white, stroke: none)

  // 左侧橙棕渐变曲面：左上亮、右下暗
  let q1 = rounded-rect(35, 18, 424, 362, 45)
  draw.line(..q1, close: true,
    fill: gradient.linear((rgb("#e8b77c"), 0%), (rgb("#f5c085"), 35%), (rgb("#8a5a2e"), 70%), (rgb("#1a130d"), 100%), angle: 45deg),
    stroke: (paint: red, thickness: 1.2pt))
  // 左侧红色对角曲线（从左上到右下）
  draw.bezier(P(43, 42), P(383, 362), P(85, 150), P(205, 335), stroke: (paint: red, thickness: 1.5pt))

  // 右侧紫黑渐变曲面
  let q2 = rounded-rect(583, 14, 967, 365, 50)
  draw.line(..q2, close: true,
    fill: gradient.linear((rgb("#b27ba9"), 0%), (rgb("#6a3a64"), 45%), (rgb("#171119"), 100%), angle: 45deg),
    stroke: (paint: red, thickness: 1.2pt))
  // 右侧红色对角曲线
  draw.bezier(P(591, 42), P(931, 362), P(633, 150), P(753, 335), stroke: (paint: red, thickness: 1.5pt))
})
