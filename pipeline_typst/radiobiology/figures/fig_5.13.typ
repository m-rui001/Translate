// =====================================================================
// 图 5.13 —— 剂量率对细胞存活曲线形状的影响（半对数坐标）
// 原图：fig_5.13.png（1247×421 px），(a)(b) 两个面板：Effect vs Dose (Gy)
// 纯 CeTZ 手绘：坐标轴、刻度、五条不同剂量率曲线与数据点、图例箭头。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1247
#let H = 421
#let wcm = 18
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 7pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 颜色定义（与原图区分）
#let c-black = rgb("#111111")
#let c-red = rgb("#cf2b3d")
#let c-purple = rgb("#6f58a6")
#let c-teal = rgb("#2f9b83")
#let c-cyan = rgb("#6cc6e8")

// 数据：剂量 (Gy) 与对应效应值
#let black-a = ((0,1),(1,0.84),(2,0.70),(3,0.59),(4,0.50),(5,0.42),(6,0.36),(7,0.30),(8,0.25),(9,0.21),(10,0.17))
#let purple-a = ((0,1),(1,0.85),(2,0.70),(3,0.56),(4,0.44),(5,0.35),(6,0.27),(7,0.21),(8,0.16),(9,0.12),(10,0.09))
#let teal-a = ((0,1),(1,0.84),(2,0.67),(3,0.52),(4,0.40),(5,0.30),(6,0.22),(7,0.16),(8,0.11),(9,0.078),(10,0.056))
#let cyan-a = ((0,1),(1,0.83),(2,0.65),(3,0.49),(4,0.36),(5,0.26),(6,0.19),(7,0.13),(8,0.088),(9,0.062),(10,0.044))
#let red-a = ((0,1),(1,0.86),(2,0.71),(3,0.53),(4,0.37),(5,0.25),(6,0.16),(7,0.10),(8,0.059),(9,0.033),(10,0.011))
#let black-b = ((0,1),(1,0.93),(2,0.87),(3,0.80),(4,0.74),(5,0.68),(6,0.62),(7,0.56),(8,0.49),(9,0.42),(10,0.34))
#let red-b = ((0,1),(1,0.86),(2,0.72),(3,0.59),(4,0.47),(5,0.37),(6,0.28),(7,0.21),(8,0.15),(9,0.10),(10,0.065))
#let teal-b = ((0,1),(1,0.82),(2,0.64),(3,0.48),(4,0.35),(5,0.25),(6,0.17),(7,0.115),(8,0.074),(9,0.047),(10,0.030))
#let cyan-b = ((0,1),(1,0.79),(2,0.58),(3,0.40),(4,0.26),(5,0.16),(6,0.092),(7,0.050),(8,0.026),(9,0.013),(10,0.0068))
#let purple-b = ((0,1),(1,0.84),(2,0.68),(3,0.36),(4,0.167),(5,0.063),(6,0.021),(7,0.0054),(8,0.0012),(9,0.00023),(10,0.000035))

// 面板几何参数
#let panel-a = (x0: 82, x1: 574, y0: 28, y1: 356, ndec: 2)
#let panel-b = (x0: 731, x1: 1190, y0: 28, y1: 356, ndec: 6)

#let gx(g, d) = g.x0 + d * (g.x1 - g.x0) / 12
#let gy(g, v) = g.y1 - (calc.log(v, base: 10) + g.ndec) / g.ndec * (g.y1 - g.y0)

// 绘制曲线（点列折线，支持虚线样式）
#let curve(g, pts, color, dash: none, thick: 1.4pt) = {
  for i in range(pts.len() - 1) {
    let (d1, v1) = pts.at(i)
    let (d2, v2) = pts.at(i + 1)
    draw.line(P(gx(g, d1), gy(g, v1)), P(gx(g, d2), gy(g, v2)),
      stroke: (paint: color, thickness: thick, dash: dash))
  }
}

// 数据点符号
#let markers(g, pts, color, kind: "square", size: 3.1) = {
  for (d, v) in pts {
    let (x, y) = P(gx(g, d), gy(g, v))
    if kind == "square" {
      draw.rect((x - size * u, y + size * u), (x + size * u, y - size * u), fill: color, stroke: none)
    } else if kind == "circle" {
      draw.circle((x, y), radius: size * u, fill: color, stroke: none)
    } else if kind == "diamond" {
      draw.line((x - size * u, y), (x, y + size * u), (x + size * u, y), (x, y - size * u), close: true, fill: color, stroke: none)
    }
  }
}

#let axes(g) = {
  draw.line(P(g.x0, g.y0), P(g.x0, g.y1), stroke: 0.9pt)
  draw.line(P(g.x0, g.y1), P(g.x1, g.y1), stroke: 0.9pt)
  // x 轴刻度 0..12
  for d in range(0, 13, step: 2) {
    let x = gx(g, d)
    draw.line(P(x, g.y1), P(x, g.y1 - 6), stroke: 0.8pt)
    T(x, g.y1 + 22, str(d), size: 7.5pt)
  }
  for d in range(0, 13) {
    let x = gx(g, d)
    draw.line(P(x, g.y1), P(x, g.y1 - 3), stroke: 0.6pt)
  }
  // y 轴主刻度（每十倍）
  for k in range(0, g.ndec + 1) {
    let y = g.y0 + k * (g.y1 - g.y0) / g.ndec
    let lab = if k == 0 { "1" } else { "0." + "0" * (k - 1) + "1" }
    draw.line(P(g.x0, y), P(g.x0 + 6, y), stroke: 0.8pt)
    T(g.x0 - 10, y, lab, size: 7.5pt, anchor: "east")
  }
  // y 轴次刻度（对数分布）
  for k in range(0, g.ndec) {
    for m in (2, 3, 4, 5, 6, 7, 8, 9) {
      let y = g.y0 + (k + 1 - calc.log(m, base: 10)) * (g.y1 - g.y0) / g.ndec
      draw.line(P(g.x0, y), P(g.x0 + 3, y), stroke: 0.5pt)
    }
  }
  T((g.x0 + g.x1) / 2, g.y1 + 50, [剂量 (Gy)], size: 8.5pt)
  draw.content(P(g.x0 - 48, (g.y0 + g.y1) / 2), text(size: 8.5pt, rotate(-90deg, reflow: true)[效应]), anchor: "center")
}

#context canvas({
  // 白色底板固定 bbox
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 面板 a ----------
  T(20, 34, [*a*], size: 11pt, weight: "bold", anchor: "west")
  axes(panel-a)
  curve(panel-a, purple-a, c-purple, dash: (3pt, 2.5pt))
  curve(panel-a, teal-a, c-teal, dash: (3pt, 2.5pt))
  curve(panel-a, cyan-a, c-cyan, dash: (3pt, 2.5pt))
  curve(panel-a, red-a, c-red)
  curve(panel-a, black-a, c-black)
  markers(panel-a, red-a, c-red, kind: "circle")
  markers(panel-a, black-a, c-black, kind: "square")
  // 箭头 Decreasing Dose Rate
  draw.line(P(540, 318), P(540, 176), stroke: 0.9pt)
  draw.line(P(540, 176), P(534, 190), stroke: 0.9pt)
  draw.line(P(540, 176), P(546, 190), stroke: 0.9pt)
  T(604, 158, [降低], size: 7pt, anchor: "center")
  T(604, 176, [剂量率], size: 7pt, anchor: "center")

  // ---------- 面板 b ----------
  T(668, 34, [*b*], size: 11pt, weight: "bold", anchor: "west")
  axes(panel-b)
  curve(panel-b, red-b, c-red, dash: (3pt, 2.5pt))
  curve(panel-b, teal-b, c-teal, dash: (3pt, 2.5pt))
  curve(panel-b, cyan-b, c-cyan, dash: (3pt, 2.5pt))
  curve(panel-b, purple-b, c-purple)
  curve(panel-b, black-b, c-black)
  markers(panel-b, purple-b, c-purple, kind: "diamond", size: 3.3)
  markers(panel-b, black-b, c-black, kind: "square")
  // 箭头 Decreasing Dose Rate
  draw.line(P(1158, 310), P(1158, 152), stroke: 0.9pt)
  draw.line(P(1158, 152), P(1152, 166), stroke: 0.9pt)
  draw.line(P(1158, 152), P(1164, 166), stroke: 0.9pt)
  T(1168, 136, [降低], size: 7pt, anchor: "west")
  T(1168, 154, [剂量率], size: 7pt, anchor: "west")
})
