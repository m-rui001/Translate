// CeTZ 重绘的关键示意图（中文标注、中文注释；各图均与原书图像对照）
#import "@preview/cetz:0.5.3": canvas, draw

// ---------- 图 2.1：实射影平面 P^2_R 的示意图 ----------
// 原图为一个圆盘，边界上的对径点两两认同，圆盘内部代表仿射平面。
#let fig2-1-p2() = canvas(length: 1cm, {
  import draw: *
  let ink = rgb("#1f2a44")
  let accent = rgb("#2d6a8f")
  let soft = rgb("#eef4f9")
  // 圆盘
  circle((0, 0), radius: 2.1, fill: soft, stroke: 1pt + accent)
  // 边界上的对径点及箭头
  for (a, b, lab) in (
    (0, 180, "A"),
    (60, 240, "B"),
    (120, 300, "C"),
  ) {
    let p1 = (2.1 * calc.cos(a * calc.pi / 180), 2.1 * calc.sin(a * calc.pi / 180))
    let p2 = (2.1 * calc.cos(b * calc.pi / 180), 2.1 * calc.sin(b * calc.pi / 180))
    circle(p1, radius: 0.07, fill: accent, stroke: none)
    circle(p2, radius: 0.07, fill: accent, stroke: none)
    content(p1, text(size: 8pt, fill: ink, lab))
    content(p2, text(size: 8pt, fill: ink, lab))
    line(p1, p2, stroke: (paint: accent, thickness: 0.6pt, dash: "dashed"))
  }
  // 边界方向箭头
  let pts = range(0, 25).map(i => {
    let t = i / 24 * 1.4 + 0.35
    (2.1 * calc.cos(t), 2.1 * calc.sin(t))
  })
  line(..pts, stroke: (paint: rgb("#b5651d"), thickness: 1.1pt), mark: (end: "stealth", fill: rgb("#b5651d")))
  content((0, 0.25), text(size: 9pt, weight: "bold", fill: accent)[圆盘内部：仿射平面])
  content((0, -0.35), text(size: 8pt, fill: ink)[边界对径点两两粘合])
  content((0, -2.75), text(size: 8pt, fill: luma(80))[对径点：同一点的两个方向])
})

// ---------- 图 5.1：光滑二次曲面上的两条直线 ----------
// 原图：二次曲面（灰色）上过每一点（红点）有两条直线（绿线）完全落在曲面上。
#let fig5-1-quadric() = canvas(length: 1cm, {
  import draw: *
  let ink = rgb("#1f2a44")
  let green = rgb("#2e8b57")
  let red = rgb("#c0392b")
  let grey = rgb("#9aa4ad")
  // 二次曲面轮廓（单叶双曲面的示意扁椭圆）
  circle((0, 0), radius: 1.95, fill: rgb("#dcecf7"), stroke: 1pt + rgb("#5a86a8"))
  // 两族直母线（细灰线）
  for k in (-2, -1, 0, 1, 2) {
    let y = k * 0.55
    let x = calc.sqrt(1.95 * 1.95 - y * y)
    line((-x, y), (x, y), stroke: (paint: luma(190), thickness: 0.45pt))
  }
  for k in (-2, -1, 0, 1, 2) {
    let x = k * 0.55
    let y = calc.sqrt(1.95 * 1.95 - x * x)
    line((x, -y), (x, y), stroke: (paint: luma(190), thickness: 0.45pt))
  }
  // 过红点的两条绿色直线
  circle((0.3, 0.25), radius: 0.12, fill: red, stroke: none)

  line((-1.55, 1.0), (1.9, -0.25), stroke: (paint: green, thickness: 1.5pt))
  line((-1.05, -1.45), (1.35, 1.65), stroke: (paint: green, thickness: 1.5pt))
  content((0.3, 0.25), text(size: 8pt, fill: white, weight: "bold")[p])
  content((0, -2.55), text(size: 8pt, fill: ink)[过曲面上每一点有两条直母线])
  content((0, -2.95), text(size: 8pt, fill: luma(90))[绿线：曲面上的直线；灰线：两族母线])
})

// ---------- 图 7.1：热带曲线的组合结构 ----------
// 原图：由热带多项式定义的 tropical 超曲面（平面上的三价图），带有权重与扇区标注。
#let fig7-1-tropical() = canvas(length: 1cm, {
  import draw: *
  let ink = rgb("#1f2a44")
  let linec = rgb("#1f4e79")
  let warm = rgb("#f3ead8")
  // 背景扇区
  rect((-3.2, -2.3), (3.2, 2.3), fill: rgb("#fbfbf8"), stroke: luma(210))
  // 热带二次曲线：一个顶点与若干价带的示意
  let O = (0, 0)
  let A = (-2.5, 0.2)
  let B = (-1.2, 1.7)
  let C = (1.35, 1.55)
  let D = (2.45, -0.15)
  let E = (1.15, -1.75)
  let F = (-1.2, -1.65)
  // 三条射线（权重 1）
  line(O, A, stroke: (paint: linec, thickness: 2.0pt), mark: (end: "stealth", fill: linec))
  line(O, B, stroke: (paint: linec, thickness: 2.0pt))
  line(O, C, stroke: (paint: linec, thickness: 2.0pt))
  line(O, D, stroke: (paint: linec, thickness: 2.0pt))
  line(O, E, stroke: (paint: linec, thickness: 2.0pt))
  line(O, F, stroke: (paint: linec, thickness: 2.0pt))
  circle(O, radius: 0.08, fill: ink, stroke: none)
  content((0, 0.28), text(size: 9pt, fill: ink)[顶点])
  // 权重标注
  content((-1.35, -0.18), text(size: 7.5pt, fill: linec)[权重 1])
  content((1.55, 0.45), text(size: 7.5pt, fill: linec)[权重 1])
  content((0.5, -1.05), text(size: 7.5pt, fill: linec)[权重 2])
  content((-0.95, 1.05), text(size: 7.5pt, fill: linec)[权重 1])
  // 中文注释
  content((-1.95, 1.95), text(size: 8.5pt, weight: "bold", fill: rgb("#7a3e3e"))[热带曲线：平衡的三价图])
  content((1.55, -1.95), text(size: 7.8pt, fill: luma(85))[每个顶点处带权和为零])
})

// ---------- 图 8.1：尖点三次曲线 y^2 = x^3 ----------
// 原图：实平面上的尖点三次曲线，在原点出现尖点。
#let fig8-1-cuspidal() = canvas(length: 1cm, {
  import draw: *
  let ink = rgb("#1f2a44")
  let curve = rgb("#b5651d")
  // 坐标轴
  line((-2.25, 0), (2.35, 0), stroke: (paint: luma(160), thickness: 0.6pt), mark: (end: "stealth", fill: luma(140)))
  line((0, -2.2), (0, 2.3), stroke: (paint: luma(160), thickness: 0.6pt), mark: (end: "stealth", fill: luma(140)))
  content((2.45, -0.18), text(size: 8pt, fill: luma(80))[x])
  content((0.2, 2.35), text(size: 8pt, fill: luma(80))[y])
  // 参数曲线 x = t^2, y = t^3（缩放）
  let pts1 = range(0, 41).map(i => {
    let t = -1.3 + i * 2.6 / 40
    (1.35 * t * t, 1.18 * t * t * t)
  })
  line(..pts1, stroke: (paint: curve, thickness: 1.8pt))
  // 尖点
  circle((0, 0), radius: 0.075, fill: curve, stroke: none)
  content((0.38, -0.38), text(size: 8.5pt, fill: ink)[尖点 $(0,0)$])
  content((1.1, 1.35), text(size: 8.5pt, fill: curve)[$y^2 = x^3$])
  content((-1.55, 1.55), text(size: 8pt, fill: luma(90))[参数式 $(t^2, t^3)$])
})

// ---------- 图 13.1：法诺平面 ----------
// 原图：7 个点与 7 条线（线表示线性相关关系）组成的法诺平面。
#let fig13-1-fano() = canvas(length: 1cm, {
  import draw: *
  let ink = rgb("#1f2a44")
  let linec = rgb("#2d6a8f")
  let ptc = rgb("#c0392b")
  // 三角形三个顶点 A,B,C 与三边中点 D,E,F，中心 G
  let A = (0, 2.0)
  let B = (-2.1, -1.35)
  let C = (2.1, -1.35)
  let D = ((-2.1 + 0) / 2, (-1.35 + 2.0) / 2)
  let E = ((2.1 + 0) / 2, (-1.35 + 2.0) / 2)
  let F = (0, -1.35)
  let G = (0, (2.0 + -1.35 + -1.35) / 3)
  // 7 条线：三边、三条中线、以及过 D,E,F 的圆
  line(A, B, stroke: (paint: linec, thickness: 1pt))
  line(B, C, stroke: (paint: linec, thickness: 1pt))
  line(C, A, stroke: (paint: linec, thickness: 1pt))
  line(A, F, stroke: (paint: linec, thickness: 0.8pt))
  line(B, E, stroke: (paint: linec, thickness: 0.8pt))
  line(C, D, stroke: (paint: linec, thickness: 0.8pt))
  // 过 D,E,F 的圆
  let cen = (0, -0.35)
  let rad = 1.15
  let arcpts = range(0, 61).map(i => {
    let t = i / 60 * 6.28318
    (cen.at(0) + rad * calc.cos(t), cen.at(1) + rad * calc.sin(t))
  })
  line(..arcpts, stroke: (paint: linec, thickness: 1pt))
  // 点与标签
  let pts = ((A, "1"), (B, "2"), (C, "3"), (D, "4"), (E, "5"), (F, "6"), (G, "7"))
  for (p, lab) in pts {
    circle(p, radius: 0.16, fill: white, stroke: 1pt + ptc)
    content(p, text(size: 7.5pt, weight: "bold", fill: ptc, lab))
  }
  content((0, 2.55), text(size: 8.5pt, weight: "bold", fill: ink)[法诺平面：7 点 7 线])
  content((0, -2.15), text(size: 7.8pt, fill: luma(85))[每条线上的三点线性相关])
})

// ---------- 图 2.3：实椭圆曲线 y^2 = x^3 - x ----------
#let fig2-3-elliptic() = canvas(length: 1cm, {
  import draw: *
  let ink = rgb("#1f2a44")
  let curve = rgb("#b5651d")
  let blue = rgb("#2d6a8f")
  line((-2.4, 0), (2.5, 0), stroke: (paint: luma(160), thickness: 0.6pt), mark: (end: "stealth", fill: luma(140)))
  line((0, -2.4), (0, 2.4), stroke: (paint: luma(160), thickness: 0.6pt), mark: (end: "stealth", fill: luma(140)))
  content((2.58, -0.15), text(size: 8pt, fill: luma(80))[x])
  content((0.18, 2.45), text(size: 8pt, fill: luma(80))[y])
  let up = range(0, 31).map(i => {
    let t = i / 30
    let x = -1 + t
    (1.5 * x, 1.35 * calc.sqrt(calc.max(0, x * x * x - x)))
  })
  let dn = range(0, 31).map(i => {
    let t = i / 30
    let x = -1 + t
    (1.5 * x, -1.35 * calc.sqrt(calc.max(0, x * x * x - x)))
  })
  line(..up, stroke: (paint: curve, thickness: 1.8pt))
  line(..dn, stroke: (paint: curve, thickness: 1.8pt))
  let br1 = range(0, 31).map(i => {
    let x = 1 + (i / 30) * 0.72
    (1.5 * x, 1.35 * calc.sqrt(x * x * x - x))
  })
  let br2 = range(0, 31).map(i => {
    let x = 1 + (i / 30) * 0.72
    (1.5 * x, -1.35 * calc.sqrt(x * x * x - x))
  })
  line(..br1, stroke: (paint: blue, thickness: 1.8pt))
  line(..br2, stroke: (paint: blue, thickness: 1.8pt))
  circle((-1.5, 0), radius: 0.07, fill: ink, stroke: none)
  circle((0, 0), radius: 0.07, fill: ink, stroke: none)
  circle((1.5, 0), radius: 0.07, fill: ink, stroke: none)
  content((-0.75, -0.32), text(size: 7.5pt, fill: curve)[卵形线])
  content((1.95, 1.25), text(size: 7.5pt, fill: blue)[无界分支])
  content((-1.5, 0.28), text(size: 7pt, fill: ink)[$-1$])
  content((1.5, 0.28), text(size: 7pt, fill: ink)[$1$])
})
