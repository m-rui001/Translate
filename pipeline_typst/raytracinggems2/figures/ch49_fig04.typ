// ============================================================
// 图 49-4：时域降噪十组渲染对比（849×533 像素）
// 2 行 × 5 列灰度渲染（矢量示意近似），黑色粗线分隔；
// 左上至右下模糊程度递减/递变；底部绿色分隔线。
// ============================================================
#set page(width: 849pt, height: 533pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)

// 单个灰度场景面板：球体、底座弧环、桌面与立柱
#let panel(x0, y0, w, h, blur) = {
  // 背景
  draw.rect(P(x0, y0), P(x0 + w, y0 + h), fill: rgb(235, 235, 235), stroke: none)
  // 远处桌面水平带
  draw.rect(P(x0, y0 + h * 0.30), P(x0 + w, y0 + h * 0.42), fill: rgb(245, 245, 245), stroke: none)
  draw.line(P(x0 + w * 0.52, y0 + h * 0.045), P(x0 + w * 0.72, y0 + h * 0.22), stroke: 2pt + rgb(70, 70, 70))
  // 大球：多层同心圆近似软阴影
  let cx = x0 + w * 0.66
  let cy = y0 + h * 0.40
  let r = w * 0.40
  for (k, c) in ((1.28, 232), (1.20, 238), (1.10, 244), (1.0, 248), (0.9, 250), (0.78, 246), (0.62, 240)) {
    draw.circle(P(cx, cy), radius: r * k, fill: rgb(c, c, c), stroke: none)
  }
  // 球右侧暗弧边
  let arc = ()
  for i in range(18) {
    let a = (-75 + 150 * i / 17) * calc.pi / 180
    arc.push(P(cx + r * 1.02 * calc.cos(a), cy + r * 1.02 * calc.sin(a)))
  }
  draw.line(..arc, stroke: (4 + blur * 3) * 1pt + rgb(80, 80, 80))
  // 底部弧形底座（软盘状）
  let cx2 = x0 + w * 0.48
  let cy2 = y0 + h * 0.80
  for (k, c) in ((1.0, 244), (0.82, 214), (0.68, 186), (0.55, 160), (0.42, 176), (0.30, 205)) {
    let pts = ()
    for i in range(20) {
      let a = (0 + 200 * i / 19) * calc.pi / 180
      pts.push(P(cx2 + w * 0.42 * k * calc.cos(a), cy2 + h * 0.20 * k * calc.sin(a)))
    }
    draw.line(..pts, stroke: (3 + blur * 2) * 1pt + rgb(c, c, c))
  }
  // 左侧立柱
  draw.rect(P(x0 + w * 0.18, y0 + h * 0.18), P(x0 + w * 0.25, y0 + h * 0.62), fill: rgb(215, 215, 215), stroke: 1.6pt + rgb(110, 110, 110))
  // 底部桌面
  draw.rect(P(x0, y0 + h * 0.72), P(x0 + w, y0 + h), fill: rgb(232, 232, 232).transparentize(25%), stroke: none)
  draw.line(P(x0, y0 + h * 0.72), P(x0 + w, y0 + h * 0.72), stroke: 1.6pt + rgb(150, 150, 150))
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 533), fill: white, stroke: none)
  let xs = (104, 228, 352, 476, 600)
  let w = 124
  for r in range(2) {
    for c in range(5) {
      let y0 = if r == 0 { 22 } else { 276 }
      let h = if r == 0 { 230 } else { 202 }
      // 越靠右/下越模糊（用大半径弱对比示意）
      let blur = (c + r * 2) / 6
      panel(xs.at(c), y0, w, h, blur)
    }
  }
  // 黑色分隔线
  for x in (104, 228, 352, 476, 600, 724) {
    draw.line(P(x, 22), P(x, 478), stroke: 3pt + black)
  }
  draw.line(P(104, 264), P(724, 264), stroke: 3pt + black)
  // 底部绿色分隔线
  draw.line(P(16, 518), P(832, 518), stroke: 4pt + rgb(0, 71, 49))
})
