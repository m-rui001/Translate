// 用 CeTZ 重绘书中的关键示意图（中文标注，版式对照原图）
// 说明：图 2.3、2.4 为原书黑白矢量示意图，图 4.7 为太阳内部结构彩色示意图。
// 重绘保留原图的曲线形状、坐标含义与标注关系，文字改为中文；详细说明见图注。

#import "@preview/cetz:0.5.0": canvas, draw

// ---------- 图 2.3：热核反应率积分中的能量相关因子 ----------
// 虚线左峰：麦克斯韦-玻尔兹曼分布 exp(-E/kT)；虚线右升曲线：伽莫夫因子 exp(-chi/sqrt(E))；
// 实线：核截面因子 S(E)；中间钟形：伽莫夫峰（中心 E0、宽度 Delta）；右侧尖峰：共振峰（宽度 Gamma）。
#let fig23-gamow() = canvas(length: 0.82cm, {
  import draw: *
  let ink = rgb("#222222")
  let gray = rgb("#666666")
  let red = rgb("#b22222")
  let dash = (paint: gray, thickness: 0.65pt, dash: "dashed")
  let axis = 0.9pt + ink
  let t = body => text(size: 6.8pt, body)

  line((0, 0), (11.4, 0), stroke: axis, mark: (end: (symbol: ">", fill: ink)))
  line((0, 0), (0, 5.0), stroke: axis, mark: (end: (symbol: ">", fill: ink)))
  content((11.55, -0.30), $E$)

  // 麦克斯韦-玻尔兹曼分布
  catmull((0.12, 3.35), (0.22, 2.35), (0.38, 1.35), (0.62, 0.72), (0.95, 0.38),
    (1.4, 0.20), (2.0, 0.11), (2.9, 0.06), (4.0, 0.035), (5.0, 0.025),
    stroke: dash, tension: 0.45)
  content((0.20, 4.72), t[麦克斯韦-玻尔兹曼分布], anchor: "west")
  content((0.95, 4.12), $exp(-E \/ k T)$)
  line((1.20, 3.82), (0.62, 1.05), stroke: 0.45pt + gray)

  // 伽莫夫因子
  catmull((1.05, 0.02), (1.7, 0.085), (2.4, 0.22), (3.1, 0.47), (3.8, 0.80),
    (4.6, 1.15), (5.4, 1.45), (6.3, 1.72), (7.2, 1.92), (8.2, 2.08),
    (9.2, 2.18), (10.2, 2.24),
    stroke: dash, tension: 0.45)
  content((5.45, 4.78), t[伽莫夫因子])
  content((5.55, 4.16), $exp(-chi \/ sqrt(E))$)
  line((6.15, 3.82), (6.75, 2.0), stroke: 0.45pt + gray)

  // S(E) 曲线
  catmull((0.9, 0.22), (1.8, 0.36), (2.8, 0.52), (3.8, 0.70), (4.8, 0.90),
    (5.8, 1.13), (6.8, 1.42), (7.6, 1.72),
    stroke: 0.85pt + ink, tension: 0.5)
  content((7.25, 0.92), $S (E)$)
  line((7.18, 1.02), (6.60, 1.32), stroke: 0.45pt + ink, mark: (end: (symbol: ">", fill: ink)))

  // 伽莫夫峰
  catmull((2.02, 0.30), (2.26, 0.52), (2.45, 0.95), (2.64, 1.38), (2.82, 1.58),
    (2.96, 1.55), (3.12, 1.30), (3.30, 0.86), (3.52, 0.48), (3.78, 0.28),
    stroke: 0.85pt + ink, tension: 0.5)
  content((2.42, 2.82), t[伽莫夫峰])
  line((2.75, 2.55), (2.84, 1.72), stroke: 0.45pt + ink, mark: (end: (symbol: ">", fill: ink)))
  line((2.86, 0), (2.86, 1.62), stroke: (paint: gray, thickness: 0.45pt, dash: "dashed"))
  content((2.86, -0.52), t[$E_0 = 15...30 upright("keV")$])
  // 峰宽 Delta
  line((2.42, 0.80), (3.54, 0.80), stroke: 0.7pt + ink,
    mark: (start: (symbol: ">", fill: ink), end: (symbol: ">", fill: ink)))
  content((4.45, 0.46), t[$Delta = 4...10 upright("keV")$])

  // 共振峰
  catmull((8.55, 0.42), (8.72, 0.78), (8.84, 1.65), (8.93, 3.05), (9.02, 4.12),
    (9.11, 3.05), (9.21, 1.65), (9.35, 0.78), (9.55, 0.42),
    stroke: 0.85pt + red, tension: 0.45)
  line((9.02, 0), (9.02, 4.18), stroke: (paint: gray, thickness: 0.45pt, dash: "dashed"))
  content((9.02, -0.52), t[$E_r$])
  line((8.70, 1.55), (9.34, 1.55), stroke: 0.7pt + red,
    mark: (start: (symbol: ">", fill: red), end: (symbol: ">", fill: red)))
  content((9.02, 1.86), t[$Gamma$])

  content((-0.15, -0.52), t[$k T = 1...3 upright("keV")$])
})

// ---------- 图 2.4：带电粒子与中子截面随质心能量的变化 ----------
// 双对数坐标。实线：中子（上）与带电粒子（下）截面；虚线：两条不同温度的 MB 因子 exp(-E/kT)。
// 底部标出非共振、单个共振、未饱和连续区、饱和连续区。
#let fig24-cross() = canvas(length: 0.85cm, {
  import draw: *
  let ink = rgb("#222222")
  let gray = rgb("#555555")
  let red = rgb("#b22222")
  let dash = (paint: gray, thickness: 0.7pt, dash: "dashed")
  let t = body => text(size: 6.6pt, body)
  let tb = body => text(size: 5.9pt, body)

  line((0, 0), (8.4, 0), stroke: 0.9pt + ink, mark: (end: (symbol: ">", fill: ink)))
  line((0, 0), (0, 6.2), stroke: 0.9pt + ink, mark: (end: (symbol: ">", fill: ink)))
  line((8.2, 0), (8.2, 5.75), stroke: 0.45pt + gray)
  content((4.25, -2.05), [$"质心系能量" E$ [MeV]])
  let exps = (-7, -6, -5, -4, -3, -2, -1, 0, 1, 2)
  for e in exps {
    let y = (e + 7) * 0.60
    line((0, y), (0.16, y), stroke: 0.5pt + ink)
    content((-0.60, y), t[$10^(#e)$])
    line((8.04, y), (8.2, y), stroke: 0.5pt + ink)
  }
  content((-0.55, 6.45), t[截面 [任意单位]])
  content((9.35, 6.05), t[$exp(-E \/ k T)$ [MeV]])

  // MB 因子：T = 5.0 x 10^9 K（上虚线）
  catmull((0.18, 2.55), (0.55, 3.65), (1.05, 4.55), (1.65, 4.95), (2.35, 4.85),
    (3.25, 4.55), (4.35, 4.12), (5.55, 3.68), (6.75, 3.28), (7.9, 2.95),
    stroke: dash, tension: 0.45)
  content((2.75, 5.85), t[$T = 5.0 times 10^9 "K"$])

  // MB 因子：T = 0.5 x 10^9 K（下虚线）
  catmull((0.22, 1.42), (0.42, 2.50), (0.66, 3.30), (0.92, 3.58), (1.18, 3.22),
    (1.46, 2.38), (1.82, 1.28), (2.28, 0.38), (2.85, -0.25),
    stroke: dash, tension: 0.45)
  content((2.30, 0.62), t[$T = 0.5 times 10^9 "K"$])

  // 中子截面（多共振曲线）
  let npts = (
    (0.35, 3.75), (0.55, 3.95), (0.78, 3.45), (1.05, 2.95), (1.28, 3.00), (1.42, 3.72),
    (1.55, 3.10), (1.78, 2.70), (2.05, 2.52), (2.28, 2.76), (2.46, 3.25), (2.60, 2.88),
    (2.92, 2.62), (3.15, 2.74), (3.38, 2.34), (3.62, 2.62), (3.85, 2.28), (4.08, 2.10),
    (4.32, 2.36), (4.55, 2.06), (4.86, 2.22), (5.08, 2.00), (5.28, 2.12), (5.46, 3.45),
    (5.64, 2.88), (5.82, 2.20), (6.08, 2.00), (6.32, 2.26), (6.62, 3.32), (6.86, 2.20),
    (7.12, 2.00), (7.35, 2.24), (7.62, 3.20), (7.88, 2.10),
  )
  catmull(..npts, stroke: 0.85pt + ink, tension: 0.35)
  content((1.02, 4.55), t[中子])
  line((1.32, 4.38), (1.42, 3.85), stroke: 0.45pt + ink, mark: (end: (symbol: ">", fill: ink)))

  // 带电粒子截面
  let cpts = (
    (0.82, 0.00), (0.95, 0.55), (1.08, 1.05), (1.22, 1.55), (1.36, 2.10), (1.50, 2.50),
    (1.62, 2.15), (1.78, 1.82), (1.96, 2.05), (2.16, 2.30), (2.36, 2.00), (2.58, 1.74),
    (2.80, 1.42), (3.02, 1.25), (3.25, 1.12), (3.50, 1.27), (3.78, 1.52), (4.02, 1.35),
    (4.28, 1.15), (4.55, 1.22), (4.82, 1.44), (5.08, 1.60), (5.32, 1.38), (5.58, 0.92),
    (5.85, 0.62), (6.15, 0.52), (6.5, 0.50), (7.0, 0.46), (7.5, 0.40),
  )
  catmull(..cpts, stroke: 0.85pt + red, tension: 0.35)
  content((3.55, 1.92), t[带电粒子])
  line((3.85, 1.80), (3.25, 1.32), stroke: 0.45pt + red, mark: (end: (symbol: ">", fill: red)))

  // 底部区间划分
  let yb = -0.78
  line((0.25, yb), (8.4, yb), stroke: 0.5pt + ink)
  for x in (0.55, 1.62, 2.55, 4.55, 5.55, 7.65) {
    line((x, yb - 0.10), (x, yb + 0.10), stroke: 0.5pt + ink)
  }
  content((0.95, yb - 0.42), tb[非共振])
  content((2.08, yb - 0.42), tb[单个共振])
  content((3.58, yb - 0.42), tb[未饱和连续区])
  content((6.62, yb - 0.42), tb[饱和连续区])
  content((1.62, yb + 0.30), t[$E_N$])
  content((4.55, yb + 0.30), t[$E_c$])
  content((5.45, yb + 1.18), t[$I_1 < Gamma$])
  content((7.10, yb + 1.18), t[$I_1 = Gamma$])
  line((5.25, yb + 0.90), (6.60, yb + 0.90), stroke: 0.5pt + ink,
    mark: (start: (symbol: ">", fill: ink), end: (symbol: ">", fill: ink)))
  line((6.85, yb + 0.90), (7.95, yb + 0.90), stroke: 0.5pt + ink,
    mark: (start: (symbol: ">", fill: ink), end: (symbol: ">", fill: ink)))
})

// ---------- 图 4.7：太阳内部结构示意（剖面，中文标注） ----------
// 原图为 NASA 风格的太阳剖面彩色示意图；此处用同心分层与剖面切口示意
// 核心、辐射区、对流区、光球层、色球层、日冕与冕流。详细说明见中文图注。
#let fig47-sun() = canvas(length: 0.72cm, {
  import draw: *
  let core = rgb("#fff2a6")
  let core2 = rgb("#ffd24a")
  let rad = rgb("#ff9e2c")
  let conv = rgb("#e85d1f")
  let photo = rgb("#c93a12")
  let ink = rgb("#222222")
  let t = body => text(size: 7.4pt, body)

  // 日冕光晕
  circle((0, 0), radius: 4.45, fill: rgb("#fbe3d2"), stroke: none)
  circle((0, 0), radius: 4.00, fill: rgb("#f9cba9"), stroke: none)
  // 太阳分层
  circle((0, 0), radius: 3.55, fill: photo, stroke: 0.7pt + rgb("#8a2a0a"))
  circle((0, 0), radius: 3.30, fill: conv, stroke: 0.5pt + rgb("#a2400f"))
  circle((0, 0), radius: 2.55, fill: rad, stroke: 0.5pt + rgb("#b3580c"))
  circle((0, 0), radius: 1.55, fill: core2, stroke: 0.5pt + rgb("#b07a10"))
  circle((0, 0), radius: 0.72, fill: core, stroke: 0.6pt + rgb("#9a7a14"))

  // 剖面切口
  let ang1 = 205deg
  let ang2 = 330deg
  line((0, 0), (3.28 * calc.cos(ang1), 3.28 * calc.sin(ang1)), stroke: 1.1pt + white)
  line((0, 0), (3.28 * calc.cos(ang2), 3.28 * calc.sin(ang2)), stroke: 1.1pt + white)

  // 对流区环流箭头
  for a in (15deg, 55deg, 95deg, 135deg) {
    let r = 2.95
    let p1 = (r * calc.cos(a), r * calc.sin(a))
    let p2 = (r * calc.cos(a + 28deg), r * calc.sin(a + 28deg))
    line(p1, p2, stroke: (paint: rgb("#7a2206"), thickness: 0.6pt, dash: "dashed"),
      mark: (end: (symbol: ">", fill: rgb("#7a2206"))))
  }
  // 冕流
  for a in (-65deg, -20deg, 30deg, 105deg, 155deg, 205deg, 250deg) {
    line((3.6 * calc.cos(a), 3.6 * calc.sin(a)), (4.35 * calc.cos(a), 4.35 * calc.sin(a)),
      stroke: 0.9pt + rgb("#e58c5e"))
  }

  let lab = 0.55pt + ink
  // 核心
  content((4.75, -0.75), t[核心], anchor: "west")
  line((4.65, -0.75), (0.58, -0.32), stroke: lab, mark: (end: (symbol: ">", fill: ink)))
  // 辐射区
  content((4.75, -2.15), t[辐射区], anchor: "west")
  line((4.65, -2.05), (1.40, -1.35), stroke: lab, mark: (end: (symbol: ">", fill: ink)))
  // 对流区
  content((-6.75, 2.75), t[对流区], anchor: "west")
  line((-5.15, 2.62), (-2.35, 1.85), stroke: lab, mark: (end: (symbol: ">", fill: ink)))
  // 光球层
  content((-6.75, -3.05), t[光球层], anchor: "west")
  line((-5.05, -2.95), (-2.55, -2.25), stroke: lab, mark: (end: (symbol: ">", fill: ink)))
  // 色球层
  content((4.75, 1.25), t[色球层], anchor: "west")
  line((4.65, 1.25), (3.05, 1.00), stroke: lab, mark: (end: (symbol: ">", fill: ink)))
  // 日冕
  content((4.75, 3.05), t[日冕], anchor: "west")
  line((4.65, 3.05), (2.20, 2.60), stroke: lab, mark: (end: (symbol: ">", fill: ink)))
  // 冕流
  content((-6.75, 0.05), t[冕流], anchor: "west")
  line((-5.55, 0.08), (-4.30, 0.48), stroke: lab, mark: (end: (symbol: ">", fill: ink)))
})
