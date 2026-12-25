// =====================================================================
// 图 3.6 —— 栅格化伪影：只有左上角属于栅格像元的像元被栅格化（CeTZ 手工重绘）
// 原图：pipeline_typst/spatialdatascience/figures/fig_3_6.png（837×837 px）
//
// 10×10 栅格（橙色网格线），红色对角线从 (90,827) 到 (827,92)；
// 只接触红线且位于对角线以下的像元被填充为灰色（台阶状带）。
// 坐标沿用原图像素（左上原点、y 向下），由 P(x,y) 换算为画布坐标。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 837×837，宽 14 cm
#let u = 14 / 837
#set page(width: 14cm, height: 837 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

#let c-orange = rgb("#ffaf1c")
#let c-gray = rgb("#808080")

// 网格原点与像元边长（10×10 等距栅格）
#let x0 = 8.5
#let y0 = 8.5
#let step = 81.85

#context canvas({
  import draw: *
  rect(P(0, 0), P(837, 837), fill: white, stroke: none)

  // 灰色栅格单元：第 r 行（0..9）取第 10-r 与 11-r 列（左下台阶带）
  for r in range(1, 10) {
    for c in (10 - r, 11 - r) {
      if c >= 0 and c < 10 {
        draw.rect(P(x0 + c * step, y0 + r * step), P(x0 + (c + 1) * step, y0 + (r + 1) * step),
          fill: c-gray, stroke: none)
      }
    }
  }

  // 橙色网格线（11 条竖线 + 11 条横线）
  for k in range(0, 11) {
    let p = x0 + k * step
    draw.line(P(p, y0), P(p, y0 + 10 * step), stroke: 1.2pt + c-orange)
    draw.line(P(x0, p), P(x0 + 10 * step, p), stroke: 1.2pt + c-orange)
  }

  // 红色对角线：从底部左起第二格角点 (90.35,826.5) 到顶部右端 (826.5,90.35)
  draw.line(P(x0 + step, y0 + 10 * step), P(x0 + 10 * step, y0 + step),
    stroke: 3.2pt + rgb("#e0201b"))
})
