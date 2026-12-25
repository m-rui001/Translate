// =====================================================================
// 图 6.4  过程挖掘 vs 预测式过程挖掘（两阶段对比图）
// 原图：fig_6_4.png（880×594 px）。上下两块浅灰蓝底板，每块四个阶段，
// 图标（表格、人物+屏幕、过程模型 / ML 树、洞察人群）用 CeTZ 基本图形示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 880
#let H = 594
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let bg = rgb("#e9eef4")
#let blue = rgb("#3477b8")

#canvas({
  draw.rect(P(0, 0), P(880, 594), fill: white, stroke: none)
  // 两块底板
  draw.rect(P(8, 8), P(872, 276), fill: bg, stroke: none)
  draw.rect(P(8, 300), P(872, 586), fill: bg, stroke: none)
  // 箭头（右侧细箭头）
  let arrow(x, y) = draw.line(P(x, y), P(x + 74, y), stroke: 0.9pt + luma(80), mark: (end: ">", fill: luma(80), scale: 0.4))
  // 表格图标：3 个叠放的圆角小矩形 + 网格
  let table-icon(cx, cy, s: 1) = {
    for k in (2, 1, 0) {
      let ox = cx - 38 * s + k * 10 * s
      let oy = cy - 26 * s + k * 8 * s
      draw.rect(P(ox, oy), P(ox + 58 * s, oy + 48 * s), fill: if k == 0 { white } else { rgb("#dfe6ee") }, stroke: 1.2pt + black, radius: 2pt)
      for r in range(1, 5) {
        draw.line(P(ox + 4, oy + r * 9 * s), P(ox + 54 * s, oy + r * 9 * s), stroke: 0.5pt + black)
      }
      draw.line(P(ox + 18 * s, oy + 4), P(ox + 18 * s, oy + 44 * s), stroke: 0.5pt + black)
    }
  }
  // 人物 + 笔记本电脑
  let person(cx, cy, s: 1) = {
    draw.circle(P(cx - 6 * s, cy - 26 * s), radius: 13 * s * u, fill: black, stroke: none)
    draw.line(P(cx - 34 * s, cy + 8 * s), P(cx - 20 * s, cy - 10 * s), P(cx + 4 * s, cy - 10 * s), P(cx + 14 * s, cy + 8 * s), close: true, fill: black, stroke: none)
    draw.line(P(cx - 4 * s, cy + 8 * s), P(cx + 36 * s, cy + 8 * s), P(cx + 20 * s, cy - 14 * s), P(cx - 4 * s, cy - 14 * s), close: true, fill: white, stroke: 1.5pt + black)
    draw.line(P(cx - 12 * s, cy + 14 * s), P(cx + 44 * s, cy + 14 * s), stroke: 2pt + black)
  }
  // 过程模型图标：菱形 + 圆 → 箭头 → 圆 + 方块
  let process-icon(cx, cy, s: 1) = {
    draw.line(P(cx - 30 * s, cy - 20 * s), P(cx - 12 * s, cy - 20 * s), P(cx - 12 * s, cy - 2 * s), P(cx - 30 * s, cy - 2 * s), close: true, fill: black, stroke: none)
    draw.circle(P(cx + 10 * s, cy - 12 * s), radius: 9 * s * u, fill: black, stroke: none)
    draw.line(P(cx + 2 * s, cy - 12 * s), P(cx - 14 * s, cy - 12 * s), stroke: 1.6pt + black, mark: (end: ">", fill: black, scale: 0.5))
    draw.line(P(cx - 21 * s, cy - 2 * s), P(cx - 21 * s, cy + 18 * s), stroke: 1.6pt + black, mark: (end: ">", fill: black, scale: 0.5))
    draw.circle(P(cx - 21 * s, cy + 28 * s), radius: 9 * s * u, fill: black, stroke: none)
    draw.line(P(cx - 10 * s, cy + 28 * s), P(cx + 12 * s, cy + 28 * s), stroke: 1.6pt + black, mark: (end: ">", fill: black, scale: 0.5))
    draw.rect(P(cx + 20 * s, cy + 14 * s), P(cx + 42 * s, cy + 36 * s), fill: black, stroke: none)
  }
  // ML 树（蓝点二叉树）
  let tree-icon(cx, cy, s: 1) = {
    let pts = ((0, -38), (-30, -6), (30, -6), (-54, 30), (-18, 30), (18, 30), (54, 30))
    let edges = ((0, 1), (0, 2), (1, 3), (1, 4), (2, 5), (2, 6))
    for e in edges {
      let a = pts.at(e.at(0)); let b = pts.at(e.at(1))
      draw.line(P(cx + a.at(0) * s, cy + a.at(1) * s), P(cx + b.at(0) * s, cy + b.at(1) * s), stroke: 1.1pt + blue)
    }
    for p in pts {
      draw.circle(P(cx + p.at(0) * s, cy + p.at(1) * s), radius: 10 * s * u, fill: blue, stroke: none)
    }
  }
  // 洞察人群 + 灯泡
  let insight-icon(cx, cy, s: 1) = {
    // 三个人头与肩
    for dx in (-30, 0, 30) {
      draw.circle(P(cx + dx * s, cy - 4 * s), radius: 11 * s * u, fill: black, stroke: none)
      draw.line(P(cx + dx * s - 18 * s, cy + 24 * s), P(cx + dx * s - 12 * s, cy + 12 * s), P(cx + dx * s + 12 * s, cy + 12 * s), P(cx + dx * s + 18 * s, cy + 24 * s), close: true, fill: black, stroke: none)
    }
    // 中央灯泡（白底黑边）
    draw.circle(P(cx, cy - 44 * s), radius: 17 * s * u, fill: white, stroke: 1.6pt + black)
    draw.line(P(cx - 7 * s, cy - 28 * s), P(cx + 7 * s, cy - 28 * s), stroke: 1.6pt + black)
    draw.line(P(cx - 6 * s, cy - 34 * s), P(cx + 6 * s, cy - 34 * s), stroke: 1.2pt + black)
    draw.line(P(cx, cy - 56 * s), P(cx - 4 * s, cy - 46 * s), stroke: 1.4pt + black)
    draw.line(P(cx, cy - 56 * s), P(cx + 4 * s, cy - 46 * s), stroke: 1.4pt + black)
  }
  // 上排
  draw.content(P(440, 32), text(size: 13pt)[过程挖掘], anchor: "center")
  table-icon(95, 132, s: 1.15)
  person(300, 142, s: 1.2)
  process-icon(532, 132, s: 1.1)
  insight-icon(770, 140, s: 1.0)
  arrow(178, 138); arrow(390, 138); arrow(622, 138)
  draw.content(P(108, 208), text(size: 8.5pt)[Eventlog], anchor: "center")
  draw.content(P(108, 224), text(size: 8.5pt)[finished cases], anchor: "center")
  draw.content(P(300, 208), text(size: 8.5pt)[过程挖掘], anchor: "center")
  draw.content(P(548, 208), text(size: 8.5pt)[Process Modelling], anchor: "center")
  draw.content(P(548, 224), text(size: 8.5pt)[& Visualization], anchor: "center")
  draw.content(P(772, 208), text(size: 8.5pt)[洞见], anchor: "center")
  // 下排
  draw.content(P(440, 322), text(size: 13pt)[预测性过程挖掘], anchor: "center")
  table-icon(110, 434, s: 1.15)
  person(316, 444, s: 1.2)
  tree-icon(532, 442, s: 1.0)
  insight-icon(770, 452, s: 1.0)
  arrow(196, 440); arrow(404, 440); arrow(652, 440)
  draw.content(P(114, 512), text(size: 8.5pt)[Eventlog], anchor: "center")
  draw.content(P(114, 528), text(size: 8.5pt)[finished & unfinished], anchor: "center")
  draw.content(P(114, 544), text(size: 8.5pt)[cases], anchor: "center")
  draw.content(P(316, 512), text(size: 8.5pt)[Process Mining &], anchor: "center")
  draw.content(P(316, 528), text(size: 8.5pt)[Feature Engineering], anchor: "center")
  draw.content(P(532, 512), text(size: 8.5pt)[机器学习模型], anchor: "center")
  draw.content(P(772, 512), text(size: 8.5pt)[洞见], anchor: "center")
})
