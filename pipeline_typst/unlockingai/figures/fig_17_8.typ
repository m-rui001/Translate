// =====================================================================
// 图 17.8  两种网格化区域：(左) 平行四边形带 (右) 任意多边形带
// 原图：fig_17_8.png（709×284 px）。两幅 12×12 网格，蓝色填充格子表示
// 被选中的网格单元，黑线勾出区域边界。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12.5
#let u = W / 709
#let H = 284
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let blue = rgb("#4472c4")

#canvas({
  draw.rect(P(0, 0), P(709, 284), fill: white, stroke: none)
  // 左网格：(20,8) 起，12×12 格，格宽 20
  let cell = 20
  let grid(ox, oy, on-cell) = {
    for r in range(12) {
      for c in range(12) {
        let x1 = ox + c * cell; let y1 = oy + r * cell
        if on-cell(c, r) {
          draw.rect(P(x1, y1), P(x1 + cell, y1 + cell), fill: blue, stroke: none)
        }
        draw.rect(P(x1, y1), P(x1 + cell, y1 + cell), fill: none, stroke: 0.5pt + luma(150))
      }
    }
  }
  // 左：平行四边形带（单元格中心满足 |r - c| 带 / 平行带）
  grid(20, 8, (c, r) => r >= c - 1 and r <= c + 3 and not (c == 0 and r > 3))
  // 左边界黑线：平行四边形顶点 (-10,60)→(160,-8)→(240,120)→(70,188)? 用原图坐标近似
  draw.line(P(18, 72), P(158, 10), P(258, 172), P(98, 268), close: true, stroke: 1.6pt + black)
  // 右网格：ox=430, oy=8
  grid(430, 8, (c, r) => {
    // 任意凸多边形内部判断（顶点 (442,10),(616,58),(536,250),(432,196)）
    let px = 430 + c * cell + cell / 2
    let py = 8 + r * cell + cell / 2
    // 简化：可分离条件
    let inside = px > 438 and px < 622 - 0.42 * (py - 20) and py > 12 + 0.28 * (px - 440) and py < 252 - 0.52 * (px - 440) + 0.0
    inside and not (r == 0 and c == 0)
  })
  draw.line(P(440, 14), P(618, 58), P(632, 238), P(532, 262), P(430, 196), close: true, stroke: 1.6pt + black)
})
