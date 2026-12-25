// CeTZ 重绘示意图与中文标注辅助函数
#import "@preview/cetz:0.5.0": canvas, draw

#let ink = rgb("#222222")
#let blue = rgb("#2f5597")
#let red = rgb("#b03a2e")
#let green = rgb("#2e7d32")
#let orange = rgb("#c56a00")
#let gray = luma(125)
#let light = luma(238)

// ---------- 通用坐标轴 ----------
#let _axes(w: 8.2, h: 5.0, xlab: [x], ylab: [y], xmax: 10, ymax: 10) = {
  import draw: *
  line((0, 0), (w, 0), stroke: 0.8pt + ink, mark: (end: (symbol: ">", fill: ink)))
  line((0, 0), (0, h), stroke: 0.8pt + ink, mark: (end: (symbol: ">", fill: ink)))
  content((w - 0.15, -0.42), text(size: 9pt, {xlab}))
  content((-0.12, h - 0.15), anchor: "east", text(size: 9pt, {ylab}))
  content((-0.28, -0.38), text(size: 8pt, {$0$}))
}

// 两个线性/曲线函数图（相交或不相交）
#let plot2(xlab: [x], ylab: [y], l1: [曲线 1], l2: [曲线 2],
           c1: blue, c2: red, falling1: false, falling2: true,
           w: 8.2, h: 4.9) = canvas({
  import draw: *
  _axes(w: w, h: h, xlab: xlab, ylab: ylab)
  let y1(x) = if falling1 { 7.6 - 0.62 * x } else { 1.2 + 0.58 * x }
  let y2(x) = if falling2 { 7.8 - 0.55 * x } else { 1.0 + 0.62 * x }
  line((0.25, y1(0.25)), (8.0, y1(8.0)), stroke: 1.1pt + c1)
  line((0.25, y2(0.25)), (8.0, y2(8.0)), stroke: 1.1pt + c2)
  content((7.9, y1(7.9) + 0.45), text(size: 8.6pt, fill: c1, {l1}))
  content((7.9, y2(7.9) + 0.45), text(size: 8.6pt, fill: c2, {l2}))
})

// 图 5.23：互动的例子（后动者获益超过先动者）
// 横轴 A、纵轴 a，范围 0–2；实线为最佳反应函数，虚线为无差异曲线。
#let plot523() = canvas({
  import draw: *
  let ox = 0.95
  let oy = 1.72
  let S = 5.8
  let u = S / 2
  let purple = rgb("#9b3d92")
  let p(A, a) = (ox + A * u, oy + a * u)

  // 网格
  for i in range(0, 21) {
    let v = i / 10
    line(p(v, 0), p(v, 2), stroke: 0.25pt + luma(236))
    line(p(0, v), p(2, v), stroke: 0.25pt + luma(236))
  }

  // 坐标轴与刻度（0、1、2）
  line(p(0, 0), (ox + S + 0.24, oy), stroke: 0.8pt + ink, mark: (end: (symbol: ">", fill: ink)))
  line(p(0, 0), (ox, oy + S + 0.24), stroke: 0.8pt + ink, mark: (end: (symbol: ">", fill: ink)))
  for v in (0, 1, 2) {
    line((ox + v * u, oy), (ox + v * u, oy - 0.1), stroke: 0.7pt + ink)
    line((ox, oy + v * u), (ox - 0.1, oy + v * u), stroke: 0.7pt + ink)
    content((ox + v * u, oy - 0.33), text(size: 8pt, str(v)))
    content((ox - 0.25, oy + v * u), text(size: 8pt, str(v)))
  }
  content((ox + S + 0.42, oy), text(size: 9pt, {$A$}))
  content((ox - 0.02, oy + S + 0.42), text(size: 9pt, {$a$}))

  // Upper 的无差异曲线：U = 1 + 2A + a + aA − 1.5A²
  let upper-a(U, A) = (U - 1 - 2 * A + 1.5 * A * A) / (1 + A)
  for (U, A0) in ((3.5, 0.132), (3.595, 0.158)) {
    let pts = ()
    for k in range(0, 81) {
      let A = A0 + (2 - A0) * k / 80
      pts.push(p(A, upper-a(U, A)))
    }
    line(..pts, stroke: (paint: orange, thickness: 0.8pt, dash: "dashed"))
  }

  // Lower 的无差异曲线（与 Upper 对称）：u = 1 + 2a + A + aA − 1.5a²
  let lower-A(u0, a) = (u0 - 1 - 2 * a + 1.5 * a * a) / (1 + a)
  for (u0, a0) in ((3.5, 0.132), (4.085, 0.306)) {
    let pts = ()
    for k in range(0, 81) {
      let a = a0 + (2 - a0) * k / 80
      pts.push(p(lower-A(u0, a), a))
    }
    line(..pts, stroke: (paint: blue, thickness: 0.8pt, dash: "dashed"))
  }

  // 最佳反应函数：a*(A) = 2/3 + A/3，A*(a) = 2/3 + a/3
  line(p(0, 2 / 3), p(2, 4 / 3), stroke: 1.15pt + blue)
  line(p(2 / 3, 0), p(4 / 3, 2), stroke: 1.15pt + orange)

  // 纳什均衡 N 与先动者解 (A^F, a^F)
  let AF = 1.285
  let aF = 2 / 3 + AF / 3
  circle(p(1, 1), radius: 0.075, fill: green, stroke: none)
  circle(p(AF, aF), radius: 0.075, fill: purple, stroke: none)

  // 标签（避开曲线与坐标轴）
  content(p(1.35, 2.23), text(size: 8.6pt, fill: orange, {$A^*(a)$}))
  content(p(1.72, 1.61), text(size: 8.6pt, fill: blue, {$a^*(A)$}))
  content(p(1.13, 0.80), text(size: 8.4pt, fill: green, {$N$}))
  content(p(1.72, 0.70), text(size: 8.2pt, fill: purple, {$(A^F, a^F)$}))

  // 图例：颜色区分玩家，实线/虚线区分最佳反应与无差异曲线
  let ly1 = 0.86
  let ly2 = 0.46
  let lx1 = 0.95
  let lx2 = 4.10
  line((lx1, ly1), (lx1 + 0.42, ly1), stroke: 1.15pt + blue)
  content((lx1 + 0.5, ly1), anchor: "west", text(size: 7.2pt, fill: ink)[Lower 最佳反应])
  line((lx1, ly2), (lx1 + 0.42, ly2), stroke: (paint: blue, thickness: 0.8pt, dash: "dashed"))
  content((lx1 + 0.5, ly2), anchor: "west", text(size: 7.2pt, fill: ink)[Lower 无差异曲线])
  line((lx2, ly1), (lx2 + 0.42, ly1), stroke: 1.15pt + orange)
  content((lx2 + 0.5, ly1), anchor: "west", text(size: 7.2pt, fill: ink)[Upper 最佳反应])
  line((lx2, ly2), (lx2 + 0.42, ly2), stroke: (paint: orange, thickness: 0.8pt, dash: "dashed"))
  content((lx2 + 0.5, ly2), anchor: "west", text(size: 7.2pt, fill: ink)[Upper 无差异曲线])
})

// 一条下降、一条上升（市场/最佳反应）
#let plot-cross(xlab: [x], ylab: [y], l1: [需求], l2: [供给],
                c1: blue, c2: red, w: 8.2, h: 4.9) = canvas({
  import draw: *
  _axes(w: w, h: h, xlab: xlab, ylab: ylab)
  line((0.35, 7.5), (7.7, 1.25), stroke: 1.1pt + c1)
  line((0.35, 1.3), (7.7, 7.4), stroke: 1.1pt + c2)
  content((0.55, 7.85), text(size: 8.6pt, fill: c1, {l1}))
  content((5.55, 7.55), text(size: 8.6pt, fill: c2, {l2}))
  let xstar = 4.05
  let ystar = 4.35
  line((xstar, 0), (xstar, ystar), stroke: (paint: gray, thickness: 0.5pt, dash: "dashed"))
  line((0, ystar), (xstar, ystar), stroke: (paint: gray, thickness: 0.5pt, dash: "dashed"))
  content((xstar - 0.05, -0.42), text(size: 8.3pt, {[交点]}))
})

// 无差异曲线 + 预算线/最优选择
#let indiffplot(xlab: [商品 $x$], ylab: [商品 $y$], labels: (), w: 8.2, h: 4.9) = canvas({
  import draw: *
  _axes(w: w, h: h, xlab: xlab, ylab: ylab)
  line((0.4, 7.4), (7.6, 0.8), stroke: 1.0pt + orange)
  let curves = ((1.6, 1.1), (2.6, 1.6), (3.7, 2.3))
  for (i, (cx, cy)) in curves.enumerate() {
    let pts = ()
    for k in range(0, 13) {
      let t = k / 12
      let x = 0.8 + t * 5.8
      let y = cy + cx / (x - 0.25)
      if y < 8.4 { pts.push((x, y)) }
    }
    if pts.len() >= 2 { line(..pts, stroke: 0.95pt + blue) }
  }
  let x0 = 3.6
  let y0 = 1.75
  circle((x0, y0), radius: 0.09, fill: red, stroke: none)
  line((x0, 0), (x0, y0), stroke: (paint: gray, thickness: 0.45pt, dash: "dashed"))
  line((0, y0), (x0, y0), stroke: (paint: gray, thickness: 0.45pt, dash: "dashed"))
  content((6.35, 1.1), text(size: 8.4pt, fill: orange, {[预算约束]}))
  content((1.6, 5.9), text(size: 8.4pt, fill: blue, {[无差异曲线]}))
  if labels.len() > 0 {
    content((3.7, 2.25), text(size: 8.4pt, fill: red, {labels.at(0)}))
  }
})

// 动态/演化曲线与 45 度线、多个均衡
#let dynplot(xlab: [\(p\)], ylab: [\(Delta p\)], labels: (), w: 8.2, h: 4.9) = canvas({
  import draw: *
  _axes(w: w, h: h, xlab: xlab, ylab: ylab)
  line((0.2, 0.4), (7.8, 0.4), stroke: (paint: gray, thickness: 0.5pt, dash: "dashed"))
  let pts = ()
  for k in range(0, 21) {
    let t = k / 20
    let x = 0.6 + t * 6.9
    let y = 4.2 + 2.7 * (1 / (1 + calc.exp(-(t - 0.5) * 8)) - 0.5) * 1.6
    pts.push((x, y))
  }
  line(..pts, stroke: 1.15pt + blue)
  for (i, xx) in (1.6, 3.9, 6.4).enumerate() {
    circle((xx, 4.2), radius: 0.08, fill: red, stroke: none)
    content((xx, 3.55), text(size: 8pt, {if i < labels.len() { labels.at(i) } else { $E_(#i)$ }}))
  }
  content((6.55, 6.7), text(size: 8.4pt, fill: blue, {[动态曲线]}))
})

// 环状邻里结构（12 个居民，甲乙两类）
#let ringmix(pattern, note: none, w: 8.2, h: 4.4) = canvas({
  import draw: *
  let n = pattern.len()
  let R = 1.75
  let cx = 4.1
  let cy = 2.1
  for i in range(n) {
    let a = i * 360deg / n
    let pos = (cx + R * calc.cos(a), cy + R * calc.sin(a))
    let p = pos
    let q = (cx + R * calc.cos((i + 1) * 360deg / n), cy + R * calc.sin((i + 1) * 360deg / n))
    if i < n - 1 { line(pos, q, stroke: 0.55pt + luma(170)) }
    let col = if pattern.at(i) == "A" { blue } else { orange }
    circle(pos, radius: 0.2, fill: col, stroke: 0.6pt + white)
    content(pos, text(size: 7.6pt, fill: white, {if pattern.at(i) == "A" { [甲] } else { [乙] }}))
  }
  line((cx + R * calc.cos((n - 1) * 360deg / n), cy + R * calc.sin((n - 1) * 360deg / n)), (cx + R, cy), stroke: 0.55pt + luma(170))
  if note != none {
    content((4.1, 3.9), text(size: 8.8pt, fill: gray, note))
  }
  content((7.1, 2.1), text(size: 8.4pt, fill: gray, {[蓝：甲类　/　橙：乙类]}))
})

// 网络图（环形节点与边）
#let netplot(labels: (), edges: (), note: none, w: 8.2, h: 4.3) = canvas({
  import draw: *
  let n = labels.len()
  let R = 1.65
  let cx = 4.1
  let cy = 2.15
  let pts = ()
  for i in range(n) {
    let a = 90deg + i * 360deg / n
    pts.push((cx + R * calc.cos(a), cy + R * calc.sin(a)))
  }
  for (i, j) in edges {
    line(pts.at(i), pts.at(j), stroke: 0.7pt + luma(120))
  }
  for i in range(n) {
    circle(pts.at(i), radius: 0.22, fill: if i == 0 { orange } else { blue }, stroke: 0.6pt + white)
    content(pts.at(i), text(size: 8pt, fill: white, {str(i + 1)}))
  }
  if note != none { content((4.1, 0.25), text(size: 8.6pt, fill: gray, {note})) }
})

// 扩展式博弈树（两阶段，2×2 枝）
#let gametree(root: [参与者 1], branches: ([行动 A], [行动 B]), leaves: ([], [], [], []), w: 8.4, h: 4.6) = canvas({
  import draw: *
  let x0 = 0.7
  let x1 = 3.6
  let x2 = 6.9
  let y0 = h / 2
  content((x0 - 0.35, y0), text(size: 8.6pt, {root}))
  circle((x0, y0), radius: 0.07, fill: ink, stroke: none)
  line((x0, y0), (x2, 0.5), stroke: 0.7pt + ink)
  line((x0, y0), (x2, h - 0.5), stroke: 0.7pt + ink)
  content((x1, h - 1.05), text(size: 8.4pt, {branches.at(0)}))
  content((x1, 1.05), text(size: 8.4pt, {branches.at(1)}))
  circle((x1, h - 0.55), radius: 0.06, fill: ink, stroke: none)
  circle((x1, 0.55), radius: 0.06, fill: ink, stroke: none)
  line((x1, h - 0.55), (x2, h - 0.35), stroke: 0.65pt + ink)
  line((x1, h - 0.55), (x2, h - 1.55), stroke: 0.65pt + ink)
  line((x1, 0.55), (x2, 1.55), stroke: 0.65pt + ink)
  line((x1, 0.55), (x2, 0.35), stroke: 0.65pt + ink)
  for (i, yy) in (h - 0.35, h - 1.55, 1.55, 0.35).enumerate() {
    if i < leaves.len() and leaves.at(i) != [] {
      content((x2 + 0.55, yy), text(size: 8.3pt, {leaves.at(i)}))
    }
  }
  content((x1 - 0.25, h - 1.5), text(size: 7.8pt, fill: gray, {[参与者 2]}))
  content((x1 - 0.25, 1.5), text(size: 7.8pt, fill: gray, {[参与者 2]}))
})

// 治理三角形
#let governance-tri() = canvas({
  import draw: *
  let p1 = (4.1, 3.7)
  let p2 = (1.5, 0.6)
  let p3 = (6.7, 0.6)
  line(p1, p2, p3, close: true, stroke: 0.9pt + gray)
  circle(p1, radius: 0.55, fill: blue.lighten(78%), stroke: 0.8pt + blue)
  circle(p2, radius: 0.55, fill: orange.lighten(80%), stroke: 0.8pt + orange)
  circle(p3, radius: 0.55, fill: green.lighten(80%), stroke: 0.8pt + green)
  content(p1, text(size: 8.6pt, fill: blue, {[政府]}))
  content(p2, text(size: 8.6pt, fill: orange, {[市场]}))
  content(p3, text(size: 8.6pt, fill: green, {[公民社会]}))
  content((3.15, 1.85), text(size: 8pt, fill: gray, {[混合治理]}))
  content((5.15, 1.85), text(size: 8pt, fill: gray, {[规制与激励]}))
  content((4.1, 0.25), text(size: 8pt, fill: gray, {[自治与规范]}))
})

// 中文词云示意
#let wordcloud-zh() = canvas({
  import draw: *
  let words = (([不平等], 15pt, blue, (2.7, 3.35)), ([贫困], 12pt, red, (5.4, 3.45)),
               ([气候变化], 12pt, green, (2.5, 2.35)), ([失业], 10.5pt, orange, (5.6, 2.55)),
               ([通胀], 9.5pt, ink, (4.2, 1.75)), ([可持续性], 10pt, green, (1.35, 1.35)),
               ([环境], 9pt, green, (6.85, 1.55)), ([疫情], 9pt, gray, (4.25, 4.35)),
               ([增长], 9pt, blue, (6.6, 4.05)), ([公平], 9pt, red, (1.25, 4.0)))
  for (t, sz, col, pos) in words {
    content(pos, text(size: sz, fill: col, {t}))
  }
  content((4.1, 0.2), text(size: 8pt, fill: gray, {[字号示意提及频率的相对高低]}))
})

// 三节点/两节点分配示意
#let distnodes(items) = canvas({
  import draw: *
  let n = items.len()
  let w = 7.6
  let gap = w / n
  for (i, (lab, val, col)) in items.enumerate() {
    let x = gap * (i + 0.5)
    let y = 2.1
    circle((x, y), radius: 0.42, fill: col.lighten(75%), stroke: 0.8pt + col)
    content((x, y), text(size: 8.2pt, fill: col, {lab}))
    content((x, y - 0.85), text(size: 8.2pt, fill: gray, {val}))
  }
})

// 通用三框流程
#let boxes3(l1: [制度], l2: [策略], l3: [结果], note: none) = canvas({
  import draw: *
  let ys = 2.1
  for (i, lab) in (l1, l2, l3).enumerate() {
    let x = 0.4 + i * 2.7
    rect((x, ys - 0.5), (x + 2.0, ys + 0.5), fill: light, stroke: 0.7pt + gray, radius: 2pt)
    content((x + 1.0, ys), text(size: 8.8pt, {lab}))
    if i < 2 {
      line((x + 2.05, ys), (x + 2.6, ys), stroke: 0.8pt + ink, mark: (end: (symbol: ">", fill: ink)))
    }
  }
  if note != none { content((4.1, 0.5), text(size: 8.2pt, fill: gray, {note})) }
})

// 通用柱状/时间序列简图
#let barplot(labels: (), heights: (), ylab: [比例], xlab: [时期], col: blue) = canvas({
  import draw: *
  _axes(w: 8.2, h: 4.3, xlab: xlab, ylab: ylab)
  let n = heights.len()
  let bw = 6.4 / n * 0.62
  for (i, v) in heights.enumerate() {
    let x = 0.85 + i * (6.4 / n)
    let hh = v
    rect((x, 0.35), (x + bw, 0.35 + hh), fill: col.lighten(55%), stroke: 0.5pt + col)
    if i < labels.len() { content((x + bw / 2, -0.42), text(size: 7.6pt, {labels.at(i)})) }
  }
})

#let linechart(labels: (), values: (), ylab: [比率], xlab: [年份], col: blue) = canvas({
  import draw: *
  _axes(w: 8.2, h: 4.3, xlab: xlab, ylab: ylab)
  let n = values.len()
  let pts = ()
  for (i, v) in values.enumerate() {
    let x = 0.85 + i * (6.5 / (n - 1))
    let y = 0.5 + v
    pts.push((x, y))
  }
  line(..pts, stroke: 1.1pt + col)
  for (i, v) in values.enumerate() {
    let x = 0.85 + i * (6.5 / (n - 1))
    circle((x, 0.5 + v), radius: 0.055, fill: col, stroke: none)
    if i < labels.len() and labels.len() <= 8 { content((x, -0.42), text(size: 7.4pt, {labels.at(i)})) }
  }
})

// 常用图片插图
#let picimg(path, width) = image(path, width: width)
#let chartimg(path, width) = image(path, width: width)
