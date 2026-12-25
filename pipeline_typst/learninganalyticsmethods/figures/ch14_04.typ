// 图 14.04：前因–后果矩阵（antecedent–consequent matrix）
// 原图 912×690：13×13 热图，行=前因活动（Antecedent），列=后果活动（Consequent），
// 格内数值为条件概率，深色表示更强的直接跟随关系。
#set page(width: 14.0cm, height: 14.0cm * 690 / 912, margin: 0pt, fill: white)
#set text(font: "Arial", size: 5.4pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_ch14_helper.typ": *

#let W = 912.0
#let H = 690.0
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#let cell-fill(v) = {
  let t = calc.clamp(v / 0.65, 0, 1)
  let l = (255, 255, 255)
  let d = (12, 98, 127)
  rgb(int(l.at(0) + (d.at(0) - l.at(0)) * t), int(l.at(1) + (d.at(1) - l.at(1)) * t), int(l.at(2) + (d.at(2) - l.at(2)) * t))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let rows = (
    "理论", "社交", "实践", "学习分析类型", "说明", "小组作业", "常规",
    "反馈", "伦理", "课程浏览", "作业", "应用", "Start",
  )
  // 列顺序：Applications, Assignment, Course_view, Ethics, Feedback, General, Group_work,
  // Instructions, La_types, Practicals, Social, Theory, End
  let cols = (
    "应用", "作业", "课程浏览", "伦理", "反馈", "常规", "小组作业",
    "说明", "学习分析类型", "实践", "社交", "理论", "End",
  )
  let mat = (
    (0.00, 0.02, 0.06, 0.00, 0.02, 0.03, 0.09, 0.06, 0.01, 0.04, 0.62, 0.00, 0.00),
    (0.01, 0.01, 0.03, 0.00, 0.03, 0.01, 0.09, 0.07, 0.01, 0.10, 0.00, 0.62, 0.00),
    (0.02, 0.04, 0.07, 0.00, 0.08, 0.04, 0.21, 0.05, 0.00, 0.00, 0.11, 0.05, 0.01),
    (0.01, 0.02, 0.08, 0.00, 0.06, 0.02, 0.15, 0.04, 0.00, 0.12, 0.65, 0.01, 0.00),
    (0.01, 0.04, 0.07, 0.00, 0.08, 0.03, 0.21, 0.00, 0.03, 0.09, 0.08, 0.03, 0.23),
    (0.02, 0.04, 0.04, 0.00, 0.07, 0.04, 0.00, 0.60, 0.03, 0.05, 0.01, 0.03, 0.06),
    (0.02, 0.06, 0.09, 0.00, 0.10, 0.00, 0.27, 0.09, 0.02, 0.05, 0.04, 0.04, 0.01),
    (0.02, 0.05, 0.09, 0.00, 0.00, 0.04, 0.25, 0.09, 0.02, 0.06, 0.04, 0.04, 0.04),
    (0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.03, 0.00, 0.00, 0.00, 0.00, 0.00, 0.02),
    (0.01, 0.04, 0.00, 0.00, 0.06, 0.05, 0.16, 0.10, 0.02, 0.05, 0.08, 0.07, 0.03),
    (0.04, 0.00, 0.17, 0.00, 0.07, 0.06, 0.14, 0.05, 0.06, 0.08, 0.05, 0.12, 0.11),
    (0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.08, 0.00, 0.00, 0.02, 0.00),
    (0.00, 0.10, 0.28, 0.00, 0.06, 0.07, 0.31, 0.04, 0.01, 0.06, 0.00, 0.00, 0.06),
  )
  let gx = 108.0
  let gy = 96.0
  let cw = 58.0
  let ch = 42.0
  // 列标签（旋转 -90°，位于热图上方）
  for (j, c) in cols.enumerate() {
    draw.content(((gx + (j + 0.5) * cw) * u, -(gy - 4) * u), anchor: "south",
      rotate(-90deg, reflow: true, text(size: 5.6pt, fill: rgb("#111111"), c)))
  }
  // 行标签（右侧对齐于热图左缘）
  for (i, r) in rows.enumerate() {
    draw.content(((gx - 5) * u, -(gy + (i + 0.5) * ch) * u), anchor: "east", text(size: 5.6pt, fill: rgb("#111111"), r))
  }
  // 热图单元格
  for (i, row) in mat.enumerate() {
    for (j, v) in row.enumerate() {
      let x = gx + j * cw
      let y = gy + i * ch
      draw.rect((x * u, -y * u), ((x + cw) * u, -(y + ch) * u), fill: cell-fill(v), stroke: 0.5pt + rgb("#333333"))
      let txt = text(size: 5.4pt, fill: if v > 0.34 { white } else { rgb("#1c1c1c") }, str(v))
      draw.content(((x + cw / 2) * u, -(y + ch / 2) * u), anchor: "center", txt)
    }
  }
  // 轴标题
  draw.content(((gx + 20) * u, -(gy + 13 * ch + 24) * u), anchor: "west", text(size: 7.4pt, weight: "bold", fill: rgb("#111111"))[Antecedent])
  draw.content(((gx + 13 * cw - 14) * u, -(gy + 13 * ch + 26) * u), anchor: "center",
    rotate(-90deg, reflow: true, text(size: 7.4pt, weight: "bold", fill: rgb("#111111"))[Consequent]))
})
