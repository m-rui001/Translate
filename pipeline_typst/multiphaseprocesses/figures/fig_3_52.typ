// =====================================================================
// 图 3.52 —— 反应坐标示意轴（PES / RDS 标注）（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_52.png（855×38 px）
//
// 原图是一条倒置（旋转 180°）的横轴片段：
//   * 水平基线 y=33（x 13→842），两端上方各带一小段向内弯的圆角钩；
//   * 五条贯穿上下的竖直分界线 x = 13, 48, 223, 579, 842（下端伸出基线 4 px）；
//   * 基线上方倒置标注 "PES"（x≈545）与 "RDS"（x≈807）。
// 全部按原图方向（文字旋转 180°）绘制。
//
// 坐标沿用原图像素（左上为原点，y 向下），由 P(x, y) 换算到画布坐标（cm）。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例：855 : 38，宽 20 cm
#let u = 20 / 855
#set page(width: 20cm, height: 38 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
// 原图像素长度 → Typst 长度
#let L(px) = px * u * 1cm

#let c-ink = rgb("#221F20")

// 线条样式：约 2.4 px
#let sw = stroke(paint: c-ink, thickness: L(2.4))

// 竖直分界线：自图幅上边缘 y=0 贯穿至基线下 4 px（y=37）
#let tick(x) = draw.line(P(x, 0), P(x, 37), stroke: sw)

// 端部圆角钩：自竖直线上端向内弯 4 px（左侧向右弯，右侧向左弯）
#let hook-left(x) = {
  let pts = ()
  for k in range(0, 7) {
    let a = 180deg + k / 6 * 90deg
    pts.push(P(x + 4 + 4 * calc.cos(a), 4 + 4 * calc.sin(a)))
  }
  draw.line(..pts, stroke: sw)
}
#let hook-right(x) = {
  let pts = ()
  for k in range(0, 7) {
    let a = 0deg - k / 6 * 90deg
    pts.push(P(x - 4 + 4 * calc.cos(a), 4 + 4 * calc.sin(a)))
  }
  draw.line(..pts, stroke: sw)
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：铺满整张原图范围，固定画布边界
  draw.rect(P(0, 0), P(855, 38), fill: white, stroke: none)

  // --- 水平基线 ---
  draw.line(P(13, 33), P(842, 33), stroke: sw)

  // --- 五条竖直分界线 ---
  for x in (13, 48, 223, 579, 842) { tick(x) }

  // --- 两端顶部小圆角钩 ---
  hook-left(13)
  hook-right(842)

  // --- 倒置的反应坐标标签（整段旋转 180°） ---
  draw.content(
    P(544.5, 17.5),
    anchor: "center",
    rotate(180deg, reflow: true, text(weight: "bold", size: L(14), fill: c-ink)[PES]),
  )
  draw.content(
    P(807, 17),
    anchor: "center",
    rotate(180deg, reflow: true, text(weight: "bold", size: L(14), fill: c-ink)[RDS]),
  )
})
