// 插图与 CeTZ 重绘示意图
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#222222")
#let gray = luma(120)
#let light = luma(190)
#let blue = rgb("#1f4e79")
#let red = rgb("#b03a2e")

// ---------- 通用：折线/曲线用贝塞尔 ----------
#let curve-pts(pts, col: ink, thick: 0.9pt) = {
  for i in range(pts.len() - 1) {
    let p = pts.at(i); let q = pts.at(i + 1)
    draw.line(p, q, stroke: thick + col)
  }
}

// ---------- 图 3.1：正斜率与负斜率 ----------
#let fig-3-1() = canvas(length: 1.2cm, {
  // 左面板：正斜率
  draw.line((0, 0), (4.2, 0), stroke: 0.9pt, mark: (end: "stealth", scale: 0.45))
  draw.line((0, 0), (0, 3.6), stroke: 0.9pt, mark: (end: "stealth", scale: 0.45))
  draw.line((0.6, 0.6), (3.2, 2.8), stroke: 1.1pt + ink)
  draw.line((1.2, 0), (1.2, 1.325), stroke: (paint: gray, thickness: 0.5pt, dash: "dashed"))
  draw.line((0, 1.325), (1.2, 1.325), stroke: (paint: gray, thickness: 0.5pt, dash: "dashed"))
  draw.line((2.4, 0), (2.4, 2.4), stroke: (paint: gray, thickness: 0.5pt, dash: "dashed"))
  draw.line((0, 2.4), (2.4, 2.4), stroke: (paint: gray, thickness: 0.5pt, dash: "dashed"))
  draw.content((1.2, -0.32), text(size: 8.2pt, fill: ink)[$x_0$], anchor: "center")
  draw.content((2.4, -0.32), text(size: 8.2pt, fill: ink)[$x_1$], anchor: "center")
  draw.content((-0.3, 1.325), text(size: 8.2pt, fill: ink)[$f(x_0)$], anchor: "east")
  draw.content((-0.3, 2.4), text(size: 8.2pt, fill: ink)[$f(x_1)$], anchor: "east")
  draw.content((2.1, -0.95), text(size: 8.6pt, fill: ink)[正斜率], anchor: "center")
  // 右面板：负斜率
  draw.line((5.5, 0), (9.7, 0), stroke: 0.9pt, mark: (end: "stealth", scale: 0.45))
  draw.line((5.5, 0), (5.5, 3.6), stroke: 0.9pt, mark: (end: "stealth", scale: 0.45))
  draw.line((6.1, 2.9), (8.7, 0.8), stroke: 1.1pt + ink)
  draw.line((6.6, 0), (6.6, 2.48), stroke: (paint: gray, thickness: 0.5pt, dash: "dashed"))
  draw.line((5.5, 2.48), (6.6, 2.48), stroke: (paint: gray, thickness: 0.5pt, dash: "dashed"))
  draw.line((8.0, 0), (8.0, 1.38), stroke: (paint: gray, thickness: 0.5pt, dash: "dashed"))
  draw.line((5.5, 1.38), (8.0, 1.38), stroke: (paint: gray, thickness: 0.5pt, dash: "dashed"))
  draw.content((6.6, -0.32), text(size: 8.2pt, fill: ink)[$x_0$], anchor: "center")
  draw.content((8.0, -0.32), text(size: 8.2pt, fill: ink)[$x_1$], anchor: "center")
  draw.content((5.2, 2.48), text(size: 8.2pt, fill: ink)[$f(x_0)$], anchor: "east")
  draw.content((5.2, 1.38), text(size: 8.2pt, fill: ink)[$f(x_1)$], anchor: "east")
  draw.content((7.6, -0.95), text(size: 8.6pt, fill: ink)[负斜率], anchor: "center")
})

// ---------- 图 3.2：x^2 及其切线 ----------
#let fig-3-2() = image("figures/fig_3_2.svg", width: 58%)

// ---------- 图 3.3：花园面积 ----------
#let fig-3-3() = image("figures/fig_3_3.svg", width: 56%)

// ---------- 图 3.4：适应度与导数 ----------
#let fig-3-4() = image("figures/fig_3_4.svg", width: 56%)

// ---------- 图 3.5：两种递增形状 ----------
#let fig-3-5() = image("figures/fig_3_5.svg", width: 76%)

// ---------- 图 4.1–4.3 ----------
#let fig-4-1() = image("figures/fig_4_1.svg", width: 58%)
#let fig-4-2() = image("figures/fig_4_2.svg", width: 68%)
#let fig-4-3() = image("figures/fig_4_3.svg", width: 58%)

// ---------- 图 6.1：Smith–Fretwell 模型（CeTZ 重绘） ----------
#let fig-6-1() = canvas(length: 1.2cm, {
  draw.line((0, 0), (8.2, 0), stroke: 0.9pt, mark: (end: "stealth", scale: 0.45))
  draw.line((0, 0), (0, 5.6), stroke: 0.9pt, mark: (end: "stealth", scale: 0.45))
  // 曲线 s(x)，在 A 点与从原点出发的直线相切
  draw.bezier((1.2, 0.15), (2.1, 1.8), (3.1, 3.05), (4.4, 3.85), stroke: 1.2pt + ink)
  draw.bezier((4.4, 3.85), (5.8, 4.55), (6.8, 5.05), (7.7, 5.3), stroke: 1.2pt + ink)
  // 切线
  draw.line((0, 0), (4.4, 3.85), stroke: (paint: ink, thickness: 0.9pt, dash: "dashed"))
  draw.circle((4.4, 3.85), radius: 0.06, fill: ink, stroke: none)
  draw.content((4.55, 4.02), text(size: 9pt, fill: ink)[$A$], anchor: "west")
  draw.line((4.4, 0), (4.4, 3.85), stroke: (paint: gray, thickness: 0.5pt, dash: "dotted"))
  draw.line((1.2, 0), (1.2, 0.15), stroke: (paint: gray, thickness: 0.5pt, dash: "dotted"))
  draw.content((1.2, -0.32), text(size: 8.2pt, fill: ink)[$x_0$], anchor: "center")
  draw.content((4.4, -0.32), text(size: 8.2pt, fill: ink)[$hat(x)$], anchor: "center")
  draw.content((8.0, -0.35), text(size: 8.2pt, fill: ink)[$x$], anchor: "center")
  draw.content((7.8, 4.85), text(size: 8.5pt, fill: ink)[$s(x)$], anchor: "west")
})

// ---------- 图 6.2、6.3 ----------
#let fig-6-2() = image("figures/fig_6_2.svg", width: 78%)
#let fig-6-3() = image("figures/fig_6_3.svg", width: 62%)

// ---------- 图 7.1–7.4 ----------
#let fig-7-1() = image("figures/fig_7_1.svg", width: 68%)
#let fig-7-2() = image("figures/fig_7_2.svg", width: 92%)
#let fig-7-3() = image("figures/fig_7_3.svg", width: 92%)
#let fig-7-4() = canvas(length: 1.2cm, {
  draw.line((0, 0), (7.2, 0), stroke: 0.9pt, mark: (end: "stealth", scale: 0.45))
  draw.line((0, 0), (0, 5.4), stroke: 0.9pt, mark: (end: "stealth", scale: 0.45))
  draw.line((-1.6, 0), (0, 0), stroke: 1.1pt + ink)
  draw.line((0, 0), (0, 5.2), stroke: 0.8pt + ink)
  // 收益曲线 g(x)
  draw.bezier((0, 0.05), (0.8, 1.55), (1.7, 2.5), (2.4, 2.9), stroke: 1.2pt + ink)
  draw.bezier((2.4, 2.9), (3.7, 3.55), (5.2, 4.15), (6.8, 4.35), stroke: 1.2pt + ink)
  // 从 (-a,0) 到切点的直线
  draw.line((-1.6, 0), (2.4, 2.9), stroke: (paint: ink, thickness: 0.9pt, dash: "dashed"))
  draw.circle((2.4, 2.9), radius: 0.06, fill: ink, stroke: none)
  draw.line((2.4, 0), (2.4, 2.9), stroke: (paint: gray, thickness: 0.5pt, dash: "dotted"))
  draw.line((0, 4.4), (-1.6, 4.4), stroke: (paint: gray, thickness: 0.5pt, dash: "dotted"))
  draw.content((-0.8, -0.35), text(size: 8.2pt, fill: ink)[$a$], anchor: "center")
  draw.content((2.4, -0.35), text(size: 8.2pt, fill: ink)[$hat(x)$], anchor: "center")
  draw.content((-0.35, 4.4), text(size: 8.2pt, fill: ink)[$g(x)$], anchor: "east")
  draw.content((6.95, -0.35), text(size: 8.2pt, fill: ink)[$x$], anchor: "center")
})

// ---------- 图 8.1–8.7 ----------
#let fig-8-1() = image("figures/fig_8_1.svg", width: 82%)
#let fig-8-2() = image("figures/fig_8_2.svg", width: 82%)
#let fig-8-3() = image("figures/fig_8_3.svg", width: 58%)
#let fig-8-5() = image("figures/fig_8_5.png", width: 46%)
#let fig-8-6() = image("figures/fig_8_6.svg", width: 84%)
#let fig-8-7() = image("figures/fig_8_7.svg", width: 42%)

// ---------- 图 8.4：成对相互作用（CeTZ 重绘，三个面板） ----------
#let fig-8-4() = canvas(length: 1.2cm, {
  let panels = (
    // (offset, wA(y0,y1), wB(y0,y1), title)
    (0.0, (0.7, 2.4), (2.3, 0.75), "面板 1"),
    (4.2, (2.4, 0.75), (0.75, 2.4), "面板 2"),
    (8.4, (2.25, 2.05), (0.65, 0.95), "面板 3"),
  )
  for (off, a, b, title) in panels {
    draw.line((off, 0), (off + 3.1, 0), stroke: 0.9pt, mark: (end: "stealth", scale: 0.4))
    draw.line((off, 0), (off, 2.9), stroke: 0.9pt, mark: (end: "stealth", scale: 0.4))
    draw.line((off + 0.25, a.at(0)), (off + 2.8, a.at(1)), stroke: 1.1pt + blue)
    draw.line((off + 0.25, b.at(0)), (off + 2.8, b.at(1)), stroke: 1.1pt + red)
    draw.content((off + 0.15, a.at(1) + 0.18), text(size: 8pt, fill: blue)[$w_A$], anchor: "west")
    draw.content((off + 0.15, b.at(1) - 0.22), text(size: 8pt, fill: red)[$w_B$], anchor: "west")
    draw.content((off + 0.0, -0.32), text(size: 8pt, fill: ink)[0], anchor: "center")
    draw.content((off + 2.85, -0.32), text(size: 8pt, fill: ink)[1], anchor: "center")
    draw.content((off + 1.5, -0.72), text(size: 8.6pt, fill: ink)[#title], anchor: "center")
    if off == 0.0 {
      draw.content((off + 1.5, -1.05), text(size: 8pt, fill: ink)[$p_A$], anchor: "center")
    } else if off == 4.2 {
      draw.content((off + 1.5, -1.05), text(size: 8pt, fill: ink)[$p_A$], anchor: "center")
    } else {
      draw.content((off + 1.5, -1.05), text(size: 8pt, fill: ink)[$p_A$], anchor: "center")
    }
  }
})

// ---------- 图 9.1、9.2、9.3 ----------
#let fig-9-1() = image("figures/fig_9_1.png", width: 58%)
#let fig-9-2() = canvas(length: 1.5cm, {
  // 全部坐标保持为正，避免图元/标注被画布边界裁切。
  // 坐标映射：原点 (0.9, 0.9)，绘图区边长 4.2；横轴 x，纵轴 y。
  let ox = 0.9
  let oy = 0.9
  let L = 4.2
  let X(x) = ox + L * x
  let Y(y) = oy + L * y
  let axis-stroke = 0.9pt + ink
  let solid-stroke = 1.25pt + ink
  let dashed-stroke = (paint: ink, thickness: 0.95pt, dash: "dashed")
  let guide-stroke = (paint: luma(120), thickness: 0.6pt, dash: "dotted")

  // 坐标轴与刻度
  draw.line((ox, oy), (X(1) + 0.32, oy), stroke: axis-stroke,
    mark: (end: (symbol: "stealth", fill: ink, scale: 0.42)))
  draw.line((ox, oy), (ox, Y(1) + 0.32), stroke: axis-stroke,
    mark: (end: (symbol: "stealth", fill: ink, scale: 0.42)))
  draw.line((X(0.5), oy - 0.08), (X(0.5), oy + 0.08), stroke: 0.6pt + ink)
  draw.line((ox - 0.08, Y(0.5)), (ox + 0.08, Y(0.5)), stroke: 0.6pt + ink)
  draw.content((X(0.5), oy - 0.32), text(size: 8pt, fill: ink)[$1\/2$], anchor: "center")
  draw.content((ox - 0.34, Y(0.5)), text(size: 8pt, fill: ink)[$1\/2$], anchor: "center")
  draw.content((X(1) + 0.48, oy), text(size: 9pt, fill: ink)[$x$], anchor: "west")
  draw.content((ox, Y(1) + 0.48), text(size: 9pt, fill: ink)[$y$], anchor: "south")

  // 猎物响应 R_Y(x)：x < 1/2 时 y = 1；x > 1/2 时 y = 0（实线阶梯）
  let y-hi = Y(0.93)
  let y-lo = Y(0.07)
  draw.line((ox, y-hi), (X(0.5), y-hi), stroke: solid-stroke)
  draw.line((X(0.5), y-lo), (X(1), y-lo), stroke: solid-stroke)
  draw.line((X(0.5), y-lo), (X(0.5), y-hi), stroke: guide-stroke)

  // 捕食者响应 R_X(y)：y < 1/2 时 x = 1；y > 1/2 时 x = 0（虚线阶梯）
  let x-lo = X(0.07)
  let x-hi = X(0.93)
  draw.line((x-hi, y-lo), (x-hi, Y(0.5)), stroke: dashed-stroke)
  draw.line((x-lo, Y(0.5)), (x-lo, y-hi), stroke: dashed-stroke)
  draw.line((x-lo, Y(0.5)), (x-hi, Y(0.5)), stroke: guide-stroke)

  // 交点与标注，置于空白处避免压线
  draw.circle((X(0.5), Y(0.5)), radius: 0.07, fill: ink, stroke: none)
  draw.content((X(0.5) + 0.16, Y(0.5) + 0.30),
    text(size: 8.2pt, fill: ink)[$(1\/2, 1\/2)$], anchor: "west")

  // 箭头：逆时针循环
  let arrow(a, b) = draw.line(a, b, stroke: 0.85pt + red,
    mark: (end: (symbol: "stealth", fill: red, scale: 0.4)))
  arrow((X(0.78), Y(0.80)), (X(0.60), Y(0.88)))   // 右上：向左上
  arrow((X(0.20), Y(0.80)), (X(0.08), Y(0.62)))   // 左上：向左下
  arrow((X(0.20), Y(0.20)), (X(0.10), Y(0.08)))   // 左下：向右下
  arrow((X(0.78), Y(0.20)), (X(0.92), Y(0.34)))   // 右下：向右上

  // 图例放在横轴下方，避免与曲线及交点标注重叠
  draw.line((X(0.10), 0.12), (X(0.22), 0.12), stroke: solid-stroke)
  draw.content((X(0.25), 0.12), text(size: 7.8pt, fill: ink)[$R_Y(x)$ 实线], anchor: "west")
  draw.line((X(0.56), 0.12), (X(0.66), 0.12), stroke: dashed-stroke)
  draw.content((X(0.69), 0.12), text(size: 7.8pt, fill: ink)[$R_X(y)$ 虚线], anchor: "west")
})
#let fig-9-3() = image("figures/fig_9_3.svg", width: 56%)

// ---------- 图 10.1 ----------
#let fig-10-1() = image("figures/fig_10_1.svg", width: 84%)

// ---------- 图 11.1–11.3 ----------
#let fig-11-1() = image("figures/fig_11_1.svg", width: 64%)
#let fig-11-2() = image("figures/fig_11_2.svg", width: 52%)
#let fig-11-3() = image("figures/fig_11_3.svg", width: 58%)

// ---------- 图 13.1 ----------
#let fig-13-1() = image("figures/fig_13_1.svg", width: 62%)

// ---------- 图 14.1、14.2 ----------
#let fig-14-1() = image("figures/fig_14_1.svg", width: 56%)
#let fig-14-2() = image("figures/fig_14_2.svg", width: 66%)

// ---------- 图 15.1 ----------
#let fig-15-1() = image("figures/fig_15_1.svg", width: 94%)

// ---------- 附录 D.1、E.1 ----------
#let fig-D-1() = image("figures/fig_D_1.svg", width: 82%)
#let fig-E-1() = image("figures/fig_E_1.svg", width: 45%)
