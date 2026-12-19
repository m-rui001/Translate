// ============================================================
// CeTZ 重绘的关键示意图（中文标注；对照原书对应图核验布局）
// ============================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let ink = rgb("#1a1a1a")
#let soft = rgb("#555555")

// ---------- 图 4.3：含激波的控制体示意 ----------
// 原图：矩形控制体，中央粗竖线为间断面 x_sh(t)，两侧分别标 b（左）与 a（右）。
#let fig-cetz-4-3() = canvas(length: 1.15cm, {
  import draw: *
  // 控制体外框
  rect((0, 0), (10.4, 5.6), stroke: 0.8pt + ink)
  // 激波面（粗竖线）
  line((5.0, 0), (5.0, 5.6), stroke: 2.2pt + ink)
  // 激波速度箭头
  line((5.25, 2.8), (6.55, 2.8), stroke: 0.9pt + ink, mark: (end: (symbol: ">", fill: ink)))
  content((6.75, 2.8), $U_(s h)$)
  // 左侧（b 区）状态量
  content((2.5, 4.25), $P_b$)
  content((2.5, 2.8), $s_b$)
  content((2.5, 1.35), $u_b$)
  // 右侧（a 区）状态量
  content((7.7, 4.25), $P_a$)
  content((7.7, 2.8), $s_a$)
  content((7.7, 1.35), $u_a$)
  // 位置标注
  content((0, -0.55), $x_1$)
  content((5.0, -0.55), $x_(s h)(t)$)
  content((10.4, -0.55), $x_2$)
})

// ---------- 图 4.8：N 波（空间波形与时间波形） ----------
// 原图：左为 x=0 处三角形初始脉冲，右为传播到 x 后的 N 波（幅值减小、宽度增大）。
#let fig-cetz-4-8() = canvas(length: 1.0cm, {
  import draw: *
  let axis = 0.85pt + ink
  // 左图：x = 0 处的初始三角形脉冲（横轴 t，纵轴 p）
  line((-2.4, 0), (2.4, 0), stroke: axis, mark: (end: (symbol: ">", fill: ink)))
  line((0, -1.5), (0, 1.75), stroke: axis, mark: (end: (symbol: ">", fill: ink)))
  content((2.45, 0.35), $t$)
  content((0.38, 1.72), $p$)
  // 三角脉冲：(-T0, p0) -> (T0, -p0)，两端竖直到横轴
  line((-2.0, 1.1), (2.0, -1.1), stroke: 1.1pt + ink)
  line((-2.0, 0), (-2.0, 1.1), stroke: 0.8pt + ink)
  line((2.0, -1.1), (2.0, 0), stroke: 0.8pt + ink)
  line((0, 1.1), (0.62, 1.1), stroke: (paint: soft, thickness: 0.5pt, dash: "dashed"))
  content((0.82, 1.1), $p_0$)
  content((-2.0, -0.42), $-T_0$)
  content((2.0, -0.42), $T_0$)
  content((0.05, -1.95), $x = 0$)

  // 右图：传播距离 x 后的 N 波（横轴 tau，纵轴 p）
  line((3.8, 0), (8.8, 0), stroke: axis, mark: (end: (symbol: ">", fill: ink)))
  line((6.2, -1.5), (6.2, 1.75), stroke: axis, mark: (end: (symbol: ">", fill: ink)))
  content((8.85, 0.35), $tau$)
  content((6.58, 1.72), $p$)
  line((4.4, 0.62), (7.7, -0.62), stroke: 1.1pt + ink)
  line((4.4, 0), (4.4, 0.62), stroke: 0.8pt + ink)
  line((7.7, -0.62), (7.7, 0), stroke: 0.8pt + ink)
  line((6.2, 0.62), (4.4, 0.62), stroke: (paint: soft, thickness: 0.5pt, dash: "dashed"))
  content((6.42, 0.72), $p_(s h)$)
  content((4.35, -0.42), $-T$)
  content((7.72, -0.42), $T$)
  content((6.2, -1.95), $x = (3 rho_0 c_0^3 T_0)/(beta p_0)$)
})

// ---------- 图 12.1：分层介质中的射线路径与射线管 ----------
// 原图：(a) x–z 平面弯曲射线 A→B；(b) x–y 平面视图；(c) 射线管 A→B。
#let fig-cetz-12-1() = canvas(length: 1.7cm, {
  import draw: *
  let axis = 0.75pt + ink
  // CeTZ 画布 y 轴向上：上方为 (a)，左下方为 (b)，右侧为 (c)
  // ---------- (a) x–z 平面：z 轴向下，射线向下弯曲 ----------
  content((0.35, 7.15), [*（a）*])
  line((0, 6.6), (3.6, 6.6), stroke: axis, mark: (end: (symbol: ">", fill: ink)))
  line((0, 6.8), (0, 3.9), stroke: axis, mark: (end: (symbol: ">", fill: ink)))
  content((3.55, 6.2), $x$)
  content((-0.45, 3.95), $z$)
  content((-0.12, 6.82), $A$)
  let ray1 = ((0, 6.6), (0.75, 6.2), (1.55, 5.5), (2.25, 4.65), (2.85, 3.95))
  line(..ray1, stroke: 1.0pt + ink)
  content((3.0, 3.85), $B$)
  // 波前短线（等相位面）
  for t in (0.16, 0.38, 0.60, 0.82) {
    let i = int(t * (ray1.len() - 1))
    let p = ray1.at(i)
    line((p.at(0) - 0.20, p.at(1) - 0.12), (p.at(0) + 0.20, p.at(1) + 0.12), stroke: 0.6pt + soft)
  }
  // 局部声线方向示意（斜剖面椭圆与法向 n）
  circle((2.15, 5.45), radius: (0.30, 0.50), stroke: 0.5pt + soft, fill: none)
  line((1.95, 5.68), (2.42, 5.24), stroke: 0.7pt + ink, mark: (end: (symbol: ">", fill: ink)))
  content((2.58, 5.22), $n$)
  line((1.98, 5.50), (2.42, 5.10), stroke: 0.5pt + soft)

  // ---------- (b) x–y 平面俯视图 ----------
  content((0.35, 3.30), [*（b）*])
  line((0, 2.3), (3.6, 2.3), stroke: axis, mark: (end: (symbol: ">", fill: ink)))
  line((0, 2.5), (0, 1.25), stroke: axis, mark: (end: (symbol: ">", fill: ink)))
  content((3.55, 2.48), $x$)
  content((-0.42, 1.28), $y$)
  content((-0.12, 2.48), $A$)
  line((0, 2.3), (2.85, 2.3), stroke: (paint: ink, thickness: 0.7pt, dash: "dashed"))
  content((3.0, 2.3), $B$)
  for xx in (0.55, 1.0, 1.45, 1.9, 2.35) {
    line((xx, 2.12), (xx, 2.48), stroke: 0.6pt + soft)
  }
  content((0.55, 1.55), [俯视图])

  // ---------- (c) 射线管 ----------
  content((4.6, 7.15), [*（c）*])
  content((4.35, 6.55), $A$)
  let r1 = ((4.5, 6.45), (5.1, 6.75), (5.9, 7.0), (6.8, 7.12))
  let r2 = ((4.5, 6.45), (5.15, 6.85), (5.95, 7.15), (6.8, 7.32))
  let r3 = ((4.5, 6.45), (5.1, 6.95), (5.9, 7.32), (6.8, 7.55))
  line(..r1, stroke: 0.8pt + ink)
  line(..r2, stroke: 0.8pt + ink)
  line(..r3, stroke: 0.8pt + ink)
  line((6.8, 7.12), (6.8, 7.32), stroke: 1.4pt + ink)
  line((6.8, 7.32), (6.8, 7.55), stroke: 1.4pt + ink)
  content((7.08, 7.08), $B_1$)
  content((7.08, 7.30), $B_2$)
  content((7.08, 7.55), $B_3$)
  content((5.1, 7.75), [射线管])
})

// ---------- 图 14.1：参量层与观察点几何 ----------
// 原图：z=0 平面上有非线性层网格，z 轴上两源点 S1、S2，观察点 P。
#let fig-cetz-14-1() = canvas(length: 1.5cm, {
  import draw: *
  let axis = 0.8pt + ink
  // 坐标轴：z 向左，x 向上，y 向右下
  line((0, 0), (-5.2, 0), stroke: axis, mark: (end: (symbol: ">", fill: ink)))
  line((0, 0), (0, 3.3), stroke: axis, mark: (end: (symbol: ">", fill: ink)))
  line((0, 0), (2.6, -1.5), stroke: axis, mark: (end: (symbol: ">", fill: ink)))
  content((-5.15, 0.4), $z$)
  content((0.25, 3.2), $x$)
  content((2.65, -1.62), $y$)
  content((0.25, -0.35), $O$)
  // 非线性层网格（在 y–x 平面内画倾斜网格线）
  for k in range(5) {
    let yy = 0.8 + k * 0.42
    line((yy * 0.35, 0.25 + k * 0.18), (yy * 0.35 + 0.2, 1.55 + k * 0.18), stroke: 0.5pt + soft)
    line((yy * 0.35 - 0.55, 0.35 + k * 0.18), (yy * 0.35 + 1.05, 0.35 + k * 0.18), stroke: 0.5pt + soft)
  }
  content((1.55, -0.25), [非线性层])
  // 源点 S1、S2
  circle((-3.5, 1.95), radius: 0.09, fill: ink, stroke: none)
  content((-3.32, 2.12), $S_1$)
  circle((-2.45, 0.03), radius: 0.09, fill: ink, stroke: none)
  content((-2.28, 0.22), $S_2$)
  // 观察点 P
  circle((-2.35, 2.55), radius: 0.09, fill: ink, stroke: none)
  content((-2.18, 2.72), $P (x', y', z')$)
  content((-2.05, 3.05), [观察点])
})
