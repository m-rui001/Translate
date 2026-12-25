// 聚类分析概念图：数据矩阵、距离矩阵、系统树与排序图（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 10.7cm, height: 10cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 10.7 / 1060
#context canvas({
  bg(u, 1060, 991)
  draw.rect((0, 0), (10.7, -10.0), fill: rgb("#4F764F"), stroke: none)
  let green = rgb("#28B428"); let purple = rgb("#7B1FA2"); let blue = rgb("#6FA3C0")
  // 顶部标题
  txt(u, 262, 42, "X", size: 34pt, fill: green)
  txt(u, 420, 42, "birds", size: 26pt, fill: black)
  txt(u, 548, 42, "...", size: 26pt, fill: black)
  txt(u, 760, 42, "of a feather", size: 27pt, fill: black)
  // 花括号
  pl(u, ((28, 132), (40, 112), (80, 104), (200, 104), (256, 84), (312, 104), (430, 104), (460, 120)), stroke: 2pt + green)
  // 数据矩阵（绿色方块）
  draw.rect(P(u, 30, 132), P(u, 472, 514), fill: green, stroke: none)
  // X_ij 标记：i 行与 j 列
  ln(u, 30, 352, 225, 352, stroke: 2pt + black); ln(u, 225, 352, 225, 514, stroke: 2pt + black)
  dot(u, 225, 352, r: 5, fill: black)
  txt(u, 16, 352, "i", size: 32pt, fill: black)
  txt(u, 226, 548, "j", size: 32pt, fill: black)
  txt(u, 262, 300, "X", size: 38pt, fill: black)
  txt(u, 292, 340, "ij", size: 26pt, fill: black)
  // 距离矩阵 D（蓝色下三角）
  draw.line(..((660, 132), (660, 514), (1060, 514)).map(p => P(u, p.at(0), p.at(1))), close: true, fill: blue, stroke: none)
  txt(u, 910, 244, "D", size: 40pt, fill: rgb("#4A7FA5"))
  txt(u, 634, 352, "i", size: 32pt, fill: black)
  ln(u, 660, 352, 722, 352, stroke: 2pt + black); ln(u, 722, 352, 722, 514, stroke: 2pt + black)
  dot(u, 722, 352, r: 5, fill: black)
  txt(u, 722, 548, "k", size: 32pt, fill: black)
  txt(u, 748, 320, "d", size: 38pt, fill: black)
  txt(u, 778, 352, "ik", size: 26pt, fill: black)
  // 中间文字与红色箭头
  txt(u, 520, 622, "flock", size: 28pt, fill: black)
  txt(u, 706, 622, "together", size: 28pt, fill: black)
  let red = rgb("#F22B2B")
  arw(u, 548, 668, 390, 758, stroke: 4pt + red, fill: red, scale: 0.75)
  arw(u, 662, 672, 792, 772, stroke: 4pt + red, fill: red, scale: 0.75)
  // 左下：系统树（紫色）
  let ty = (732, 760, 792, 828, 860, 890, 920, 950, 978)
  let leaves = (732, 760, 792, 828, 860, 890, 920, 950, 978)
  for y in leaves { ln(u, 120, y, 332, y, stroke: 2.4pt + purple); dot(u, 340, y, r: 5, fill: black) }
  for (x, a, b) in ((300, 0, 1), (282, 2, 3), (264, 0, 3), (240, 4, 5), (230, 4, 5), (210, 0, 5), (196, 6, 7), (220, 7, 8), (180, 6, 8), (160, 0, 8), (120, 0, 8)) {
    let ya = leaves.at(a); let yb = leaves.at(b)
    ln(u, x, ya, x, yb, stroke: 2.4pt + purple); ln(u, x, ya, 332, ya, stroke: 2.4pt + purple)
  }
  ln(u, 4, 860, 120, 860, stroke: 2.4pt + purple)
  // 右下：PCA 平面与簇（紫色边）
  draw.line(..((590, 802), (860, 788), (1022, 962), (760, 920)).map(p => P(u, p.at(0), p.at(1))), close: true, fill: rgb("#E8E8E8"), stroke: 3.4pt + purple)
  pl(u, ((712, 890), (780, 858), (842, 866)), stroke: 2.4pt + purple)
  pl(u, ((780, 858), (820, 900)), stroke: 2.4pt + purple)
  for (px, py) in ((704, 842), (718, 858), (760, 890), (778, 874), (790, 838), (802, 846), (816, 878), (834, 900), (880, 918)) {
    dot(u, px, py, r: 5, fill: black)
  }
})
