// =====================================================================
// 图 4.82 —— 不同条件下的 1-十二烯氢甲酰化反应动力学曲线（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_82.png（946×887 px）
//
// 画面：三个双段坐标面板 + 右下角图例
//   * 上/下双段分别显示主产物/原料（0~3 mol L⁻¹）与副产物（0~0.2 或 0~2）；
//   * 面板标题：T=95°C、L:M=2、γ=4%；
//   * 五条曲线：1-dodecene（黑）、iso-dodecene（灰）、iso-tridecanal（蓝）、
//     dodecane（黄）、tridecanal（红）。
// 坐标沿用原图像素值（左上原点，y 向下），由 P(x, y) 统一换算。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 16cm
#let u = W / 946
#set page(width: W, height: 887 * u, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11.5pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（取自原图）
// ---------------------------------------------------------------------
#let ink = rgb("#221F20") // 1-dodecene 与文字
#let c-gray = rgb("#939597") // iso-dodecene
#let c-blue = rgb("#0EAEE5") // iso-tridecanal
#let c-yellow = rgb("#FDBD29") // dodecane
#let c-red = rgb("#ED1C24") // tridecanal
#let gridc = rgb("#BFBFBF") // 网格线

#let grid-st = stroke(paint: gridc, thickness: 0.6pt)
#let frame-st = stroke(paint: ink, thickness: 1.1pt)
#let t-tick(body) = text(size: 11.5pt, fill: ink, body)
#let t-title(body) = text(size: 12pt, fill: ink, body)
#let t-axis(body) = text(size: 12.5pt, fill: ink, body)

// ---------------------------------------------------------------------
// 单条数据序列：折线 + 方形/圆形数据点
//   pts : ((t, v), ...)，t 为反应时间（h），v 为浓度
//   fx, fy : 数据坐标 → 像素坐标的映射函数
// ---------------------------------------------------------------------
#let series(pts, fx, fy, color, mark: "square") = {
  let pp = pts.map(p => (fx(p.at(0)), fy(p.at(1))))
  draw.line(..pp.map(p => P(p.at(0), p.at(1))), stroke: stroke(paint: color, thickness: 1.5pt))
  for p in pp {
    if mark == "square" {
      let s = 2.6
      draw.rect(P(p.at(0) - s, p.at(1) - s), P(p.at(0) + s, p.at(1) + s), fill: color, stroke: none)
    } else {
      draw.circle(P(p.at(0), p.at(1)), radius: 3.0 * u, fill: color, stroke: none)
    }
  }
}

// ---------------------------------------------------------------------
// 面板：绘制上下两段坐标框、网格、刻度与标题
//   x0/x1       : 面板左右边界像素
//   yu0/yu1     : 上段 y 边界（0 在下，vmax 在上）
//   yl0/yl1     : 下段 y 边界
//   vmax-u      : 上段最大浓度（3）
//   vmax-l      : 下段最大浓度（0.2 或 2）
//   top         : 上段顶部 y 像素
// ---------------------------------------------------------------------
#let panel-boxes(x0, x1, yu-top, yu-bot, yl-top, yl-bot, vmax-l, ytick-l, title, title-x) = {
  // 网格：横向（上段 0..3 每 1；下段按给定刻度），纵向 t=1,2,3
  for v in (1, 2) {
    let y = yu-bot - (yu-bot - yu-top) * v / 3
    draw.line(P(x0, y), P(x1, y), stroke: grid-st)
  }
  for t in (1, 2, 3) {
    let x = x0 + (x1 - x0) * t / 4
    draw.line(P(x, yu-top), P(x, yu-bot), stroke: grid-st)
    draw.line(P(x, yl-top), P(x, yl-bot), stroke: grid-st)
  }
  for v in ytick-l {
    let y = yl-bot - (yl-bot - yl-top) * v / vmax-l
    draw.line(P(x0, y), P(x1, y), stroke: grid-st)
  }
  // 外框
  draw.rect(P(x0, yu-top), P(x1, yu-bot), fill: none, stroke: frame-st)
  draw.rect(P(x0, yl-top), P(x1, yl-bot), fill: none, stroke: frame-st)
  // 上段 y 轴刻度 0,1,2,3
  for v in (0, 1, 2, 3) {
    let y = yu-bot - (yu-bot - yu-top) * v / 3
    draw.content(P(x0 - 8, y), t-tick[#v], anchor: "east")
  }
  // 下段 y 轴刻度
  for v in ytick-l {
    let y = yl-bot - (yl-bot - yl-top) * v / vmax-l
    let s = if v == 0 { "0" } else { str(v) }
    draw.content(P(x0 - 8, y), t-tick(s), anchor: "east")
  }
  // 下段 x 轴刻度 0,1,2,3,4
  for t in (0, 1, 2, 3, 4) {
    let x = x0 + (x1 - x0) * t / 4
    draw.content(P(x, yl-bot + 17), t-tick[#t], anchor: "center")
  }
  // 标题圆角框
  draw.rect(
    P(title-x - 60, yu-top - 50), P(title-x + 62, yu-top - 18),
    fill: white, stroke: frame-st, radius: 8 * u,
  )
  draw.content(P(title-x, yu-top - 34), t-title(title), anchor: "center")
}

#canvas({
  // 铺满整页的白色底板，固定画布边界
  draw.rect((0cm, 0cm), (W, -887 * u), fill: white, stroke: none)

  // =================================================================
  // 面板 1（左上）：T=95°C
  // =================================================================
  panel-boxes(100, 442, 66, 193, 222, 349, 0.2, (0, 0.1, 0.2), [T=95°C], 265)
  // 坐标映射
  let fx1(t) = 100 + (442 - 100) * t / 4
  let fyu1(v) = 193 - (193 - 66) * v / 3
  let fyl1(v) = 349 - (349 - 222) * v / 0.2
  // 上段：1-dodecene（黑方块）与 tridecanal（红圆点）
  series(((0, 2.35), (0.5, 2.25), (1, 2.10), (1.5, 2.0), (2, 1.95), (3, 1.78), (4, 1.72)), fx1, fyu1, ink, mark: "square")
  series(((0, 0.08), (0.5, 0.12), (1, 0.20), (1.5, 0.32), (2, 0.42), (3, 0.55), (4, 0.68)), fx1, fyu1, c-red, mark: "circle")
  // 下段：iso-dodecene（灰方块）、dodecane（黄圆点）、iso-tridecanal（蓝方块）
  series(((0, 0.12), (0.5, 0.122), (1, 0.128), (1.5, 0.137), (2, 0.145), (3, 0.150), (4, 0.160)), fx1, fyl1, c-gray, mark: "square")
  series(((0, 0.010), (0.5, 0.012), (1, 0.015), (1.5, 0.018), (2, 0.020), (3, 0.022), (4, 0.025)), fx1, fyl1, c-yellow, mark: "circle")
  series(((0, 0.003), (0.5, 0.004), (1, 0.005), (1.5, 0.006), (2, 0.007), (3, 0.008), (4, 0.009)), fx1, fyl1, c-blue, mark: "square")
  // 轴标题
  draw.content(P(24, 206), t-axis[Concentration [mol L#super[−1]]], anchor: "center", angle: 90deg)
  draw.content(P(271, 399), t-axis[Reaction time [h]], anchor: "center")

  // =================================================================
  // 面板 2（右上）：L:M=2
  // =================================================================
  panel-boxes(585, 926, 66, 193, 222, 349, 2, (0, 1, 2), [L:M=2], 755)
  let fx2(t) = 585 + (926 - 585) * t / 4
  let fyu2(v) = 193 - (193 - 66) * v / 3
  let fyl2(v) = 349 - (349 - 222) * v / 2
  // 上段
  series(((0, 2.25), (1, 1.65), (2, 1.05), (3, 0.72), (4, 0.35)), fx2, fyu2, ink, mark: "square")
  series(((0, 0.08), (1, 0.35), (2, 0.52), (3, 0.68), (4, 0.78)), fx2, fyu2, c-red, mark: "circle")
  // 下段
  series(((0, 0.08), (1, 0.55), (2, 0.85), (3, 1.15), (4, 1.30)), fx2, fyl2, c-gray, mark: "square")
  series(((0, 0.02), (1, 0.02), (2, 0.03), (3, 0.04), (4, 0.06)), fx2, fyl2, c-yellow, mark: "circle")
  series(((0, 0.01), (1, 0.015), (2, 0.03), (3, 0.05), (4, 0.07)), fx2, fyl2, c-blue, mark: "square")
  // 轴标题
  draw.content(P(509, 206), t-axis[Concentration [mol L#super[−1]]], anchor: "center", angle: 90deg)
  draw.content(P(755, 399), t-axis[Reaction time [h]], anchor: "center")

  // =================================================================
  // 面板 3（左下）：γ=4%
  // =================================================================
  panel-boxes(100, 442, 512, 639, 668, 795, 0.2, (0, 0.1, 0.2), [γ=4%], 276)
  let fx3(t) = 100 + (442 - 100) * t / 4
  let fyu3(v) = 639 - (639 - 512) * v / 3
  let fyl3(v) = 795 - (795 - 668) * v / 0.2
  // 上段
  series(((0, 2.40), (1, 2.28), (2, 2.20), (3, 2.10), (4, 1.98)), fx3, fyu3, ink, mark: "square")
  series(((0, 0.10), (1, 0.18), (2, 0.27), (3, 0.35), (4, 0.42)), fx3, fyu3, c-red, mark: "circle")
  // 下段
  series(((0, 0.105), (1, 0.120), (2, 0.128), (3, 0.130), (4, 0.135)), fx3, fyl3, c-gray, mark: "square")
  series(((0, 0.010), (1, 0.016), (2, 0.020), (3, 0.021), (4, 0.022)), fx3, fyl3, c-yellow, mark: "circle")
  series(((0, 0.003), (1, 0.005), (2, 0.007), (3, 0.008), (4, 0.009)), fx3, fyl3, c-blue, mark: "square")
  // 轴标题
  draw.content(P(24, 653), t-axis[Concentration [mol L#super[−1]]], anchor: "center", angle: 90deg)
  draw.content(P(271, 845), t-axis[Reaction time [h]], anchor: "center")

  // =================================================================
  // 图例（右下）
  // =================================================================
  draw.rect(P(615, 551), P(901, 766), fill: white, stroke: frame-st, radius: 10 * u)
  let items = (
    ("1-dodecene", ink),
    ("iso-dodecene", c-gray),
    ("iso-tridecanal", c-blue),
    ("dodecane", c-yellow),
    ("tridecanal", c-red),
  )
  for (i, (name, col)) in items.enumerate() {
    let y = 584 + i * 37.5
    draw.line(P(633, y), P(685, y), stroke: stroke(paint: col, thickness: 1.8pt))
    draw.content(P(708, y), text(size: 12pt, fill: ink, name), anchor: "west")
  }
})
