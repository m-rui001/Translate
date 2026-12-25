// =====================================================================
// 图 42.3  二维线程排序（CUDA 线程块内 2×3 线程的编号方式）
// 原图：pipeline_typst/parallelprogramming/figures/cuthreadblock.png（424×299 px）
// 四个线程块按行优先依次编号 0–23：每块 2 行 × 3 列。
// =====================================================================
#import "../figkit.typ": *

#let W = 10
#let u = W / 424
#let H = 299 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(424, 299), fill: white, stroke: none)

  // 四个线程块（左上、右上、左下、右下）
  let panels = ((7, 7), (226, 7), (7, 164), (226, 164))
  let cols = (0, 64, 128) // 每块内 3 列的左边界（相对面板）
  let rows = (0, 64) // 每块内 2 行的上边界
  for (pi, (px, py)) in panels.enumerate() {
    // 面板底框
    rc(P(px, py), P(px + 191, py + 128), fill: white, stroke: 1pt + rgb("#9a9ab0"), radius: 2pt)
    for (ri, ry) in rows.enumerate() {
      for (ci, cx) in cols.enumerate() {
        let x0 = px + cx
        let y0 = py + ry
        let x1 = x0 + 64
        let y1 = y0 + 64
        let n = pi * 6 + ri * 3 + ci
        // 单元格：浅紫渐变底 + 浅色边框
        rc(P(x0, y0), P(x1, y1), fill: rgb("#e6e4f5"), stroke: 0.8pt + rgb("#b9b6d8"))
        // 左上到右下的浅色高光（近似原图斜向渐变）
        poly((P(x0 + 4, y0 + 4), P(x1 - 18, y0 + 4), P(x0 + 4, y1 - 18)), area: rgb("#f4f3fb"), close: true)
        tx(P((x0 + x1) / 2, (y0 + y1) / 2), str(n), size: 8.5pt, fill: rgb("#333344"))
      }
    }
  }
})
