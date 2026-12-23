// =====================================================================
// 图 4.97 —— 液滴粒径累积分布曲线（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_97.png（1062×518 px）
//
// 画面：两个并排面板 (a)、(b)，横轴为液滴直径 d / μm（0~50），
//       纵轴为累积分布 Q0 / -（0~1）：
//   (a) 表面活性剂 H20（圆点，d32 = 6.6 μm）与 H2000（菱形，d32 = 12.4 μm）；
//   (b) 表面活性剂 H20（实心圆，d32 = 6.5 μm）与 H18（空心圆，d32 = 10.2 μm）。
// 数据点由原图曲线逐点读取；坐标沿用原图像素值（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 17cm
#let u = W / 1062
#set page(width: W, height: 518 * u, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.8pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（取自原图）
// ---------------------------------------------------------------------
#let ink   = rgb("#221F20") // 文字、坐标框
#let dark  = rgb("#4D4C4E") // H20 曲线（深灰）
#let mid   = rgb("#939597") // H2000 / H18 曲线（中灰）
#let fillc = rgb("#BBBDBF") // 实心标记填充
#let gridc = rgb("#B8B8B8") // 网格线

#let grid-st  = stroke(paint: gridc, thickness: 0.65pt)
#let frame-st = stroke(paint: ink, thickness: 1.15pt)
#let t-tick(body) = text(size: 8.8pt, fill: ink, body)
#let t-axis(body) = text(size: 9.6pt, fill: ink, body)
#let t-leg(body)  = text(size: 9.8pt, fill: ink, body)

// ---------------------------------------------------------------------
// 标记绘制：shape = "circle" | "diamond"，fill 为填充色
// ---------------------------------------------------------------------
#let marker(x, y, shape, col, fill) = {
  let r = 5.2
  if shape == "circle" {
    draw.circle(P(x, y), radius: r * u, fill: fill, stroke: stroke(paint: col, thickness: 1.5pt))
  } else {
    // 旋转 45° 的正方形（菱形）
    draw.line(
      P(x, y - r - 1.2), P(x + r + 1.2, y), P(x, y + r + 1.2), P(x - r - 1.2, y),
      close: true, fill: fill, stroke: stroke(paint: col, thickness: 1.5pt),
    )
  }
}

// ---------------------------------------------------------------------
// 数据序列：折线 + 标记
//   pts: ((d, Q), ...)
// ---------------------------------------------------------------------
#let series(pts, fx, fy, col, shape, fill) = {
  let pp = pts.map(p => (fx(p.at(0)), fy(p.at(1))))
  draw.line(..pp.map(p => P(p.at(0), p.at(1))), stroke: stroke(paint: col, thickness: 1.5pt))
  for p in pp {
    marker(p.at(0), p.at(1), shape, col, fill)
  }
}

// 平台段：从 d0 到 50 在 Q=1 处以 step 间距布置标记
#let plateau(d0, step, fx, fy, col, shape, fill) = {
  let x = d0
  while x <= 50.01 {
    marker(fx(x), fy(1), shape, col, fill)
    x += step
  }
}

// ---------------------------------------------------------------------
// 坐标框绘图区域（像素）
// ---------------------------------------------------------------------
#let fx-of(x0, x1) = d => x0 + (x1 - x0) * d / 50
#let fy-of(yt, yb) = q => yb - (yb - yt) * q
// 注意：CeTZ 的 draw.* 通过代码块“拼接”生效，故该函数不 return，保持绘制在块值中
#let box(x0, x1, yt, yb) = {
  let fx = fx-of(x0, x1)
  let fy = fy-of(yt, yb)
  // 网格：横向 Q = 0.2,0.4,0.6,0.8；纵向 d = 10,20,30,40
  for q in (0.2, 0.4, 0.6, 0.8) {
    draw.line(P(x0, fy(q)), P(x1, fy(q)), stroke: grid-st)
  }
  for d in (10, 20, 30, 40) {
    draw.line(P(fx(d), yt), P(fx(d), yb), stroke: grid-st)
  }
  // 外框
  draw.rect(P(x0, yt), P(x1, yb), fill: none, stroke: frame-st)
  // x 轴刻度 0..50（每 10）
  for d in range(0, 51, step: 10) {
    draw.content(P(fx(d), yb + 17), t-tick[#d], anchor: "center")
  }
  // y 轴刻度 0..1（每 0.2）
  let yl = ("0", "0.2", "0.4", "0.6", "0.8", "1")
  for (i, s) in yl.enumerate() {
    draw.content(P(x0 - 10, fy(i * 0.2)), t-tick(s), anchor: "east")
  }
}

// 图例小框
#let legbox(x0, y0, x1, y1) = draw.rect(
  P(x0, y0), P(x1, y1), fill: white, stroke: frame-st, radius: 6 * u,
)

#canvas({
  // 铺满整页的白色底板，固定画布边界
  draw.rect((0cm, 0cm), (W, -518 * u), fill: white, stroke: none)

  // =================================================================
  // 面板 (a)
  // =================================================================
  box(95, 514, 65, 440)
  let fa-fx = fx-of(95, 514)
  let fa-fy = fy-of(65, 440)
  // H2000（菱形、中灰）：d32 = 12.4 μm —— 右侧较缓的曲线
  let h2000 = (
    (1.5, 0.0), (2.2, 0.01), (2.9, 0.094), (3.5, 0.17), (4.3, 0.24),
    (4.9, 0.30), (5.72, 0.348), (6.78, 0.470), (7.59, 0.646), (8.64, 0.746),
    (9.70, 0.809), (10.63, 0.851), (11.57, 0.876), (12.50, 0.895),
    (13.55, 0.923), (14.60, 0.939), (15.54, 0.953), (16.47, 0.964),
    (17.41, 0.972), (18.46, 0.981), (19.39, 0.984), (20.33, 0.992),
    (21.3, 0.995), (22.3, 1.0),
  )
  series(h2000, fa-fx, fa-fy, mid, "diamond", fillc)
  plateau(24.0, 1.5, fa-fx, fa-fy, mid, "diamond", fillc)

  // H20（圆点、深灰）：d32 = 6.6 μm —— 左侧较陡的曲线
  let h20a = (
    (2.9, 0.0), (3.4, 0.01), (3.9, 0.03), (4.3, 0.06), (4.7, 0.11),
    (4.9, 0.17), (5.0, 0.24), (5.13, 0.32), (5.13, 0.365), (5.73, 0.503),
    (6.32, 0.590), (6.92, 0.685), (7.52, 0.780), (8.11, 0.827),
    (8.71, 0.874), (9.3, 0.918), (9.9, 0.939), (10.5, 0.955),
    (11.1, 0.965), (11.7, 0.973), (12.3, 0.979), (13.0, 0.984),
    (13.7, 0.987), (14.5, 0.990), (15.3, 0.992), (16.2, 0.994),
    (17.2, 0.996), (18.2, 1.0),
  )
  series(h20a, fa-fx, fa-fy, dark, "circle", fillc)
  plateau(19.5, 1.5, fa-fx, fa-fy, dark, "circle", fillc)

  // 轴标题与面板编号
  draw.content(P(305, 487), t-axis[Drop diameter d [μm]], anchor: "center")
  draw.content(P(24, 258), t-axis[Cumulative distribution Q#sub[0] [-] ], anchor: "center", angle: 90deg)
  draw.circle(P(31, 31), radius: 17.5 * u, fill: white, stroke: frame-st)
  draw.content(P(31, 31), text(weight: "bold", style: "italic", size: 15pt, fill: ink)[a], anchor: "center")

  // 面板 (a) 图例
  legbox(169, 344, 295, 408)
  draw.line(P(178, 361), P(200, 361), stroke: stroke(paint: mid, thickness: 1.5pt))
  marker(189, 361, "diamond", mid, fillc)
  draw.content(P(204, 361), t-leg[H2000], anchor: "west")
  draw.line(P(178, 391), P(200, 391), stroke: stroke(paint: dark, thickness: 1.5pt))
  marker(189, 391, "circle", dark, fillc)
  draw.content(P(204, 391), t-leg[H20], anchor: "west")
  legbox(315, 345, 467, 408)
  draw.content(P(332, 365), text(size: 9.3pt, fill: ink)[#emph[d]#sub[3,2]= 12.4 μm], anchor: "west")
  draw.content(P(332, 392), text(size: 9.3pt, fill: ink)[#emph[d]#sub[3,2]= 6.6 μm], anchor: "west")

  // =================================================================
  // 面板 (b)
  // =================================================================
  box(618, 1038, 65, 440)
  let fb-fx = fx-of(618, 1038)
  let fb-fy = fy-of(65, 440)
  // H18（空心圆、中灰）：d32 = 10.2 μm —— 右侧较缓的曲线
  let h18 = (
    (3.2, 0.02), (5.0, 0.20), (5.48, 0.253), (5.95, 0.339), (6.43, 0.507),
    (7.14, 0.640), (7.86, 0.773), (8.57, 0.880), (9.29, 0.939),
    (10.0, 0.973), (11.07, 0.992), (12.4, 1.0),
  )
  series(h18, fb-fx, fb-fy, mid, "circle", white)
  plateau(14.0, 1.5, fb-fx, fb-fy, mid, "circle", white)

  // H20（实心圆、深灰）：d32 = 6.5 μm —— 左侧较陡的曲线
  let h20b = (
    (1.9, 0.01), (2.74, 0.040), (4.05, 0.067), (4.29, 0.120), (4.52, 0.173),
    (5.0, 0.213), (5.60, 0.248), (6.07, 0.339), (6.79, 0.387), (7.14, 0.507),
    (7.74, 0.587), (8.33, 0.648), (8.81, 0.733), (9.40, 0.832),
    (10.36, 0.907), (10.83, 0.968), (11.43, 0.992), (12.3, 1.0),
  )
  series(h20b, fb-fx, fb-fy, dark, "circle", fillc)
  plateau(13.5, 1.5, fb-fx, fb-fy, dark, "circle", fillc)

  // 轴标题与面板编号
  draw.content(P(828, 487), t-axis[Drop diameter d [μm]], anchor: "center")
  draw.content(P(549, 258), t-axis[Cumulative distribution Q#sub[0] [-] ], anchor: "center", angle: 90deg)
  draw.circle(P(565, 31), radius: 17.5 * u, fill: white, stroke: frame-st)
  draw.content(P(565, 31), text(weight: "bold", style: "italic", size: 15pt, fill: ink)[b], anchor: "center")

  // 面板 (b) 图例
  legbox(750, 345, 877, 408)
  draw.line(P(760, 364), P(782, 364), stroke: stroke(paint: mid, thickness: 1.5pt))
  marker(770, 364, "circle", dark, white)
  draw.content(P(786, 364), t-leg[H18], anchor: "west")
  draw.line(P(760, 392), P(782, 392), stroke: stroke(paint: dark, thickness: 1.5pt))
  marker(770, 392, "circle", dark, fillc)
  draw.content(P(786, 392), t-leg[H20], anchor: "west")
  legbox(882, 345, 1024, 408)
  draw.content(P(895, 365), text(size: 9.3pt, fill: ink)[#emph[d]#sub[3,2]= 10.2 μm], anchor: "west")
  draw.content(P(895, 392), text(size: 9.3pt, fill: ink)[#emph[d]#sub[3,2]= 6.5 μm], anchor: "west")
})
