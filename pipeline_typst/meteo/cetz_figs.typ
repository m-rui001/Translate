// 用 CeTZ 重绘书中若干关键示意图（中文标注/中文注释，版式对照原图）
// 说明：这些图在原书中为纯矢量示意图，重绘后与原图保持相同的格点/箭头布局。

#import "@preview/cetz:0.5.0": canvas, draw

// ---------- 图 4.1：时间–空间有限差分网格 ----------
// 原图：横轴 x、纵轴 t；绿色点为时空中心格式所用格点，
// 红色点为初始条件，蓝色点为边界，棕色点为“此时此地”点 (j,n)。
#let fig41-grid() = canvas(length: 0.78cm, {
  import draw: *
  let ink = rgb("#222222")
  let blue = rgb("#2f5597")
  let green = rgb("#3b7a3b")
  let red = rgb("#c00000")
  let brown = rgb("#8c5a2b")
  let dash = (paint: luma(90), thickness: 0.45pt, dash: "dashed")

  // 网格列（x 方向）与行（t 方向）
  let xs = (0, 1.2, 2.4, 4.2, 5.6, 7.0, 8.8)
  let ys = (0, 0.85, 1.7, 3.0, 4.2, 5.4, 6.6, 7.6)
  for x in xs.slice(1) {
    line((x, 0), (x, 7.6), stroke: dash)
  }
  for y in ys.slice(1) {
    line((0, y), (8.8, y), stroke: dash)
  }
  // 坐标轴
  line((0, 0), (9.5, 0), stroke: 0.9pt + ink, mark: (end: (symbol: ">", fill: ink)))
  line((0, 0), (0, 8.2), stroke: 0.9pt + ink, mark: (end: (symbol: ">", fill: ink)))
  content((9.45, 0.35), $x$)
  content((0.45, 8.0), $t$)

  // 初始条件点（底行，红色）
  for x in xs { circle((x, 0), radius: 0.13, fill: red, stroke: none) }
  // 边界点（左右两列，蓝色）
  for y in ys.slice(1) {
    circle((0, y), radius: 0.13, fill: blue, stroke: none)
    circle((8.8, y), radius: 0.13, fill: blue, stroke: none)
  }

  // 中心格式使用的绿色格点
  for p in ((4.2, 5.4), (2.4, 4.2), (5.6, 4.2), (4.2, 3.0)) {
    circle(p, radius: 0.14, fill: green, stroke: none)
  }
  // “此时此地”点 (j,n)
  circle((4.2, 4.2), radius: 0.14, fill: brown, stroke: none)

  // 步长标注
  line((4.2, 7.0), (5.6, 7.0), stroke: 0.7pt + ink, mark: (start: (symbol: ">", fill: ink), end: (symbol: ">", fill: ink)))
  content((4.9, 6.55), $Delta x$)
  line((1.2, 5.4), (1.2, 6.6), stroke: 0.7pt + ink, mark: (start: (symbol: ">", fill: ink), end: (symbol: ">", fill: ink)))
  content((1.8, 6.0), $Delta t$)

  // 坐标刻度标签
  content((0, -0.55), $0$)
  content((1.2, -0.55), $1$)
  content((2.4, -0.55), $j-1$)
  content((4.2, -0.55), $j$)
  content((5.6, -0.55), $j+1$)
  content((8.8, -0.55), $J X$)
  content((-0.55, 0), $0$)
  content((-0.45, 1.7), $1$)
  content((-0.55, 3.0), $n-1$)
  content((-0.45, 4.2), $n$)
  content((-0.75, 5.4), $n+1$)
  content((-0.60, 7.6), $N T$)
})

// ---------- 图 12.11：一维有限体积模式的时空网格 ----------
// 原图：阴影单元 V_i^(n+1/2) 为空间 [x_(i-1/2), x_(i+1/2)] 与时间 [t_n, t_(n+1)] 构成的单元；
// 红色箭头表示流入、流出该单元的通量。
#let fig1211-fv() = canvas(length: 0.9cm, {
  import draw: *
  let blue = rgb("#2f5597")
  let red = rgb("#d62728")
  let ink = rgb("#222222")

  // 粗网格（蓝色实线）与细网格（黑色虚线）
  let bx = (0.8, 2.4, 4.0, 5.6, 7.2, 8.8)
  let by = (0.8, 2.2, 3.6, 5.0, 6.4, 7.8)
  for x in bx { line((x, 0.8), (x, 7.8), stroke: 0.9pt + blue) }
  for y in by { line((0.8, y), (8.8, y), stroke: 0.9pt + blue) }
  let sx = (0.8, 1.6, 2.4, 3.2, 4.0, 4.8, 5.6, 6.4, 7.2, 8.0, 8.8)
  let sy = (0.8, 1.5, 2.2, 2.9, 3.6, 4.3, 5.0, 5.7, 6.4, 7.1, 7.8)
  for x in sx.slice(1, -1) {
    line((x, 0.8), (x, 7.8), stroke: (paint: ink, thickness: 0.4pt, dash: "dashed"))
  }
  for y in sy.slice(1, -1) {
    line((0.8, y), (8.8, y), stroke: (paint: ink, thickness: 0.4pt, dash: "dashed"))
  }
  // 阴影单元：x ∈ [4.0, 5.6]，t ∈ [3.6, 5.0]
  rect((4.0, 3.6), (5.6, 5.0), fill: luma(215), stroke: none)
  // 流入、流出通量（红色双向箭头）
  line((3.2, 4.3), (3.9, 4.3), stroke: 0.8pt + red, mark: (start: (symbol: ">", fill: red), end: (symbol: ">", fill: red)))
  line((5.7, 4.3), (6.4, 4.3), stroke: 0.8pt + red, mark: (start: (symbol: ">", fill: red), end: (symbol: ">", fill: red)))
  content((4.8, 4.3), $V_i^(n+1\/2)$)

  // 坐标轴
  line((0.8, 0.8), (9.6, 0.8), stroke: 0.9pt + ink, mark: (end: (symbol: ">", fill: ink)))
  line((0.8, 0.8), (0.8, 8.4), stroke: 0.9pt + ink, mark: (end: (symbol: ">", fill: ink)))
  content((9.4, 0.3), $x$)
  content((0.25, 8.2), $t$)

  // 空间与时间步长
  line((4.0, 8.15), (5.6, 8.15), stroke: 0.7pt + blue, mark: (start: (symbol: ">", fill: blue), end: (symbol: ">", fill: blue)))
  content((4.8, 7.85), $Delta x$)
  line((9.15, 3.6), (9.15, 5.0), stroke: 0.7pt + blue, mark: (start: (symbol: ">", fill: blue), end: (symbol: ">", fill: blue)))
  content((9.65, 4.3), $Delta t$)

  // 刻度标签
  content((2.4, 0.25), $i-1$)
  content((4.4, 0.25), $i$)
  content((6.4, 0.25), $i+1$)
  content((0.25, 5.0), $n+1$)
  content((0.25, 3.6), $n$)
})
