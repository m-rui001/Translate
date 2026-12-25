// 图 6.8　不同严重程度软件问题的响应时间分布（水平小提琴图）
// 原图：figures/6.8.png（747×694）
// 说明：十行小提琴按响应中位数自上而下大致递减排列；白色圆点为中位数，
// 细横线为离群点/长尾，颜色按彩虹渐变由品红到红。
#import "kit_es.typ": *

// 水平小提琴：cy 为行中心，x0/x1 为分布起止，peak 为主峰位置，hw 为最大半高
#let hviolin(P, cy, x0, x1, peak, hw, color) = {
  let xs = ()
  let top = ()
  let bot = ()
  let n = 60
  for i in range(n + 1) {
    let t = i / n
    let x = x0 + (x1 - x0) * t
    // 主峰高斯 + 细长尾
    let d = (x - peak)
    let w = if i == 0 { hw * 0.72 } else { hw * calc.exp(-(d / (hw * 2.1)) * (d / (hw * 2.1))) + 1.6 * calc.exp(-(t - 0.2) * (t - 0.2) / 0.16) }
    xs.push(x)
    top.push((x, cy - w))
    bot.push((x, cy + w))
  }
  let pts = ()
  for p in top { pts.push(p) }
  for i in range(n + 1) {
    pts.push(bot.at(n - i))
  }
  poly(P, pts, fill: color, stroke: none)
}

#let W = 747
#let H = 694
#escanvas(W, H, 10cm, (P, u) => {
  let X(t) = lin(t, 0, 8, 170, 730)
  // 坐标轴
  draw.line(P(170, 606), P(170, 15), stroke: (paint: black, thickness: 1pt))
  draw.line(P(170, 606), P(730, 606), stroke: (paint: black, thickness: 1pt))
  for (v, lab) in ((0, "0"), (2, "2"), (4, "4"), (6, "6"), (8, "8")) {
    let px = X(v)
    draw.line(P(px, 606), P(px, 598), stroke: (paint: black, thickness: 1pt))
    T(P, px, 628, lab, size: 9, anchor: "north")
  }
  T(P, 450, 676, "响应（标准差）", size: 10, anchor: "north")

  // 行数据：(标签, y, 起始x, 结束x, 主峰x, 最大半高, 中位数x, 颜色)
  let rows = (
    ("巨大", 68, 176, 675, 285, 34, 318, rgb("#ff00cc")),
    ("主要", 120, 230, 540, 295, 32, 303, rgb("#b000e0")),
    ("重大", 172, 230, 665, 270, 32, 280, rgb("#5500e0")),
    ("充足", 229, 176, 292, 220, 26, 220, rgb("#0050f0")),
    ("中等", 287, 176, 320, 215, 26, 218, rgb("#00d8f0")),
    ("一般", 343, 176, 385, 205, 30, 200, rgb("#00e070")),
    ("保守的", 399, 176, 240, 190, 24, 190, rgb("#40e000")),
    ("轻微", 456, 176, 395, 190, 24, 188, rgb("#b8f000")),
    ("小", 508, 176, 285, 195, 23, 185, rgb("#ffb000")),
    ("弱", 563, 176, 260, 190, 22, 190, rgb("#ff0000")),
  )
  for r in rows {
    let (lab, y, x0, x1, peak, hw, med, col) = r
    hviolin(P, y, x0, x1, peak, hw, col)
    // 中位数细线与白色圆点
    draw.line(P(x0, y), P(x1, y), stroke: (paint: rgb("#888888"), thickness: 1pt))
    draw.circle(P(med, y), radius: 6.5 * u, fill: white, stroke: (paint: rgb("#666666"), thickness: 0.8pt))
    T(P, 160, y, lab, size: 11, anchor: "east")
    draw.line(P(170, y), P(162, y), stroke: (paint: black, thickness: 1pt))
  }
})
