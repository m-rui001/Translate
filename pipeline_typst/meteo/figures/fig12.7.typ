// =====================================================================
// 图 12.7 —— 结构化网格的三个例子（CeTZ 手工重绘）
// 原图：pipeline_typst/meteo/figures/fig12.7.png（1065×360 px）
//
// 从左到右：三维笛卡尔网格、三维直线网格（非均匀间距）、
// 二维曲线网格（极坐标扇形网格，注意“极点问题”）。
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1065
#let H = 360
#let u = 13.4 / W
#set page(width: 13.4cm + 1pt, height: H * u * 1cm + 1pt, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#1a1a1a")

// 立方体网格：front 面左上 (x0,y0) 宽 w 高 h，斜偏移 (dx,dy)，
// xs/ys/zs 给出三个方向的内部网格线比例
#let cubegrid(x0, y0, w, h, dx, dy, xs, ys, zs) = {
  // 前面
  draw.line(P(x0, y0), P(x0 + w, y0), P(x0 + w, y0 + h), P(x0, y0 + h), close: true, stroke: 1.6pt + c-ink)
  // 顶面
  draw.line(P(x0, y0), P(x0 + dx, y0 - dy), P(x0 + w + dx, y0 - dy), P(x0 + w, y0), close: true, stroke: 1.6pt + c-ink)
  // 右面
  draw.line(P(x0 + w, y0), P(x0 + w + dx, y0 - dy), P(x0 + w + dx, y0 + h - dy), P(x0 + w, y0 + h), close: true, stroke: 1.6pt + c-ink)
  // 前面竖线
  for f in xs {
    let x = x0 + w * f
    draw.line(P(x, y0), P(x, y0 + h), stroke: 1.3pt + c-ink)
  }
  // 前面横线
  for f in ys {
    let y = y0 + h * f
    draw.line(P(x0, y), P(x0 + w, y), stroke: 1.3pt + c-ink)
  }
  // 顶面：纵向（深度）线
  for f in xs {
    draw.line(P(x0 + w * f, y0), P(x0 + w * f + dx, y0 - dy), stroke: 1.3pt + c-ink)
    draw.line(P(x0 + w * f, y0), P(x0 + w * f, y0 + 0), stroke: 1.3pt + c-ink)
  }
  // 顶面：横向分格线（沿 x 方向）
  for f in zs {
    draw.line(P(x0 + dx * f, y0 - dy * f), P(x0 + w + dx * f, y0 - dy * f), stroke: 1.3pt + c-ink)
  }
  // 右面：竖向（深度）线
  for f in zs {
    draw.line(P(x0 + w, y0 + h * 0 + 0), P(x0 + w + dx * f, y0 - dy * f), stroke: 1.3pt + c-ink)
  }
  // 右面：水平分格线
  for f in ys {
    let y = y0 + h * f
    draw.line(P(x0 + w, y), P(x0 + w + dx, y - dy), stroke: 1.3pt + c-ink)
  }
  // 右面：深度方向竖线
  for f in zs.slice(1) {
    let ax = x0 + w + dx * f
    let ay = y0 - dy * f
    draw.line(P(ax, ay), P(ax, ay + h), stroke: 1.3pt + c-ink)
  }
}

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 左：均匀三维笛卡尔网格 ----
  cubegrid(20, 130, 194, 200, 58, 100, (1/3, 2/3), (1/3, 2/3), (1/3, 2/3))

  // ---- 中：非均匀三维直线网格 ----
  cubegrid(315, 130, 195, 200, 58, 100, (0.16, 0.33, 0.5, 0.72), (0.18, 0.36, 0.55, 0.75), (0.15, 0.33, 0.5, 0.68, 0.85))

  // ---- 右：二维极坐标（曲线）网格 ----
  let cx = 860
  let cy = 15
  let r0 = 170
  let r1 = 310
  // 外圆弧与两条内圆弧
  for r in (r0, 230, 270, r1) {
    let pts = ()
    for i in range(0, 61) {
      let a = (50 + 80 * i / 60) * calc.pi / 180
      pts.push(P(cx + r * calc.cos(a), cy + r * calc.sin(a)))
    }
    draw.line(..pts, stroke: 1.6pt + c-ink)
  }
  // 径向线（5 个扇区）
  for k in range(0, 7) {
    let a = (50 + 80 * k / 6) * calc.pi / 180
    draw.line(P(cx, cy), P(cx + r1 * calc.cos(a), cy + r1 * calc.sin(a)), stroke: 1.6pt + c-ink)
  }
})
