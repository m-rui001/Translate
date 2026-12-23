// =====================================================================
// 图 4.36 —— 反应时间与产物含量（wt%）的散点关系图（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_36.png（913×529 px）
//
// 绘制约定：
//   * 坐标直接沿用原图像素值（左上原点，y 向下），由 P(x, y) 换算为 cm；
//   * 绘图区边框、主/次刻度、加粗的无衬线轴标签均按原图还原；
//   * 8 个数据点由原图逐点量取（灰色填充 + 深色描边）；
//   * 不含图例、拟合线（原图亦无）。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：14 cm 宽，按原图比例 913 : 529
#let W = 14
#let u = W / 913
#set page(width: W * 1cm, height: 529 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 调色板（取自原图）
#let c-ink = rgb("#1A1A1A") // 轴线、文字
#let c-dot = rgb("#6D6E70") // 数据点填充（中灰）
#let c-edge = rgb("#3A3A3A") // 数据点描边（深灰）

// ---------------------------------------------------------------------
// 绘图区几何（原图像素，逐项量取）
// ---------------------------------------------------------------------
#let x0 = 96.5 // 纵轴（t = 0）
#let x1 = 899  // 右边框（t = 95）
#let y0 = 438.5 // 横轴（wt = 0）
#let y1 = 21.5 // 上边框（wt = 25）
#let t-scale = (856.5 - 96.5) / 90 // 每 1 h 对应像素 = 8.444
#let w-scale = (438.5 - 21.5) / 25 // 每 1 wt% 对应像素 = 16.68

// 数据坐标 → 像素坐标
#let px(t) = x0 + t * t-scale
#let py(w) = y0 - w * w-scale

// 图表用文字样式
#let tick-text(body) = text(size: 8.6pt, fill: c-ink, body)
#let axis-text(body) = text(size: 9.8pt, weight: "bold", fill: c-ink, body)

#canvas({
  // 白色背景，固定画布边界
  draw.rect(P(0, 0), P(913, 529), fill: white, stroke: none)

  // 轴线与四周边框（原图为封闭矩形框）
  draw.rect((P(x0, y1)), (P(x1, y0)), stroke: stroke(paint: c-ink, thickness: 1pt))

  // ---------------- X 轴刻度 ----------------
  // 主刻度：0,10,…,90，刻度线向下（朝图外）长约 7 px
  for t in range(0, 91, step: 10) {
    let x = px(t)
    draw.line(P(x, y0), P(x, y0 + 7), stroke: stroke(paint: c-ink, thickness: 1pt))
    draw.content(P(x, y0 + 26), tick-text[#t], anchor: "center")
  }
  // 次刻度：每 5 h，长 4 px
  for t in range(5, 95, step: 10) {
    let x = px(t)
    draw.line(P(x, y0), P(x, y0 + 4), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  }

  // ---------------- Y 轴刻度 ----------------
  // 主刻度：0,5,…,25，刻度线向左长 7 px
  for w in range(0, 26, step: 5) {
    let y = py(w)
    draw.line(P(x0, y), P(x0 - 7, y), stroke: stroke(paint: c-ink, thickness: 1pt))
    draw.content(P(x0 - 16, y), tick-text[#w], anchor: "east")
  }
  // 次刻度：每 1 wt%，长 4 px
  for w in range(1, 25) {
    if calc.rem(w, 5) != 0 {
      let y = py(w)
      draw.line(P(x0, y), P(x0 - 4, y), stroke: stroke(paint: c-ink, thickness: 0.9pt))
    }
  }

  // ---------------- 轴标题 ----------------
  // X 轴：「t [h]」，居中于刻度数字下方
  draw.content(P((x0 + x1) / 2, 514), axis-text[t [h]], anchor: "center")
  // Y 轴：「wt [%]」，竖排（逆时针旋转 90°），居中于纵轴左侧
  draw.content(
    P(20, (y0 + y1) / 2),
    rotate(-90deg, reflow: true, axis-text[wt [%]]),
    anchor: "center",
  )

  // ---------------- 数据点 ----------------
  // (时间 t / h, 产物含量 wt / %)，由原图像素中心反算
  let data = (
    (8.1, 0.99),
    (16.0, 2.59),
    (27.1, 4.65),
    (51.1, 9.99),
    (63.9, 12.70),
    (74.9, 13.81),
    (87.7, 17.37),
    (92.9, 21.28),
  )
  for (t, w) in data {
    draw.circle(
      P(px(t), py(w)),
      radius: 6.6 * u, // 原图点直径约 13 px
      fill: c-dot,
      stroke: stroke(paint: c-edge, thickness: 0.9pt),
    )
  }
})
