// 图 3.48 —— 人类 1 号染色体模式图（ideogram，原图 640×240）
// 水平白色染色体条（黑框）、内部黑/灰带型与着丝粒；左侧标注 chr1。
#import "/figures/_vec_common.typ": *
#let W = 640
#let H = 240
#let u = 8 / W

#fig(W, H, u, P => {
  // 背景灰条
  box(P, 12, 60, 628, 160, fill: rgb("#EBEBEB"), paint: none)
  // 染色体主体
  let bx0 = 95
  let bx1 = 585
  let by0 = 92
  let by1 = 118
  box(P, bx0, by0, bx1, by1, fill: white, paint: rgb("#333333"), sw: 1.4pt)
  // 带型（按原图黑白灰相间的片段近似）
  let bands = (
    (0.01, 0.03, rgb("#333333")), (0.04, 0.06, rgb("#888888")), (0.08, 0.10, rgb("#BDBDBD")),
    (0.12, 0.14, rgb("#555555")), (0.17, 0.20, rgb("#333333")), (0.22, 0.24, rgb("#AAAAAA")),
    (0.26, 0.29, rgb("#777777")), (0.31, 0.34, rgb("#333333")), (0.36, 0.39, rgb("#CCCCCC")),
    (0.41, 0.44, rgb("#555555")), (0.46, 0.49, rgb("#999999")), (0.52, 0.55, rgb("#333333")),
    (0.57, 0.60, rgb("#777777")), (0.62, 0.65, rgb("#BBBBBB")), (0.67, 0.70, rgb("#444444")),
    (0.72, 0.75, rgb("#888888")), (0.77, 0.79, rgb("#CCCCCC")), (0.82, 0.85, rgb("#333333")),
    (0.87, 0.90, rgb("#777777")), (0.92, 0.95, rgb("#444444")), (0.96, 0.985, rgb("#999999")),
  )
  let w = bx1 - bx0
  for (f0, f1, col) in bands {
    box(P, bx0 + f0 * w, by0 + 1, bx0 + f1 * w, by1 - 1, fill: col, paint: none)
  }
  // 着丝粒（红色高亮小块）
  box(P, bx0 + 0.452 * w, by0 - 4, bx0 + 0.475 * w, by1 + 4, fill: rgb("#C0392B"), paint: rgb("#7B241C"), sw: 1pt)
  // 左侧标签
  t(P, 55, 105, "chr1", size: 11pt, anchor: "center")
}, size: 8pt)
