// 关键示意图的 CeTZ 重绘（中文注释，供排版与视觉对照使用）
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#2c2c2c")
#let blue = rgb("#2468a0")
#let red = rgb("#b23a2b")
#let beige = rgb("#f1eadb")
#let grey = rgb("#d8d8d8")

// 近似光滑的闭合“定义域”曲线
#let blob(cx, cy, rx, ry, phase: 0) = {
  let pts = range(36).map(i => {
    let a = i / 36 * 2 * calc.pi
    let r = 1 + 0.10 * calc.sin(3 * a + phase) + 0.055 * calc.cos(5 * a)
    (cx + rx * r * calc.cos(a), cy + ry * r * calc.sin(a))
  })
  draw.catmull(..pts, close: true, fill: beige, stroke: (paint: ink, thickness: 0.8pt))
}

// 图 1.3：曲线的重新参数化
#let cetz13() = canvas({
  draw.line((0.25, 0.2), (0.25, 4.25), stroke: (paint: ink, thickness: 0.8pt), mark: (end: "stealth"))
  draw.line((0.2, 0.25), (4.45, 0.25), stroke: (paint: ink, thickness: 0.8pt), mark: (end: "stealth"))
  // 坐标轴标记：横轴为参数 t，纵轴为曲线位置 gamma(t)
  draw.content((4.42, -0.18), [$t$])
  draw.content((0.0, 4.28), [$gamma(t)$])
  draw.line((0.45, 0.15), (0.45, 0.34), stroke: 0.7pt)
  draw.line((3.72, 0.15), (3.72, 0.34), stroke: 0.7pt)
  draw.content((0.45, -0.2), [$c$])
  draw.content((3.72, -0.2), [$d$])
  draw.line((0.15, 0.52), (0.34, 0.52), stroke: 0.7pt)
  draw.line((0.15, 3.78), (0.34, 3.78), stroke: 0.7pt)
  draw.content((-0.1, 0.52), [$a$])
  draw.content((-0.1, 3.78), [$b$])
  // 严格递增的参数化映射（Catmull-Rom 平滑曲线）
  let pts = ((0.45, 0.52), (0.9, 0.85), (1.3, 1.05), (1.62, 1.32), (1.85, 1.8), (2.1, 2.38), (2.44, 2.93), (2.9, 3.38), (3.3, 3.64), (3.72, 3.78))
  draw.catmull(..pts, stroke: (paint: blue, thickness: 1.5pt))
})

// 图 2.1：曲线族空间与曲线的变分
#let cetz21() = canvas({
  // 左下方：参数区间 [a,b]
  draw.line((0.35, 0.42), (3.3, 0.42), stroke: (paint: ink, thickness: 0.8pt), mark: (end: "stealth"))
  for x in (0.85, 1.75, 2.7) {
    draw.line((x, 0.33), (x, 0.51), stroke: 0.7pt)
  }
  draw.content((0.85, 0.12), [$t_0$])
  draw.content((1.75, 0.12), [$0$])
  draw.content((2.7, 0.12), [$t_1$])
  // 映射箭头 gamma
  draw.bezier((3.35, 0.62), (4.35, 1.85), (4.05, 0.62), (3.85, 1.45), stroke: (paint: ink, thickness: 0.8pt), mark: (end: "stealth"))
  draw.content((3.55, 1.0), [$gamma$])
  draw.content((2.2, 2.85), [$C^infinity([a, b], RR^n)$])
  // 右侧：全体曲线构成的空间 M
  blob(6.3, 2.45, 2.35, 1.75, phase: 0.35)
  draw.content((5.75, 3.68), [$cal(M)$])
  // 若干条相邻曲线：细线表示 t 偏离 0 的曲线
  draw.bezier((4.75, 2.35), (7.2, 3.1), (5.35, 3.05), (6.0, 2.35), stroke: (paint: luma(150), thickness: 0.7pt))
  draw.bezier((5.4, 2.95), (7.15, 3.0), (6.05, 2.35), (6.55, 2.5), stroke: (paint: luma(150), thickness: 0.7pt))
  draw.bezier((5.0, 2.15), (6.8, 2.25), (5.6, 2.7), (6.15, 1.95), stroke: (paint: luma(150), thickness: 0.7pt))
  // 中心曲线 gamma_0 = gamma
  draw.bezier((4.9, 2.45), (6.65, 2.4), (5.65, 2.95), (6.05, 2.05), stroke: (paint: ink, thickness: 1.35pt))
  draw.bezier((6.65, 2.4), (7.35, 3.1), (6.9, 2.55), (6.8, 2.95), stroke: (paint: ink, thickness: 1.35pt))
  draw.content((5.22, 2.05), [$gamma_0 = gamma$])
  // 邻域中的变分曲线与变分向量场
  draw.circle((5.15, 2.72), radius: 0.045, fill: luma(120))
  draw.content((4.72, 2.02), [$gamma_(t_0)$])
  draw.circle((6.9, 2.58), radius: 0.045, fill: luma(120))
  draw.content((7.25, 2.15), [$gamma_(t_1)$])
  draw.line((5.85, 2.68), (6.12, 2.88), stroke: (paint: blue, thickness: 1pt), mark: (end: "stealth"))
  draw.content((6.2, 3.0), [$dot(gamma)$])
})

// 图 2.2：支集在内部的变分 gamma_t
#let cetz22() = canvas({
  // 所有曲线共享左右端点；中间部分逐渐变形
  let specs = (
    (3.35, 2.55),
    (2.95, 2.3),
    (2.55, 2.08),
    (2.15, 1.82),
  )
  for c in specs {
    draw.bezier((0.35, 0.65), (7.65, 1.45), (2.3, c.at(0)), (5.5, c.at(1)), stroke: (paint: luma(155), thickness: 0.8pt))
  }
  // 中间加粗的基准曲线
  draw.bezier((0.35, 0.65), (7.65, 1.45), (2.5, 1.35), (5.2, 2.05), stroke: (paint: ink, thickness: 1.5pt))
  // 曲线族标记与方向箭头（箭头指向左侧，表示 t 增大的方向）
  draw.content((3.6, 3.15), [$gamma_t$])
  draw.line((4.55, 3.05), (4.25, 3.05), stroke: (paint: ink, thickness: 0.7pt), mark: (end: "stealth"))
  draw.content((0.68, 0.3), [$gamma$])
})

// 图 6.4：切向量在微分映射下的像
#let cetz64() = canvas({
  // 左侧：参数区域 M 及其切平面
  blob(2.0, 3.05, 1.55, 1.05, phase: 0.52)
  draw.content((0.42, 4.08), [$RR^2$])
  draw.content((3.1, 3.92), [$M$])
  let plane1 = ((1.25, 2.65), (2.3, 2.45), (2.68, 3.02), (1.63, 3.24))
  draw.line(..plane1, close: true, fill: grey, stroke: (paint: luma(120), thickness: 0.6pt))
  draw.content((2.62, 2.3), text(size: 7pt, {[$T_p M$]}))
  // 切向量 X, Y
  draw.circle((1.94, 2.85), radius: 0.045, fill: ink)
  draw.content((1.74, 2.6), [$p$])
  draw.line((1.94, 2.85), (2.34, 3.16), stroke: (paint: red, thickness: 1.3pt), mark: (end: "stealth"))
  draw.line((1.94, 2.85), (2.5, 2.77), stroke: (paint: red, thickness: 1.3pt), mark: (end: "stealth"))
  draw.content((2.18, 3.24), [$X$])
  draw.content((2.66, 2.72), [$Y$])
  // 映射 f
  draw.bezier((2.4, 1.85), (3.75, 1.68), (3.0, 1.55), (3.2, 1.85), stroke: (paint: ink, thickness: 0.8pt), mark: (end: "stealth"))
  draw.content((3.05, 1.55), [$f$])
  // 右侧：像曲面 f(M) 及其切平面
  blob(6.55, 2.45, 2.3, 1.35, phase: 1.22)
  draw.content((8.55, 3.35), [$RR^3$])
  let plane2 = ((4.65, 2.2), (6.45, 2.62), (7.55, 2.18), (5.75, 1.76))
  draw.line(..plane2, close: true, fill: grey, stroke: (paint: luma(120), thickness: 0.6pt))
  // 像向量 df(X), df(Y)
  draw.line((5.78, 2.22), (6.55, 2.55), stroke: (paint: red, thickness: 1.3pt), mark: (end: "stealth"))
  draw.line((5.78, 2.22), (6.75, 2.06), stroke: (paint: red, thickness: 1.3pt), mark: (end: "stealth"))
  draw.content((6.32, 2.82), [$d f (X)$])
  draw.content((6.78, 1.72), [$d f (Y)$])
})

// 图 8.1：曲面在一点处的单位法向量
#let cetz81() = canvas({
  // 左侧参数区域
  blob(2.0, 3.05, 1.55, 1.05, phase: 0.52)
  draw.content((3.1, 3.92), [$M$])
  draw.content((0.42, 4.08), [$RR^2$])
  let plane1 = ((1.25, 2.65), (2.3, 2.45), (2.68, 3.02), (1.63, 3.24))
  draw.line(..plane1, close: true, fill: grey, stroke: (paint: luma(120), thickness: 0.6pt))
  draw.circle((1.94, 2.85), radius: 0.045, fill: ink)
  draw.content((1.74, 2.6), [$p$])
  draw.line((1.94, 2.85), (2.34, 3.16), stroke: (paint: red, thickness: 1.2pt), mark: (end: "stealth"))
  draw.line((1.94, 2.85), (2.5, 2.77), stroke: (paint: red, thickness: 1.2pt), mark: (end: "stealth"))
  draw.content((2.18, 3.24), [$X$])
  draw.content((2.66, 2.72), [$Y$])
  // 映射 f
  draw.bezier((2.4, 1.85), (3.75, 1.68), (3.0, 1.55), (3.2, 1.85), stroke: (paint: ink, thickness: 0.8pt), mark: (end: "stealth"))
  draw.content((3.05, 1.55), [$f$])
  // 右侧曲面与切平面
  blob(6.55, 2.45, 2.3, 1.35, phase: 1.22)
  draw.content((8.55, 3.35), [$RR^3$])
  let plane2 = ((4.65, 2.2), (6.45, 2.62), (7.55, 2.18), (5.75, 1.76))
  draw.line(..plane2, close: true, fill: grey, stroke: (paint: luma(120), thickness: 0.6pt))
  draw.line((5.78, 2.22), (6.45, 2.3), stroke: (paint: luma(90), thickness: 0.9pt), mark: (end: "stealth"))
  draw.line((5.78, 2.22), (6.55, 2.02), stroke: (paint: luma(90), thickness: 0.9pt), mark: (end: "stealth"))
  draw.content((6.3, 2.72), [$d f (X)$])
  draw.content((6.78, 1.72), [$d f (Y)$])
  // 单位法向量 N(p) 垂直切平面向上
  draw.circle((5.78, 2.22), radius: 0.05, fill: ink)
  draw.line((5.78, 2.22), (5.78, 3.35), stroke: (paint: red, thickness: 1.5pt), mark: (end: "stealth"))
  draw.content((5.98, 3.4), [$N(p)$])
})
