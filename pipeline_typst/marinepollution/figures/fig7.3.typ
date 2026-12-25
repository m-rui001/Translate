// =====================================================================
// 图 7.3 —— 辛醇-水分配系数对数 (log Kow) 与组织吸收对数 (log K_B) 的典型关系
// 原图：figures/fig7.3.jpg（479×399 px，书内中文版）
// 淡蓝色绘图区 + 单条虚线峰形曲线（峰值位于 log Kow ≈ 6.7）。
// 全部用 CeTZ 手绘，坐标取原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12                        // 图宽（cm）
#let px-w = 479
#let px-h = 399
#let u = W / px-w
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let c-bg = rgb("#d7deee")         // 绘图区底色
#let c-curve = rgb("#4f6a85")      // 虚线曲线
#let c-axis = rgb("#111111")

// 数据坐标换算（绘图区 x: 2–10，y: 0–6）
#let xL = 55                        // 绘图区左边界
#let xR = 462                       // 绘图区右边界
#let yB = 331                        // 底边（y = 0）
#let yT = 10                         // 顶边（y ≈ 6）
#let X(v) = xL + (v - 2) / 8 * (xR - xL)
#let Y(v) = yB - v / 6 * (yB - yT)

#context canvas({
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)

  // ---------- 绘图区底色 ----------
  draw.rect(P(xL, yT), P(xR, yB), fill: c-bg, stroke: none)

  // ---------- 坐标轴 ----------
  draw.line(P(xL, yT), P(xL, yB), stroke: (paint: c-axis, thickness: 1.6pt))
  draw.line(P(xL, yB), P(xR + 4, yB), stroke: (paint: c-axis, thickness: 1.6pt))

  // y 轴刻度与标签 0–6
  for v in range(0, 7) {
    let yy = Y(v)
    draw.line(P(xL - 7, yy), P(xL, yy), stroke: (paint: c-axis, thickness: 1.4pt))
    draw.content(P(42, yy), anchor: "center", text(size: 9.5pt)[#v])
  }
  // x 轴刻度与标签 2–10
  for v in range(2, 11) {
    let xx = X(v)
    draw.line(P(xx, yB), P(xx, yB + 6), stroke: (paint: c-axis, thickness: 1.2pt))
    draw.content(P(xx, 355), anchor: "center", text(size: 9.5pt)[#v])
  }

  // ---------- 轴标题（保持书内中文版排版） ----------
  // 纵轴：旋转的 K_B 与“日志”（原图中文版将 log 译作“日志”）
  draw.content(P(20, 170), anchor: "center",
    text(size: 12pt, rotate(-90deg, reflow: true)[$K_("B")$]))
  draw.content(P(18, 275), anchor: "center", text(size: 10.5pt)[日志])
  draw.content(P(267, 384), anchor: "center", text(size: 11pt)[洛科])

  // ---------- 曲线（原图逐点量取的峰形虚线） ----------
  // 点为原图像素坐标：先升后降，峰顶约在 x=300、y=83
  let pts = (
    (82, 265), (92, 255), (108, 241), (116, 234), (124, 227), (132, 214),
    (140, 207), (148, 200), (156, 191), (164, 183), (172, 174), (180, 164),
    (190, 152), (200, 141), (212, 128), (220, 118), (228, 110), (236, 103),
    (244, 98), (252, 96), (264, 90), (276, 86), (284, 84), (292, 83),
    (308, 83), (316, 84), (324, 86), (332, 90), (344, 98), (356, 105),
    (368, 114), (380, 123), (392, 135), (404, 146), (416, 159), (428, 173),
    (438, 185), (448, 196),
  )
  for i in range(pts.len() - 1) {
    draw.line(P(pts.at(i).at(0), pts.at(i).at(1)), P(pts.at(i + 1).at(0), pts.at(i + 1).at(1)),
      stroke: (paint: c-curve, thickness: 1.9pt, dash: (5pt, 3pt)))
  }
})
