#import "@preview/cetz:0.5.3": canvas, draw

// ============================================================
//  CeTZ 重绘示意图（中文标注）
// ============================================================
#let c-ink = rgb("#222222")
#let c-blue = rgb("#1b6f8f")
#let c-green = rgb("#1d7a5f")
#let c-red = rgb("#c0392b")
#let c-orange = rgb("#b9770e")
#let c-fill = rgb("#eef5f8")

// ---------- 图 1.5 / 1.6 等：可处理优化问题的层级 ----------
// note: 可选红色说明（如“这类问题应用极少”），highlight: 可高亮某一层
#let fig-hierarchy(note: none, highlight: none, year-note: none) = canvas(length: 0.82cm, {
  import draw: *
  // 外层椭圆
  draw.circle((0, 0), radius: (4.9, 2.95), fill: white, stroke: (paint: c-ink, thickness: 0.9pt))
  // 顶部标题带
  draw.rect((-1.85, 2.12), (1.85, 2.62), fill: c-blue, stroke: none, radius: 0.04)
  draw.content((0, 2.37), text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, fill: white, weight: "bold")[凸优化])
  // 各层椭圆
  let ent(x, y, rx, ry, title, year, hl: false) = {
    let fc = if hl { rgb("#f2c14e") } else { c-green }
    let tc = if hl { rgb("#222222") } else { white }
    draw.circle((x, y), radius: (rx, ry), fill: fc, stroke: (paint: luma(60), thickness: 0.5pt))
    draw.content((x, y), text(font: ("Noto Sans SC", "Times New Roman"), size: 7.6pt, fill: tc, weight: "bold")[
      #title#if year != none [\ #year]
    ], anchor: "center")
  }
  ent(-2.55, 1.20, 1.75, 0.52, [最小二乘], [1800s], hl: highlight == "ls")
  ent(2.05, 1.20, 2.05, 0.52, [线性规划 (LP)], [1939], hl: highlight == "lp")
  ent(0, 0.20, 3.45, 0.52, [二次规划 (QP)], [1956], hl: highlight == "qp")
  ent(0, -0.78, 3.15, 0.52, [二阶锥规划 (SOCP)], [1994], hl: highlight == "socp")
  ent(0, -1.78, 2.55, 0.50, [半定规划 (SDP)], [1994], hl: highlight == "sdp")
  draw.content((0, -2.48), text(size: 8pt, fill: c-ink)[……], anchor: "center")
  if note != none {
    draw.content((0, -3.28), text(font: ("Noto Sans SC", "Times New Roman"), size: 8pt, fill: c-red)[#note], anchor: "center")
  }
})

// ---------- 图 1.7：凸集与非凸集示例 ----------
#let fig-convex-sets() = canvas(length: 0.9cm, {
  import draw: *
  let panel(x0, y0, title, drawbody) = {
    draw.rect((x0, y0), (x0 + 2.7, y0 + 1.7), fill: white, stroke: (paint: luma(205), thickness: 0.5pt))
    drawbody(x0, y0)
    draw.content((x0 + 1.35, y0 - 0.32), text(font: ("Noto Sans SC", "Times New Roman"), size: 7.6pt, fill: c-ink)[#title], anchor: "center")
  }
  // 左上：线段（凸）
  panel(-3.1, 1.35, [线段（凸）], (x0, y0) => {
    draw.line((x0 + 0.35, y0 + 0.8), (x0 + 2.35, y0 + 0.9), stroke: (paint: c-blue, thickness: 1.1pt))
    draw.circle((x0 + 0.35, y0 + 0.8), radius: 0.06, fill: c-blue, stroke: none)
    draw.circle((x0 + 2.35, y0 + 0.9), radius: 0.06, fill: c-blue, stroke: none)
  })
  // 右上：断开的线（非凸）
  panel(0.4, 1.35, [断开的线（非凸）], (x0, y0) => {
    draw.line((x0 + 0.25, y0 + 0.9), (x0 + 1.10, y0 + 0.85), stroke: (paint: c-blue, thickness: 1.1pt))
    draw.line((x0 + 1.55, y0 + 0.83), (x0 + 2.45, y0 + 0.77), stroke: (paint: c-blue, thickness: 1.1pt))
    draw.circle((x0 + 0.25, y0 + 0.9), radius: 0.06, fill: c-blue, stroke: none)
    draw.circle((x0 + 2.45, y0 + 0.77), radius: 0.06, fill: c-blue, stroke: none)
  })
  // 左下：闭合多边形（凸）
  panel(-3.1, -1.25, [闭合多边形（凸）], (x0, y0) => {
    let pts = ((x0 + 1.2, y0 + 0.32), (x0 + 2.0, y0 + 0.52), (x0 + 2.15, y0 + 1.2), (x0 + 1.4, y0 + 1.42), (x0 + 0.6, y0 + 1.0))
    draw.line(..pts, close: true, fill: rgb("#d8eef5"), stroke: (paint: c-ink, thickness: 1.0pt))
  })
  // 右下：仅边界多边形（非凸：内部缺失）
  panel(0.4, -1.25, [仅边界多边形（非凸）], (x0, y0) => {
    let pts = ((x0 + 1.2, y0 + 0.32), (x0 + 2.0, y0 + 0.52), (x0 + 2.15, y0 + 1.2), (x0 + 1.4, y0 + 1.42), (x0 + 0.6, y0 + 1.0))
    for i in range(pts.len()) {
      draw.line(pts.at(i), pts.at(calc.rem(i + 1, pts.len())), stroke: (paint: c-ink, thickness: 1.0pt))
    }
    draw.content((x0 + 1.4, y0 + 0.88), text(size: 7pt, fill: luma(140))[空], anchor: "center")
  })
})

// ---------- 图 1.8：凸函数的几何直观 ----------
#let fig-convex-func() = canvas(length: 1.05cm, {
  import draw: *
  draw.line((-3.4, 0), (3.6, 0), stroke: (paint: c-ink, thickness: 0.7pt), mark: (end: "stealth", scale: 0.3))
  draw.line((-3.0, -0.3), (-3.0, 3.2), stroke: (paint: c-ink, thickness: 0.7pt), mark: (end: "stealth", scale: 0.3))
  draw.content((3.4, -0.4), text(size: 9pt)[$x$], anchor: "center")
  draw.content((-3.35, 3.05), text(size: 9pt)[$f(x)$], anchor: "center")
  let f(x) = 0.25 * x * x + 0.25
  let xs = range(0, 21).map(i => -2.5 + i * 0.25)
  let pts = xs.map(x => (x, f(x)))
  draw.line(..pts, stroke: (paint: c-blue, thickness: 1.4pt))
  let xa = -1.75
  let xb = 1.55
  let lam = 0.42
  let xm = lam * xa + (1 - lam) * xb
  let ya = f(xa)
  let yb = f(xb)
  let ym = f(xm)
  let cy = lam * ya + (1 - lam) * yb
  draw.line((xa, ya), (xb, yb), stroke: (paint: c-red, thickness: 0.9pt))
  draw.circle((xa, ya), radius: 0.07, fill: c-blue, stroke: none)
  draw.circle((xb, yb), radius: 0.07, fill: c-blue, stroke: none)
  draw.circle((xm, ym), radius: 0.075, fill: c-orange, stroke: none)
  draw.circle((xm, cy), radius: 0.075, fill: c-red, stroke: none)
  draw.line((xm, ym), (xm, cy), stroke: (paint: luma(110), thickness: 0.7pt, dash: "dashed"))
  draw.line((xa, 0), (xa, ya), stroke: (paint: luma(155), thickness: 0.5pt, dash: "dashed"))
  draw.line((xb, 0), (xb, yb), stroke: (paint: luma(155), thickness: 0.5pt, dash: "dashed"))
  draw.line((xm, 0), (xm, ym), stroke: (paint: luma(155), thickness: 0.5pt, dash: "dashed"))
  draw.content((xa, -0.38), text(size: 9pt)[$x$], anchor: "center")
  draw.content((xb, -0.38), text(size: 9pt)[$y$], anchor: "center")
  draw.content((xm + 0.05, -0.42), text(size: 8pt)[$lambda x + (1-lambda) y$], anchor: "center")
  // 图例
  draw.rect((-0.6, 2.95), (3.35, 3.82), fill: white, stroke: (paint: luma(205), thickness: 0.4pt), radius: 0.03)
  draw.line((-0.4, 3.58), (0.05, 3.58), stroke: (paint: c-blue, thickness: 1.2pt))
  draw.content((0.15, 3.58), text(size: 7.6pt)[$f(x)$ 的图像], anchor: "west")
  draw.line((-0.4, 3.18), (0.05, 3.18), stroke: (paint: c-red, thickness: 1.0pt))
  draw.content((0.15, 3.18), text(size: 7.6pt)[$lambda f(x) + (1-lambda) f(y)$], anchor: "west")
})

// ---------- 图 1.9：凸函数的一阶条件 ----------
#let fig-first-order() = canvas(length: 1.0cm, {
  import draw: *
  draw.line((-3.3, 0), (3.5, 0), stroke: (paint: c-ink, thickness: 0.7pt), mark: (end: "stealth", scale: 0.3))
  draw.line((-3.0, -0.25), (-3.0, 3.2), stroke: (paint: c-ink, thickness: 0.7pt), mark: (end: "stealth", scale: 0.3))
  draw.content((3.3, -0.38), text(size: 9pt)[$x$], anchor: "center")
  draw.content((-3.33, 3.05), text(size: 9pt)[$f(x)$], anchor: "center")
  let f(x) = 0.28 * x * x + 0.35
  let xs = range(0, 21).map(i => -2.6 + i * 0.26)
  draw.line(..xs.map(x => (x, f(x))), stroke: (paint: c-blue, thickness: 1.4pt))
  let x0 = -0.6
  let y0 = f(x0)
  let sl = 0.56 * x0
  let xa = -2.2
  let xb = 2.2
  draw.line((xa, y0 + sl * (xa - x0)), (xb, y0 + sl * (xb - x0)), stroke: (paint: c-red, thickness: 0.9pt))
  draw.circle((x0, y0), radius: 0.08, fill: c-orange, stroke: none)
  draw.line((x0, 0), (x0, y0), stroke: (paint: luma(130), thickness: 0.6pt, dash: "dashed"))
  draw.content((x0, -0.38), text(size: 9pt)[$x^*$], anchor: "center")
  draw.content((x0 - 0.12, y0 + 0.42), text(size: 8pt)[$(x^*, f(x^*))$], anchor: "east")
  draw.rect((-3.2, 2.55), (0.5, 3.3), fill: white, stroke: (paint: luma(210), thickness: 0.4pt), radius: 0.03)
  draw.content((-1.35, 2.92), text(font: ("Noto Sans SC", "Times New Roman"), size: 7.8pt)[$f(x) >= nabla f(x^*)^T (x - x^*) + f(x^*)$], anchor: "center")
})

// ---------- 图 1.10：梯度下降的工作方式 ----------
#let fig-gradient-descent() = canvas(length: 1.0cm, {
  import draw: *
  draw.line((-3.2, 0), (3.6, 0), stroke: (paint: c-ink, thickness: 0.7pt), mark: (end: "stealth", scale: 0.3))
  draw.line((-2.9, -0.25), (-2.9, 3.25), stroke: (paint: c-ink, thickness: 0.7pt), mark: (end: "stealth", scale: 0.3))
  draw.content((3.4, -0.38), text(size: 9pt)[$x$], anchor: "center")
  draw.content((-3.23, 3.1), text(size: 9pt)[$f(x)$], anchor: "center")
  let f(x) = 0.24 * (x + 0.4) * (x + 0.4) + 0.3
  let xs = range(0, 23).map(i => -2.6 + i * 0.26)
  draw.line(..xs.map(x => (x, f(x))), stroke: (paint: c-blue, thickness: 1.4pt))
  let xt = 1.55
  let yt = f(xt)
  let sl = 0.48 * (xt + 0.4)
  draw.line((xt - 1.35, yt - sl * 1.35), (xt + 0.85, yt + sl * 0.85), stroke: (paint: c-red, thickness: 0.85pt))
  draw.circle((xt, yt), radius: 0.08, fill: c-orange, stroke: none)
  draw.line((xt, 0), (xt, yt), stroke: (paint: luma(140), thickness: 0.55pt, dash: "dashed"))
  draw.content((xt, -0.4), text(size: 8.6pt)[$x^((t))$], anchor: "center")
  draw.content((xt + 0.1, yt + 0.45), text(font: ("Noto Sans SC", "Times New Roman"), size: 7.8pt)[第 $t$ 次估计], anchor: "west")
  draw.content((xt - 0.7, yt + 0.15), text(font: ("Noto Sans SC", "Times New Roman"), size: 7.8pt)[斜率：$nabla f(x^((t)))$], anchor: "east")
  // 向左的更新箭头
  let xnew = xt - 0.95
  let ynew = f(xnew)
  draw.circle((xnew, ynew), radius: 0.07, fill: c-green, stroke: none)
  draw.line((xt, yt), (xnew + 0.15, ynew + 0.13), stroke: (paint: c-green, thickness: 1.1pt), mark: (end: "stealth", scale: 0.35))
  draw.line((xnew, 0), (xnew, ynew), stroke: (paint: luma(140), thickness: 0.55pt, dash: "dashed"))
  draw.content((xnew, -0.4), text(size: 8.6pt)[$x^((t+1))$], anchor: "center")
  // 最优点
  draw.circle((-0.4, f(-0.4)), radius: 0.07, fill: c-blue, stroke: none)
  draw.line((-0.4, 0), (-0.4, f(-0.4)), stroke: (paint: luma(140), thickness: 0.55pt, dash: "dashed"))
  draw.content((-0.4, -0.4), text(size: 8.6pt)[$x^*$], anchor: "center")
  draw.content((0.75, 2.7), text(font: ("Noto Sans SC", "Times New Roman"), size: 7.8pt, fill: luma(75))[$x^((t+1)) arrow.l x^((t)) - alpha^((t)) nabla f(x^((t)))$], anchor: "center")
})

// ---------- 图 1.15：最短路径问题 ----------
#let fig-shortest-path() = canvas(length: 1.0cm, {
  import draw: *
  let pos = (
    (1, (-3.3, 0.7)),
    (5, (-1.7, -0.6)),
    (2, (-1.9, 1.35)),
    (3, (-0.1, 1.15)),
    (4, (0.55, -0.35)),
    (6, (3.2, 0.45)),
  )
  let getp(k) = pos.find(r => r.at(0) == k).at(1)
  let edges = ((1, 2), (1, 5), (2, 3), (2, 5), (5, 2), (3, 4), (4, 5), (4, 6))
  for (u, v) in edges {
    draw.line(getp(u), getp(v), stroke: (paint: luma(165), thickness: 0.85pt))
  }
  draw.line(getp(1), getp(5), getp(4), getp(6), stroke: (paint: c-green, thickness: 1.7pt), mark: (end: "stealth", scale: 0.35))
  for (k, xy) in pos {
    draw.circle(xy, radius: 0.26, fill: white, stroke: (paint: c-blue, thickness: 0.9pt))
    draw.content(xy, text(size: 10pt, fill: c-ink, weight: "bold")[#k], anchor: "center")
  }
  draw.content((getp(1).at(0), getp(1).at(1) + 0.55), text(font: ("Noto Sans SC", "Times New Roman"), size: 8pt)[起点], anchor: "center")
  draw.content((getp(6).at(0), getp(6).at(1) + 0.55), text(font: ("Noto Sans SC", "Times New Roman"), size: 8pt)[终点], anchor: "center")
})

// ---------- 图 1.16：单纯形算法的几何直观 ----------
#let fig-simplex() = canvas(length: 1.0cm, {
  import draw: *
  draw.line((-0.4, 0), (10.2, 0), stroke: (paint: c-ink, thickness: 0.7pt), mark: (end: "stealth", scale: 0.3))
  draw.line((0, -0.4), (0, 17.2), stroke: (paint: c-ink, thickness: 0.7pt), mark: (end: "stealth", scale: 0.3))
  draw.content((9.8, -0.5), text(size: 9pt)[$x_1$], anchor: "center")
  draw.content((-0.55, 16.8), text(size: 9pt)[$x_2$], anchor: "center")
  // 约束直线 3x1+5x2=78 与 4x1+x2=36
  draw.line((0, 15.6), (9.5, 9.9), stroke: (paint: c-blue, thickness: 0.9pt))
  draw.line((0, 36), (9, 0), stroke: (paint: c-blue, thickness: 0.9pt))
  // 可行域多边形
  let poly = ((0, 0), (9, 0), (6, 12), (0, 15.6))
  draw.line(..poly, close: true, fill: rgb("#d8eef5"), stroke: (paint: c-ink, thickness: 0.8pt))
  // 路径 (0,0) -> (0,15.6) -> (6,12) 以及 (0,0)->(9,0)
  draw.line((0, 0), (0, 15.6), (6, 12), stroke: (paint: c-red, thickness: 1.2pt), mark: (end: "stealth", scale: 0.35))
  for (p, lab, pos) in (
    ((0, 0), [$(0, 0)$], (-0.55, -0.55)),
    ((9, 0), [$(9, 0)$], (0.2, -0.65)),
    ((6, 12), [$(6, 12)$], (0.7, 0.4)),
    ((0, 15.6), [$(0, 15.6)$], (0.65, 0.35)),
  ) {
    draw.circle(p, radius: 0.11, fill: c-red, stroke: none)
    draw.content((p.at(0) + pos.at(0), p.at(1) + pos.at(1)), text(font: ("Noto Sans SC", "Times New Roman"), size: 7.6pt)[#lab], anchor: "center")
  }
  draw.content((4.9, 9.0), text(font: ("Noto Sans SC", "Times New Roman"), size: 7.6pt, fill: luma(70))[可行域], anchor: "center")
})

// ---------- 图 1.18 / 1.19：最小二乘分类器框图 ----------
#let fig-ls-classifier(bias: false) = canvas(length: 0.95cm, {
  import draw: *
  let B = (0, 4.4) // 画布宽度坐标
  // 输入
  draw.content((-3.5, 0.0), text(size: 9pt)[$x^((i))$], anchor: "center")
  draw.line((-3.0, 0.0), (-1.35, 0.0), stroke: (paint: c-ink, thickness: 0.8pt), mark: (end: "stealth", scale: 0.35))
  // 分类器框
  draw.rect((-1.35, -0.72), (1.85, 0.72), fill: rgb("#f2f8fb"), stroke: (paint: c-blue, thickness: 1.0pt), radius: 0.05)
  draw.content((0.25, 0.0), text(font: ("Noto Sans SC", "Times New Roman"), size: 8.4pt, weight: "bold")[
    #if bias [允许偏置的最小二乘分类器] else [最小二乘分类器]
  ], anchor: "center")
  // 输出
  draw.line((1.85, 0.0), (3.35, 0.0), stroke: (paint: c-ink, thickness: 0.8pt), mark: (end: "stealth", scale: 0.35))
  if bias {
    draw.content((2.55, 0.28), text(size: 8pt)[$x^((i)T) w + c$], anchor: "center")
    draw.content((3.75, 0.0), text(font: ("Noto Sans SC", "Times New Roman"), size: 8.4pt)[线性投影], anchor: "center")
    draw.content((0.25, -1.1), text(font: ("Noto Sans SC", "Times New Roman"), size: 7.6pt, fill: luma(85))[偏置 $c$ 允许分类边界不经过原点], anchor: "center")
  } else {
    draw.content((2.5, 0.28), text(size: 8pt)[$x^((i)T) w$], anchor: "center")
    draw.content((3.75, 0.0), text(font: ("Noto Sans SC", "Times New Roman"), size: 8.4pt)[线性投影], anchor: "center")
  }
})

// ---------- 图 1.20：带 sign 的最小二乘分类器框图 ----------
#let fig-ls-classifier-sign() = canvas(length: 0.95cm, {
  import draw: *
  draw.content((-3.8, 0), text(size: 9pt)[$x$], anchor: "center")
  draw.line((-3.35, 0), (-2.05, 0), stroke: (paint: c-ink, thickness: 0.8pt), mark: (end: "stealth", scale: 0.35))
  draw.rect((-2.05, -0.65), (0.75, 0.65), fill: rgb("#f2f8fb"), stroke: (paint: c-blue, thickness: 1.0pt), radius: 0.05)
  draw.content((-0.65, 0), text(font: ("Noto Sans SC", "Times New Roman"), size: 8.4pt, weight: "bold")[最小二乘分类器], anchor: "center")
  draw.line((0.75, 0), (1.75, 0), stroke: (paint: c-ink, thickness: 0.8pt), mark: (end: "stealth", scale: 0.35))
  draw.content((1.25, 0.32), text(size: 7.6pt)[$x^T w^*$], anchor: "center")
  draw.rect((1.75, -0.55), (2.85, 0.55), fill: rgb("#fdf4e3"), stroke: (paint: c-orange, thickness: 0.9pt), radius: 0.05)
  draw.content((2.3, 0), text(font: ("Times New Roman", "Noto Sans SC"), size: 8.6pt)[sign$(dot)$], anchor: "center")
  draw.line((2.85, 0), (3.75, 0), stroke: (paint: c-ink, thickness: 0.8pt), mark: (end: "stealth", scale: 0.35))
  draw.content((4.15, 0), text(size: 9pt)[$hat(y)_"test"$], anchor: "center")
  draw.content((4.15, 0.55), text(font: ("Noto Sans SC", "Times New Roman"), size: 7.6pt)[标签], anchor: "center")
})

// ---------- 图 1.21：测试误差的混淆矩阵 ----------
#let fig-confusion() = canvas(length: 0.9cm, {
  import draw: *
  let w = 1.8
  let h = 0.9
  // 表头
  draw.content((-2.55, 0.35), text(font: ("Noto Sans SC", "Times New Roman"), size: 7.6pt)[实际类别], anchor: "center")
  draw.content((-0.75, 0.95), text(font: ("Noto Sans SC", "Times New Roman"), size: 7.6pt)[预测为正常], anchor: "center")
  draw.content((1.15, 0.95), text(font: ("Noto Sans SC", "Times New Roman"), size: 7.6pt)[预测为垃圾], anchor: "center")
  // 行标签
  draw.content((-2.75, 0.35), text(font: ("Noto Sans SC", "Times New Roman"), size: 7.6pt)[正常], anchor: "center")
  draw.content((-2.75, -0.62), text(font: ("Noto Sans SC", "Times New Roman"), size: 7.6pt)[垃圾], anchor: "center")
  // 单元格
  let cell(x, y, num, lab, fill) = {
    draw.rect((x - w / 2, y - h / 2), (x + w / 2, y + h / 2), fill: fill, stroke: (paint: luma(150), thickness: 0.6pt))
    draw.content((x, y + 0.12), text(size: 11pt, weight: "bold")[#num], anchor: "center")
    draw.content((x, y - 0.22), text(font: ("Noto Sans SC", "Times New Roman"), size: 6.4pt)[#lab], anchor: "center")
  }
  cell(-0.75, 0.35, [1120], [真阳性], rgb("#dff0df"))
  cell(1.15, 0.35, [19], [假阴性（漏检）], rgb("#fbe3e3"))
  cell(-0.75, -0.62, [32], [假阳性（虚警）], rgb("#fbe3e3"))
  cell(1.15, -0.62, [95], [真阴性], rgb("#dff0df"))
})

// ---------- 图 1.22：训练误差与测试误差随 λ 的变化 ----------
#let fig-reg-curves() = canvas(length: 1.0cm, {
  import draw: *
  draw.line((-0.3, 0), (5.2, 0), stroke: (paint: c-ink, thickness: 0.7pt), mark: (end: "stealth", scale: 0.3))
  draw.line((0, -0.3), (0, 3.2), stroke: (paint: c-ink, thickness: 0.7pt), mark: (end: "stealth", scale: 0.3))
  draw.content((4.95, -0.45), text(size: 9pt)[$lambda$], anchor: "center")
  draw.content((-0.38, 3.05), text(font: ("Noto Sans SC", "Times New Roman"), size: 8pt)[误差], anchor: "center")
  // 训练误差：单调上升
  let tr = ((0.15, 0.45), (1.2, 0.55), (2.4, 0.85), (3.5, 1.35), (4.6, 1.95))
  draw.line(..tr, stroke: (paint: c-blue, thickness: 1.2pt))
  draw.content((4.55, 2.2), text(font: ("Noto Sans SC", "Times New Roman"), size: 7.6pt, fill: c-blue)[训练误差], anchor: "east")
  // 测试误差：先降后升
  let te = ((0.15, 1.25), (0.9, 0.95), (1.7, 0.72), (2.5, 0.7), (3.3, 0.95), (4.0, 1.45), (4.6, 2.05))
  draw.line(..te, stroke: (paint: c-red, thickness: 1.2pt))
  draw.content((3.95, 1.75), text(font: ("Noto Sans SC", "Times New Roman"), size: 7.6pt, fill: c-red)[测试误差], anchor: "west")
  // 最佳 λ 虚线
  draw.line((2.5, 0), (2.5, 0.7), stroke: (paint: luma(130), thickness: 0.6pt, dash: "dashed"))
  draw.content((2.5, -0.42), text(size: 8pt)[$lambda^*$], anchor: "center")
})

// ---------- 图 1.31：二阶锥 ----------
#let fig-soc() = canvas(length: 1.0cm, {
  import draw: *
  // 坐标轴：t 为纵轴，x 为横轴
  draw.line((-3.2, 0), (3.4, 0), stroke: (paint: c-ink, thickness: 0.7pt), mark: (end: "stealth", scale: 0.3))
  draw.line((0, -0.35), (0, 3.4), stroke: (paint: c-ink, thickness: 0.7pt), mark: (end: "stealth", scale: 0.3))
  draw.content((3.2, -0.38), text(size: 9pt)[$x$], anchor: "center")
  draw.content((0.35, 3.15), text(size: 9pt)[$t$], anchor: "center")
  // 锥体边界 t = |x|
  draw.line((0, 0), (2.5, 2.5), stroke: (paint: c-blue, thickness: 1.2pt))
  draw.line((0, 0), (-2.5, 2.5), stroke: (paint: c-blue, thickness: 1.2pt))
  // 填充锥体
  draw.line((0, 0), (2.5, 2.5), (2.5, 3.0), (-2.5, 3.0), (-2.5, 2.5), close: true, fill: rgb("#d8eef5"), stroke: none)
  draw.line((0, 0), (2.5, 2.5), stroke: (paint: c-blue, thickness: 1.2pt))
  draw.line((0, 0), (-2.5, 2.5), stroke: (paint: c-blue, thickness: 1.2pt))
  // 水平截面
  draw.line((-1.5, 1.5), (1.5, 1.5), stroke: (paint: c-red, thickness: 0.7pt, dash: "dashed"))
  draw.content((0, 1.72), text(size: 7.6pt)[$norm(x) <= t$], anchor: "center")
  draw.content((0, -0.42), text(font: ("Noto Sans SC", "Times New Roman"), size: 8pt)[二阶锥（冰淇淋锥 / Lorentz 锥）], anchor: "center")
  draw.content((2.15, 2.05), text(size: 8pt)[$t = norm(x)$], anchor: "west")
})

// ---------- 图 1.33 / 1.35 / 2.12：MAXCUT 问题 ----------
#let fig-maxcut() = canvas(length: 1.0cm, {
  import draw: *
  let pos = (
    (1, (-2.6, 1.6)),
    (5, (2.4, 1.5)),
    (2, (-1.9, 0.1)),
    (3, (0.0, 0.95)),
    (4, (1.1, -0.2)),
    (6, (2.7, -0.9)),
  )
  let getp(k) = pos.find(r => r.at(0) == k).at(1)
  let edges = ((1, 2), (1, 4), (1, 5), (2, 3), (2, 4), (3, 6), (4, 5))
  let cut = ((1, 4), (1, 2), (3, 6), (3, 2), (5, 4))
  let inset(p) = 0.0
  for (u, v) in edges {
    let iscut = cut.any(e => (e.at(0) == u and e.at(1) == v) or (e.at(0) == v and e.at(1) == u))
    draw.line(getp(u), getp(v), stroke: (paint: if iscut { c-red } else { luma(155) }, thickness: if iscut { 1.5pt } else { 0.8pt }))
  }
  for (k, xy) in pos {
    let inset = k in (1, 3, 5)
    draw.circle(xy, radius: 0.25, fill: if inset { c-blue } else { white }, stroke: (paint: c-blue, thickness: 0.9pt))
    draw.content(xy, text(size: 9.5pt, fill: if inset { white } else { c-ink }, weight: "bold")[#k], anchor: "center")
  }
  draw.content((-2.6, 2.55), text(font: ("Noto Sans SC", "Times New Roman"), size: 8pt, fill: c-blue)[集合 $S = \{1, 3, 5\}$（实心节点）], anchor: "center")
  draw.content((0.6, -1.55), text(font: ("Noto Sans SC", "Times New Roman"), size: 8pt, fill: c-red)[割边：$(5,4), (1,4), (3,6), (1,2), (3,2)$], anchor: "center")
})
