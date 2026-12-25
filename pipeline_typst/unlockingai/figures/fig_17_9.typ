// =====================================================================
// 图 17.9  稀疏表示矩阵对比：(a) 分块对角稀疏矩阵（灰阶块 + 绿色阶梯
//          结构）；(b) 稠密下三角模式 + 绿色对角带
// 原图：fig_17_9.png（1099×990 px）。矩阵元素用灰阶方块示意，
// 空白区以浅蓝斜线纹理表示零/未观测区域。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 1099
#let H = 990
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let green = rgb("#3a9a6a")

// 灰阶图案矩阵：cell 大小 18px；val(x,y) ∈ [0,1] 白→黑，-1 表示空白(纹理)
#let pattern-tex(x1, y1, x2, y2) = {
  // 浅蓝斜线纹理（用斜线阵列）
  let k = 0
  let yy = y1
  while yy < y2 {
    let xx = x1
    while xx < x2 {
      draw.line(P(xx, yy), P(xx + 7, yy + 7), stroke: 0.4pt + rgb("#8f9fd8"))
      xx += 12
    }
    yy += 10
  }
}

#canvas({
  draw.rect(P(0, 0), P(1099, 990), fill: white, stroke: none)
  // ---------- (a) 分块对角 ----------
  let cs = 16
  // 左上主块 20×20
  for r in range(20) {
    for c in range(20) {
      let v = calc.rem((r * 7 + c * 13) * (r + 3), 29) / 29.0
      let col = luma(100 - 100 * v)
      draw.rect(P(100 + c * cs, 22 + r * cs), P(100 + (c + 1) * cs, 22 + (r + 1) * cs), fill: col, stroke: 0.3pt + luma(170))
    }
  }
  // 右下块 8×8（从 (100+20*cs, 22+20*cs) 起）
  for r in range(8) {
    for c in range(8) {
      let v = calc.rem((r * 11 + c * 5) * (r + 2), 23) / 23.0
      let col = luma(110 - 100 * v)
      draw.rect(P(100 + (20 + c) * cs, 22 + (20 + r) * cs), P(100 + (21 + c) * cs, 22 + (21 + r) * cs), fill: col, stroke: 0.3pt + luma(170))
    }
  }
  // 绿色阶梯对角线（主块内）
  for k in range(20) {
    let x = 100 + k * cs; let y = 22 + k * cs
    draw.line(P(x, y), P(x + cs, y), P(x + cs, y + cs), P(x, y + cs), close: true, stroke: 1.8pt + green)
  }
  // 右下块的绿色阶梯
  for k in range(8) {
    let x = 100 + (20 + k) * cs; let y = 22 + (20 + k) * cs
    draw.line(P(x, y), P(x + cs, y), P(x + cs, y + cs), P(x, y + cs), close: true, stroke: 1.8pt + green)
  }
  // 红色标记点与箭头
  draw.circle(P(100 + 20 * cs, 22 + 20 * cs), radius: 6 * u, fill: rgb("#a01a1a"), stroke: none)
  draw.circle(P(100 + 20 * cs + 12, 22 + 20 * cs - 12), radius: 6 * u, fill: rgb("#a01a1a"), stroke: none)
  draw.line(P(100 + 20 * cs - 12, 22 + 20 * cs + 10), P(100 + 20 * cs - 46, 22 + 20 * cs + 34), stroke: 4pt + rgb("#a01a1a"), mark: (end: ">", fill: rgb("#a01a1a"), scale: 1.0))
  // 空白纹理区域
  pattern-tex(100, 22 + 20 * cs, 100 + 20 * cs, 22 + 28 * cs)
  pattern-tex(100 + 20 * cs, 22, 100 + 28 * cs, 22 + 20 * cs)
  draw.content(P(560, 660), text(size: 12pt)[(a)], anchor: "center")
  // ---------- (b) 下三角稠密 ----------
  let bs = 8
  pattern-tex(130, 500, 594, 500 + 58 * bs)
  for r in range(58) {
    for c in range(58) {
      let x = 130 + c * bs
      let y = 500 + r * bs
      // 下三角 + 右上阶梯边界
      if c <= 57 - r + 6 and (c - r < 30) and not (r > 48 and c < 8) {
        let v = calc.rem((r * 5 + c * 3) * (r * 2 + 1), 19) / 19.0
        let col = luma(80 - 80 * v)
        draw.rect(P(x, y), P(x + bs, y + bs), fill: col, stroke: none)
      }
    }
  }
  // 绿色对角线带
  draw.line(P(140, 500), P(852, 500 + 58 * bs), stroke: 3pt + green)
  draw.content(P(560, 984), text(size: 12pt)[(b)], anchor: "center")
})
