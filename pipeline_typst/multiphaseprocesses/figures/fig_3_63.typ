// =====================================================================
// 图 3.63 —— 乙酸乙酯浓度随时间的变化（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_63.png（1033×434 px）
//
// 两个子图（a，b）：
//   纵轴：c_EtAc / mol L⁻¹（乙酸乙酯浓度）；横轴：t / min（时间，0–240）；
//   三组数据：蓝色菱形、灰蓝色方块、黄色三角，各配同色平滑拟合曲线；
//   (a) 纵轴 0–6，(b) 纵轴 0–3。
// 散点与曲线为按原图逐点取值的近似重建，趋势、平台与终值与原文一致。
// 坐标沿用原图像素值（左上原点，y 向下），经 P(x,y) 换算为画布坐标。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：按原图 1033:434 比例，宽 21 cm
#let u = 21 / 1033
#set page(width: 21cm, height: 434 * u * 1cm, margin: 0pt, background: rect(width: 100%, height: 100%, fill: white))
#set text(font: ("Noto Sans SC", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

// 调色板（取自原图）
#let c-blue   = rgb("#08A8E0") // 蓝色菱形及曲线
#let c-gray   = rgb("#606070") // 灰蓝色方块及曲线
#let c-yellow = rgb("#F8B828") // 黄色三角及曲线
#let c-ink    = rgb("#1A1A1A") // 坐标轴与文字
#let c-curve  = rgb("#2A2A2A") // 曲线辅助色

// 绘图区几何常量
#let plot-top = 53    // 图框上边 y
#let plot-bot = 343   // 图框下边 y（浓度 = 0）
#let plot-w   = 381   // 图框宽度（时间 0 → 240 min）
#let px-per-min = plot-w / 240

// 通用映射：面板左边界 x0、时间 t（min）、浓度 c（mol/L）、满刻度 cmax
#let pt(x0, t, c, cmax) = P(x0 + t * px-per-min, plot-bot - (c / cmax) * (plot-bot - plot-top))

// Catmull–Rom 样条拟合曲线（穿过所有给定数据点）
#let smooth-curve(pts, to-pt, col) = {
  let out = ()
  for i in range(pts.len() - 1) {
    let p0 = pts.at(calc.max(i - 1, 0))
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = pts.at(calc.min(i + 2, pts.len() - 1))
    for k in range(12) {
      let s = k / 12
      let s2 = s * s
      let s3 = s2 * s
      let x = 0.5 * ((2 * p1.at(0)) + (-p0.at(0) + p2.at(0)) * s + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * s2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * s3)
      let y = 0.5 * ((2 * p1.at(1)) + (-p0.at(1) + p2.at(1)) * s + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * s2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * s3)
      out.push((x, y))
    }
  }
  out.push(pts.last())
  draw.line(..out.map(to-pt), stroke: stroke(paint: col, thickness: 1.4pt), fill: none)
}

// 数据点标记
#let diamond(pos, col) = {
  let (x, y) = pos
  let s = 5.6 * u
  draw.line((x, y - s), (x + s, y), (x, y + s), (x - s, y), close: true, fill: col, stroke: stroke(paint: c-ink, thickness: 0.8pt))
}
#let square(pos, col) = {
  let (x, y) = pos
  let s = 4.6 * u
  draw.rect((x - s, y - s), (x + s, y + s), fill: col, stroke: stroke(paint: c-ink, thickness: 0.8pt))
}
#let triangle(pos, col) = {
  let (x, y) = pos
  let s = 6.0 * u
  // 画布 y 向上（P 已取负），故 apex 在 y + s 处（页面更上方）
  draw.line((x, y + s), (x - s * 0.92, y - s * 0.8), (x + s * 0.92, y - s * 0.8), close: true, fill: col, stroke: stroke(paint: c-ink, thickness: 0.8pt))
}

// 图框与刻度
#let axes(x0, cmax, ystep) = {
  draw.rect(P(x0, plot-top), P(x0 + plot-w, plot-bot), stroke: stroke(paint: c-ink, thickness: 1.1pt), fill: none)
  // 纵轴主刻度与数字
  let n = int(cmax / ystep)
  for i in range(n + 1) {
    let c = i * ystep
    let y = plot-bot - (c / cmax) * (plot-bot - plot-top)
    draw.line(P(x0, y), P(x0 + 8, y), stroke: stroke(paint: c-ink, thickness: 1.1pt))
    draw.content(P(x0 - 7, y), box(inset: 0pt, text(size: 9pt, fill: c-ink, str(c))), anchor: "east")
  }
  // 纵轴次刻度（主刻度之间 4 等分）
  for i in range(n) {
    for j in range(1, 5) {
      let c = (i + j / 4) * ystep
      let y = plot-bot - (c / cmax) * (plot-bot - plot-top)
      draw.line(P(x0, y), P(x0 + 4, y), stroke: stroke(paint: c-ink, thickness: 0.8pt))
    }
  }
  // 横轴主刻度（每 60 min，标数字）
  for k in range(5) {
    let x = x0 + k * 60 * px-per-min
    draw.line(P(x, plot-bot), P(x, plot-bot - 9), stroke: stroke(paint: c-ink, thickness: 1.1pt))
    draw.line(P(x, plot-top), P(x, plot-top + 9), stroke: stroke(paint: c-ink, thickness: 1.1pt))
    draw.content(P(x, plot-bot + 20), box(inset: 0pt, align(center, text(size: 9pt, fill: c-ink, str(k * 60)))))
  }
  // 横轴次刻度（每 15 min）
  for k in range(17) {
    if calc.rem(k, 4) != 0 {
      let x = x0 + k * 15 * px-per-min
      draw.line(P(x, plot-bot), P(x, plot-bot - 4), stroke: stroke(paint: c-ink, thickness: 0.8pt))
    }
  }
  // 纵轴化学量标注（旋转 90°，含下标 EtAc 与上标 −1）
  let ylabel = box(inset: 0pt, rotate(-90deg, reflow: true, text(size: 11pt, fill: c-ink, [#emph[c]#sub[EtAc] / mol L#super[−1]])))
  draw.content(P(x0 - 48, (plot-top + plot-bot) / 2), ylabel)
  // 横轴标题 t / min
  draw.content(P(x0 + plot-w / 2, plot-bot + 55), box(inset: 0pt, align(center, text(size: 11pt, fill: c-ink, [#emph[t] / min]))))
}

// 面板编号（带圈斜体字母）
#let panel-label(ch, x, y) = {
  draw.circle(P(x, y), radius: 17 * u, stroke: stroke(paint: c-ink, thickness: 1.1pt), fill: none)
  draw.content(P(x, y), box(inset: 0pt, text(style: "italic", weight: "bold", size: 15pt, fill: c-ink, ch)))
}

// ---------------------------------------------------------------------
// 数据（t / min，c / mol L⁻¹）—— 由原图逐点读取的散点与拟合曲线
// (a) 面板：蓝菱形 10~100 每 10 min、其后每 20 min；灰方块 3/6/10 后每 10、20 min；
//     黄三角自 20 min 起每 10 min，其后每 20 min。曲线为原图平滑趋势线。
#let a-blue-pts = ((10, 1.06), (20, 1.84), (30, 2.34), (40, 2.66), (50, 2.92), (60, 3.19), (70, 3.43), (80, 3.60), (90, 3.79), (100, 3.95), (120, 4.18), (140, 4.28), (160, 4.46), (180, 4.65), (200, 4.72), (220, 4.78), (240, 4.85))
#let a-gray-pts = ((3, 0.18), (6, 0.48), (10, 0.79), (20, 1.45), (30, 1.88), (40, 2.23), (50, 2.54), (60, 2.83), (70, 2.59), (80, 3.12), (100, 3.29), (120, 3.46), (140, 3.58), (160, 3.72), (180, 3.77), (200, 3.79), (220, 3.81), (240, 3.90))
#let a-yellow-pts = ((20, 1.11), (30, 1.50), (40, 1.69), (50, 1.85), (60, 2.10), (70, 2.26), (80, 2.31), (90, 2.55), (100, 2.49), (120, 2.53), (140, 2.62), (160, 2.89), (180, 2.95), (200, 2.95), (220, 3.05), (240, 3.35))
#let a-blue-curve = ((0, 0.10), (10, 1.02), (20, 1.84), (30, 2.34), (40, 2.68), (50, 2.92), (60, 3.16), (70, 3.38), (80, 3.57), (90, 3.78), (100, 3.96), (120, 4.20), (140, 4.37), (160, 4.55), (180, 4.72), (200, 4.86), (220, 5.00), (240, 5.12))
#let a-gray-curve = ((0, 0.05), (5, 0.32), (10, 0.68), (15, 1.02), (20, 1.34), (30, 1.82), (40, 2.19), (50, 2.46), (60, 2.66), (70, 2.82), (80, 2.99), (90, 3.12), (100, 3.25), (120, 3.45), (140, 3.59), (160, 3.72), (180, 3.79), (200, 3.83), (220, 3.86), (240, 3.90))
#let a-yellow-curve = ((0, 0.03), (10, 0.55), (20, 0.98), (30, 1.38), (40, 1.65), (50, 1.88), (60, 2.06), (80, 2.34), (100, 2.60), (120, 2.82), (140, 2.96), (160, 3.10), (180, 3.22), (200, 3.30), (220, 3.35), (240, 3.39))

// (b) 面板：散点 0~0.5 范围；曲线自 0 升至 2.2、1.3、0.47 附近
#let b-blue-pts = ((4, 0.09), (10, 0.31), (16, 0.59), (28, 0.81), (42, 1.13), (50, 0.98), (57, 1.30), (76, 1.47), (95, 1.57), (110, 1.71), (120, 1.81), (140, 1.86), (160, 1.94), (180, 2.05), (200, 1.99), (220, 2.07), (240, 2.09))
#let b-gray-pts = ((10, 0.17), (20, 0.31), (40, 0.50), (60, 0.67), (80, 0.83), (100, 0.91), (120, 1.02), (140, 1.06), (160, 1.10), (180, 1.14), (200, 1.22), (220, 1.28), (240, 1.33))
#let b-yellow-pts = ((10, 0.05), (20, 0.06), (30, 0.08), (40, 0.07), (50, 0.13), (60, 0.12), (70, 0.18), (80, 0.15), (90, 0.22), (100, 0.15), (110, 0.26), (120, 0.18), (130, 0.30), (140, 0.21), (150, 0.34), (160, 0.24), (180, 0.25), (200, 0.28), (220, 0.30), (240, 0.31))
#let b-blue-curve = ((0, 0.05), (10, 0.30), (20, 0.57), (30, 0.80), (40, 1.03), (50, 1.18), (60, 1.30), (70, 1.40), (80, 1.50), (90, 1.56), (100, 1.62), (120, 1.78), (140, 1.86), (160, 1.94), (180, 2.03), (200, 2.08), (220, 2.13), (240, 2.19))
#let b-gray-curve = ((0, 0.05), (10, 0.20), (20, 0.33), (40, 0.57), (60, 0.72), (80, 0.83), (100, 0.93), (120, 1.03), (140, 1.10), (160, 1.15), (180, 1.20), (200, 1.24), (220, 1.28), (240, 1.31))
#let b-yellow-curve = ((0, 0.03), (20, 0.05), (40, 0.09), (60, 0.14), (80, 0.18), (100, 0.22), (120, 0.26), (140, 0.30), (160, 0.34), (180, 0.38), (200, 0.41), (220, 0.44), (240, 0.47))

#canvas({
  // 铺满整页的白色矩形，固定画布边界
  draw.rect(P(0, 0), P(1033, 434), fill: white, stroke: none)

  // ===================================================================
  // (a) 面板：x0 = 90，浓度满刻度 6
  // ===================================================================
  let xa = 90
  axes(xa, 6, 1)
  panel-label([a], 20, 28)
  // 拟合曲线（原图平滑趋势线）
  smooth-curve(a-yellow-curve, p => pt(xa, p.at(0), p.at(1), 6), c-yellow)
  smooth-curve(a-gray-curve, p => pt(xa, p.at(0), p.at(1), 6), c-gray)
  smooth-curve(a-blue-curve, p => pt(xa, p.at(0), p.at(1), 6), c-blue)
  // 散点
  for p in a-yellow-pts { triangle(pt(xa, p.at(0), p.at(1), 6), c-yellow) }
  for p in a-gray-pts { square(pt(xa, p.at(0), p.at(1), 6), c-gray) }
  for p in a-blue-pts { diamond(pt(xa, p.at(0), p.at(1), 6), c-blue) }

  // ===================================================================
  // (b) 面板：x0 = 619，浓度满刻度 3
  // ===================================================================
  let xb = 619
  axes(xb, 3, 1)
  panel-label([b], 548, 28)
  smooth-curve(b-yellow-curve, p => pt(xb, p.at(0), p.at(1), 3), c-yellow)
  smooth-curve(b-gray-curve, p => pt(xb, p.at(0), p.at(1), 3), c-gray)
  smooth-curve(b-blue-curve, p => pt(xb, p.at(0), p.at(1), 3), c-blue)
  for p in b-yellow-pts { triangle(pt(xb, p.at(0), p.at(1), 3), c-yellow) }
  for p in b-gray-pts { square(pt(xb, p.at(0), p.at(1), 3), c-gray) }
  for p in b-blue-pts { diamond(pt(xb, p.at(0), p.at(1), 3), c-blue) }
})
