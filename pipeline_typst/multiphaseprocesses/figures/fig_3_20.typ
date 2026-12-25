// =====================================================================
// 图 3.20 —— 烷烃/水体系界面张力与组成、温度的关系
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_20.png（1062×480 px）
//
// 版式：左右两个面板。
//   A：σ^VLE + C_alkane 随烷烃摩尔分数 x_alkane 的变化（横轴在 0.08 与 0.92
//      之间断开，左段 0.00–0.08 用左纵轴 20–60，右段 0.92–1.00 用右纵轴 16–40）；
//   B：σ^LLE 随温度 T 的变化（280–370 K，纵轴 0.0–4.5）。
// 三个烷烃：dodecane（黑，▲ / ●）、decane（红，■ / ●）、heptane（蓝，● / ▲）。
// 空心标记与实心标记分别对应不同实验数据集，折线/曲线为模型或拟合线。
// 所有坐标以原图像素为单位（左上原点、y 向下），经 P() 换算至画布。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 1062×480，宽 16 cm
#let W = 16
#let u = W / 1062
#set page(width: W * 1cm, height: 480 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 配色与线宽
// ---------------------------------------------------------------------
#let c-black = rgb("#1B1B1B") // dodecane
#let c-red   = rgb("#E13C54") // decane
#let c-blue  = rgb("#58568D") // heptane
#let c-ink   = rgb("#1B1B1B") // 轴线与文字

#let lw-axis = stroke(paint: c-ink, thickness: 1.0pt)
#let lw-tick = stroke(paint: c-ink, thickness: 0.85pt)
#let lw-curve = 1.05pt
#let lw-mark = 0.9pt

// ---------------------------------------------------------------------
// 坐标换算：三个坐标系
// ---------------------------------------------------------------------
// 面板 A 左段：x 0.00–0.08 ↔ px 77.5–253.5；y 60–20 ↔ px 21.5–394.5
#let A-left-px(x, v) = (77.5 + x / 0.08 * 176.0, 394.5 - (v - 20) / 40 * 373.0)
// 面板 A 右段：x 0.92–1.00 ↔ px 322.5–481.5；右纵轴 40–16 ↔ px 22–395
#let A-right-px(x, v) = (322.5 + (x - 0.92) / 0.08 * 159.0, 395.0 - (v - 16) / 24 * 373.0)
// 面板 B：T 280–370 K ↔ px 628.5–1031.5；σ 0–4.5 ↔ px 394.5–21.5
#let B-px(T, v) = (628.5 + (T - 280) / 90 * 403.0, 394.5 - v / 4.5 * 373.0)

// 通用：数据点列 → 画布折线
#let polyline(conv, pts, col) = {
  let ps = pts.map(q => { let (px, py) = conv(q.at(0), q.at(1)); P(px, py) })
  draw.line(..ps, stroke: stroke(paint: col, thickness: lw-curve))
}

// 通用：闭合折线（首点重复，确保描边闭合并以白色填充遮住曲线）
#let closed-shape(conv, x, y, offs, col, fill: white, open: false) = {
  let (cx, cy) = conv(x, y)
  let ps = offs.map(o => P(cx + o.at(0), cy + o.at(1)))
  draw.line(..ps, ps.at(0), fill: if open { white } else { fill }, stroke: stroke(paint: col, thickness: lw-mark))
}

// 实心圆 / 空心圆
#let dot(conv, x, y, col, r: 3.9, open: false) = {
  let (cx, cy) = conv(x, y)
  draw.circle(P(cx, cy), radius: r * u, fill: if open { white } else { col },
    stroke: stroke(paint: col, thickness: if open { lw-mark } else { 0.3pt }))
}

// 实心方块 / 空心方块
#let square(conv, x, y, col, h: 3.6, open: false) = {
  let (cx, cy) = conv(x, y)
  draw.rect(P(cx - h, cy - h), P(cx + h, cy + h), fill: if open { white } else { col },
    stroke: stroke(paint: col, thickness: if open { lw-mark } else { 0.3pt }))
}

// 三角形（dir = "up" 正三角 / "down" 倒三角；空心或实心）
#let tri(conv, x, y, col, dir: "up", r: 4.6, open: false) = {
  let offs = if dir == "up" {
    ((0, -r * 1.05), (r * 1.02, r * 0.78), (-r * 1.02, r * 0.78))
  } else {
    ((0, r * 1.05), (r * 1.02, -r * 0.78), (-r * 1.02, -r * 0.78))
  }
  closed-shape(conv, x, y, offs, col, fill: if open { white } else { col }, open: open)
}

// ---------------------------------------------------------------------
// 面板边框与刻度（四边内向刻度）
// ---------------------------------------------------------------------
#let frame-box(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y0), stroke: lw-axis)
  draw.line(P(x0, y1), P(x1, y1), stroke: lw-axis)
  draw.line(P(x0, y0), P(x0, y1), stroke: lw-axis)
  draw.line(P(x1, y0), P(x1, y1), stroke: lw-axis)
}

// 单向刻度：沿 x 或 y 的内向短线；(px, py) 为轴上的点，dir 为向内方向
#let tick-x(px, y, len: 5.5, dir: 1) = draw.line(P(px, y), P(px, y + dir * len), stroke: lw-tick)
#let tick-y(x, py, len: 5.5, dir: 1) = draw.line(P(x, py), P(x + dir * len, py), stroke: lw-tick)

#context canvas({
  // 白色底板，固定画布范围
  draw.rect(P(0, 0), P(1062, 480), fill: white, stroke: none)

  // ===================================================================
  // 面板 A：断轴图（左段 0.00–0.08，右段 0.92–1.00）
  // ===================================================================
  // 左段框：x 77.5–276，右段框：x 283–481.5，上下边在断口处留缺口
  {
    let yT = 21.5
    let yB = 394.5
    // 上下边（分左右两段）
    for y in (yT, yB) {
      draw.line(P(77.5, y), P(276, y), stroke: lw-axis)
      draw.line(P(283, y), P(481.5, y), stroke: lw-axis)
    }
    // 左右竖边
    draw.line(P(77.5, yT), P(77.5, yB), stroke: lw-axis)
    draw.line(P(481.5, yT), P(481.5, yB), stroke: lw-axis)
    // 断轴斜线（上下各两条）
    for y in (yT, yB) {
      draw.line(P(273, y + 5), P(278, y - 5), stroke: lw-axis)
      draw.line(P(281, y + 5), P(286, y - 5), stroke: lw-axis)
    }

    // --- 左段 x 轴刻度 ---
    // 主刻度 0.00 / 0.04 / 0.08，次刻度 0.02 / 0.06
    for (xv, lab) in ((0.0, "0.00"), (0.02, none), (0.04, "0.04"), (0.06, none), (0.08, "0.08")) {
      let px = 77.5 + xv / 0.08 * 176.0
      let major = lab != none
      tick-x(px, yB, len: if major { 5.5 } else { 3 }, dir: -1)
      tick-x(px, yT, len: if major { 5.5 } else { 3 }, dir: 1)
      if major {
        draw.content(P(px, 408), anchor: "center", text(fill: c-ink, size: 8.2pt, lab))
      }
    }
    // --- 左纵轴刻度：20~60，主 4、次 2 ---
    for k in range(0, 21) {
      let v = 20 + k * 2
      let py = yB - (v - 20) / 40 * 373.0
      let major = calc.rem(k, 2) == 0
      tick-y(77.5, py, len: if major { 5.5 } else { 3 }, dir: 1)
      if major {
        draw.content(P(70, py + 1), anchor: "east", text(fill: c-ink, size: 8.2pt, str(v)))
      }
    }
    // --- 右段 x 轴刻度：0.92 / 0.96 / 1.00（次 0.94 / 0.98） ---
    for (xv, lab) in ((0.92, "0.92"), (0.94, none), (0.96, "0.96"), (0.98, none), (1.00, "1.00")) {
      let px = 322.5 + (xv - 0.92) / 0.08 * 159.0
      let major = lab != none
      tick-x(px, yB, len: if major { 5.5 } else { 3 }, dir: -1)
      tick-x(px, yT, len: if major { 5.5 } else { 3 }, dir: 1)
      if major {
        draw.content(P(px, 408), anchor: "center", text(fill: c-ink, size: 8.2pt, lab))
      }
    }
    // --- 右纵轴刻度：16~40，每 4 一格 ---
    for k in range(0, 7) {
      let v = 16 + k * 4
      let py = 395.0 - (v - 16) / 24 * 373.0
      tick-y(481.5, py, len: 5.5, dir: -1)
      draw.content(P(490, py + 1), anchor: "west", text(fill: c-ink, size: 8.2pt, str(v)))
    }

    // --- 面板 A 数据：曲线 ---
    // 左段 dodecane（黑）：50.83 等为逐点量取值
    polyline(A-left-px, (
      (0, 53.6), (0.002, 52.9), (0.005, 52.0), (0.0102, 50.83), (0.015, 50.0),
      (0.020, 49.35), (0.0284, 48.04), (0.033, 47.51), (0.0375, 46.97), (0.042, 46.43),
      (0.0466, 46.0), (0.051, 45.58), (0.056, 45.15), (0.060, 44.72), (0.065, 44.34),
      (0.069, 43.97), (0.074, 43.59), (0.078, 43.27), (0.080, 43.15),
    ), c-black)
    // 左段 decane（红）
    polyline(A-left-px, (
      (0, 42.3), (0.0039, 41.77), (0.0066, 40.91), (0.0093, 40.11), (0.013, 39.57),
      (0.0175, 38.55), (0.020, 38.07), (0.023, 37.69), (0.0257, 37.32), (0.0284, 37.0),
      (0.031, 36.8),
    ), c-red)
    // 左段 heptane（蓝）
    polyline(A-left-px, (
      (0, 33.0), (0.001, 32.6), (0.003, 31.72), (0.0048, 30.78), (0.0066, 30.19),
      (0.0084, 29.71), (0.0102, 29.17), (0.012, 28.69), (0.0139, 28.2), (0.0157, 27.77),
      (0.0175, 27.45), (0.0193, 27.18), (0.0211, 26.97), (0.022, 26.85),
    ), c-blue)

    // 右段：三条近水平线（不同纵轴）
    polyline(A-right-px, ((0.950, 33.92), (0.999, 33.92)), c-black)
    polyline(A-right-px, ((0.949, 27.29), (0.999, 27.29)), c-red)
    polyline(A-right-px, ((0.904, 18.12), (0.999, 18.12)), c-blue)

    // --- 面板 A 数据：标记 ---
    // 左段 dodecane：空心△（2 个）与实心▲
    for (x, v) in ((0.0102, 53.1), (0.0152, 52.9)) { tri(A-left-px, x, v, c-black, open: true) }
    for (x, v) in ((0.0155, 51.90), (0.0248, 51.15), (0.0302, 50.51), (0.0375, 49.33),
                   (0.0465, 48.13), (0.0560, 46.80), (0.0590, 46.60), (0.0807, 44.40)) {
      tri(A-left-px, x, v, c-black)
    }
    // 左段 decane：实心■
    for (x, v) in ((0.0111, 41.33), (0.0150, 40.58), (0.0207, 39.25), (0.0301, 37.31)) {
      square(A-left-px, x, v, c-red)
    }
    // 左段 heptane：实心●
    for (x, v) in ((0.0111, 30.8), (0.0132, 30.3), (0.0160, 29.1), (0.0184, 28.2)) {
      dot(A-left-px, x, v, c-blue)
    }
    // 右段 dodecane：实心●（位于水平线下方）
    for (x, v) in ((0.955, 33.0), (0.9665, 33.0), (0.9746, 33.0), (0.9846, 33.0), (0.9861, 33.0), (0.998, 33.0)) {
      dot(A-right-px, x, v, c-black, r: 3.6)
    }
    // 右段 decane：实心■
    for (x, v) in ((0.955, 26.7), (0.959, 26.7), (0.967, 26.7), (0.983, 26.7), (0.999, 26.7)) {
      square(A-right-px, x, v, c-red, h: 3.3)
    }
    // 右段 heptane：实心▲ 与 1 个空心△
    for (x, v) in ((0.910, 18.60), (0.945, 18.87), (0.959, 18.80), (0.975, 18.38), (0.984, 18.38)) {
      tri(A-right-px, x, v, c-blue, r: 4.4)
    }
    tri(A-right-px, 0.990, 18.63, c-blue, r: 4.4, open: true)

    // --- 面板 A 文字标注 ---
    // 面板编号：原图为斜体衬线大写字母，不加粗
    draw.content(P(106, 45), anchor: "center",
      text(font: "Times New Roman", fill: c-ink, size: 19pt, style: "italic")[A])
    // 曲线旁直接标注名称（颜色与曲线一致）
    draw.content(P(307, 122), anchor: "center", text(fill: c-ink, size: 9pt)[十二烷])
    draw.content(P(248, 235), anchor: "center", text(fill: c-red, size: 9pt)[癸烷])
    draw.content(P(213, 350), anchor: "center", text(fill: c-blue, size: 9pt)[庚烷])
    // 轴标题
    draw.content(P(279.5, 458), anchor: "center", text(fill: c-ink, size: 10.5pt)[x#sub[烷烃]])
    draw.content(P(27, 208), anchor: "center",
      text(fill: c-ink, size: 10pt, rotate(-90deg, reflow: true)[σ#super[VLE] + C#sub[烷烃] [mN/m]]))
    draw.content(P(533, 208), anchor: "center",
      text(fill: c-ink, size: 10pt, rotate(-90deg, reflow: true)[σ#super[VLE] + C#sub[烷烃] [mN/m]]))
  }

  // ===================================================================
  // 面板 B：σ^LLE 随温度变化
  // ===================================================================
  {
    let xL = 628.5
    let xR = 1031.5
    let yT = 21.5
    let yB = 394.5
    frame-box(xL, yT, xR, yB)

    // x 轴刻度 280–370 K（每 10 K 标注）
    for T in range(280, 371, step: 10) {
      let px = 628.5 + (T - 280) / 90 * 403.0
      tick-x(px, yB, len: 5.5, dir: -1)
      tick-x(px, yT, len: 5.5, dir: 1)
      draw.content(P(px, 408), anchor: "center", text(fill: c-ink, size: 8.2pt, str(T)))
    }
    // y 轴刻度 0.0–4.5（每 0.5 标注）
    let ylabs = ("0.0", "0.5", "1.0", "1.5", "2.0", "2.5", "3.0", "3.5", "4.0", "4.5")
    for k in range(0, 10) {
      let v = k * 0.5
      let py = 394.5 - v / 4.5 * 373.0
      tick-y(xL, py, len: 5.5, dir: 1)
      tick-y(xR, py, len: 5.5, dir: -1)
      draw.content(P(xL - 8, py + 1), anchor: "east", text(fill: c-ink, size: 8.2pt, ylabs.at(k)))
    }

    // --- 曲线 ---
    polyline(B-px, (
      (290, 4.26), (292.4, 4.15), (294.2, 4.04), (300, 3.71), (305, 3.40), (310.5, 3.09),
      (316, 2.76), (321.6, 2.42), (327, 2.06), (332.8, 1.73), (338.4, 1.42), (344, 1.09),
      (349.5, 0.77), (355.1, 0.49), (360.7, 0.24), (365.2, 0.08), (368, 0.02), (370, 0.0),
    ), c-black)
    polyline(B-px, (
      (291, 3.95), (294, 3.69), (300, 3.34), (305, 2.95), (310.5, 2.64), (316, 2.28),
      (321.6, 1.93), (327.2, 1.56), (332.8, 1.22), (338.4, 0.91), (344, 0.59), (349.5, 0.31),
      (352.2, 0.19), (355.1, 0.09), (357.5, 0.02), (358.5, 0.0),
    ), c-red)
    polyline(B-px, (
      (290, 3.12), (292, 3.0), (295, 2.75), (299.5, 2.46), (304, 2.16), (308.5, 1.89),
      (312.9, 1.57), (317.4, 1.33), (321.9, 1.03), (326.3, 0.79), (330.8, 0.55), (335.2, 0.34),
      (339.7, 0.15), (342.5, 0.0),
    ), c-blue)

    // --- 标记 ---
    // dodecane：实心●（沿黑曲线）
    for (T, v) in ((298.0, 3.70), (305.6, 3.38), (308.2, 3.18), (313.2, 2.90),
                   (315.2, 2.79), (320.5, 2.45), (323.0, 2.37), (328.1, 2.10)) {
      dot(B-px, T, v, c-black)
    }
    // decane：实心●
    for (T, v) in ((298.2, 3.40), (299.0, 3.32), (305.8, 2.93), (306.4, 2.85),
                   (312.9, 2.52), (320.5, 2.08), (328.1, 1.62)) {
      dot(B-px, T, v, c-red)
    }
    // decane：空心□（红曲线下方/附近）
    for (T, v) in ((299.5, 3.28), (304.5, 2.95), (307.4, 2.73), (312.5, 2.43),
                   (317.6, 2.11), (322.3, 1.85), (325.4, 1.60), (327.6, 1.46),
                   (334.3, 1.255), (338.4, 0.963), (343.1, 0.708), (344.5, 0.581),
                   (347.3, 0.514), (348.1, 0.339), (350.6, 0.309), (352.9, 0.230),
                   (354.2, 0.163), (355.8, 0.103), (357.1, 0.048)) {
      square(B-px, T, v, c-red, h: 3.2, open: true)
    }
    // heptane：实心▲
    for (T, v) in ((297.8, 2.52), (307.8, 1.93), (317.6, 1.33), (327.9, 0.71)) {
      tri(B-px, T, v, c-blue, r: 4.4)
    }
    // heptane：空心△（沿蓝曲线）
    for (T, v) in ((297.4, 2.42), (301.3, 2.23), (306.5, 1.98), (310.5, 1.74),
                   (316.5, 1.41), (324.1, 1.00), (326.5, 0.86), (327.5, 0.80),
                   (332.7, 0.46), (334.6, 0.35), (336.4, 0.27), (337.5, 0.19),
                   (338.4, 0.12), (339.5, 0.085), (340.5, 0.054), (341.5, 0.042),
                   (342.2, 0.030)) {
      tri(B-px, T, v, c-blue, r: 3.9, open: true)
    }

    // --- 面板 B 文字标注 ---
    draw.content(P(978, 45), anchor: "center",
      text(font: "Times New Roman", fill: c-ink, size: 19pt, style: "italic")[B])
    draw.content(P(886, 157), anchor: "center", text(fill: c-ink, size: 9pt)[十二烷])
    draw.content(P(938, 262), anchor: "center", text(fill: c-red, size: 9pt)[癸烷])
    draw.content(P(750, 321), anchor: "center", text(fill: c-blue, size: 9pt)[庚烷])
    draw.content(P(829.5, 455), anchor: "center", text(fill: c-ink, size: 10.5pt)[T [K]])
    draw.content(P(575, 208), anchor: "center",
      text(fill: c-ink, size: 10pt, rotate(-90deg, reflow: true)[σ#super[LLE] [mN/m]]))
  }
})
