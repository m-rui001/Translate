// =====================================================================
// 图 4.9 —— 水平基因转移在细菌基因家族扩张中的主导作用
// 原图：pipeline_typst/bacterialgenomes/figures/fig4.9.png（1424×944）
// 水平条形图：8 个细菌类群中由水平基因转移获得的扩张基因百分比。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1424
#set page(width: W * 1cm, height: 944 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let gray = rgb("#8c8c8c")
#let gridc = rgb("#bfbfbf")

// 绘图区（像素）：x 从 84% 到 100% 映射到 555..1412
#let x0 = 570
#let x1 = 1355
#let xv(v) = x0 + (v - 84) / 16 * (x1 - x0)

// 各类群名称与数值（按原图从上到下）
#let rows = (
  ("Bradyrhizobiaceae", 98.7, false),
  ("Pseudomonas", 97.45, true),
  ("Bacillus", 96.6, true),
  ("Enterobacteriaceae", 98.9, false),
  ("Sulfolobus", 96.8, true),
  ("Neisseria", 88.85, true),
  ("Streptococcus", 98.05, true),
  ("Helicobacter", 96.85, true),
)

#context canvas({
  draw.rect(P(0, 0), P(1424, 944), fill: white, stroke: none)

  // 竖直网格线与刻度
  for v in range(84, 101, step: 2) {
    draw.line(P(xv(v), 18), P(xv(v), 765), stroke: 0.7pt + gridc)
    draw.content(P(xv(v), 782), text(size: 13pt, fill: rgb("#4d4d4d"))[#v], anchor: "north")
  }
  // 坐标轴基线
  draw.line(P(x0, 18), P(x0, 765), stroke: 1pt + rgb("#7f7f7f"))
  draw.line(P(x0, 765), P(x1, 765), stroke: 1pt + rgb("#7f7f7f"))

  // 水平条：8 条，行中心 y 从 62 到 735 等距
  let yi = 62
  let dy = (735 - 62) / 7
  for i in range(rows.len()) {
    let name = rows.at(i).at(0)
    let val = rows.at(i).at(1)
    let italic = rows.at(i).at(2)
    let cy = yi + i * dy
    // 条形（高约 44px）
    draw.rect(P(x0, cy - 22), P(xv(val), cy + 22), fill: gray, stroke: none)
    // 类群名（右对齐）；斜体类群用斜体
    let lab = if italic { emph(text(size: 13pt, fill: rgb("#333333"))[#name]) } else { text(size: 13pt, fill: rgb("#333333"))[#name] }
    draw.content(P(x0 - 18, cy), lab, anchor: "east")
  }

  // 轴标题
  draw.content(P(960, 865), text(size: 13pt, weight: "bold")[% HGT], anchor: "center")
  draw.content(P(28, 390), text(size: 15pt, weight: "bold", rotate(-90deg, reflow: true)[分支]), anchor: "center")
})
