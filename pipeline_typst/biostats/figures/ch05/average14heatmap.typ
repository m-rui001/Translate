// 层次聚类热图：平均连接（average linkage）（手写 CeTZ；单元格颜色按原图逐格取样）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 10cm, height: 15.23cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 10.0 / 726
#let samples = ("8", "11", "9", "10", "1", "7", "5", "6", "4", "2", "3")
#let mat = (
(rgb("#4776B2"), rgb("#CDE6EF"), rgb("#75A2C9"), rgb("#9DC6DE"), rgb("#FCCA87"), rgb("#90BCD8"), rgb("#DCEFF6"), rgb("#BAD9E8"), rgb("#EDF8E0"), rgb("#FEF3B2"), rgb("#FCFCC7")),
(rgb("#CDE6EF"), rgb("#4776B2"), rgb("#9DC6DE"), rgb("#75A2C9"), rgb("#D5322F"), rgb("#F6FAD0"), rgb("#FDE69F"), rgb("#FEF5B5"), rgb("#FCCA87"), rgb("#F47E57"), rgb("#FAA36D")),
(rgb("#75A2C9"), rgb("#9DC6DE"), rgb("#4776B2"), rgb("#709EC7"), rgb("#FA9967"), rgb("#BFDCEA"), rgb("#F2F9D6"), rgb("#E3F4F1"), rgb("#FEFBBD"), rgb("#FDE097"), rgb("#FDEEAA")),
(rgb("#9B9C9E"), rgb("#92999F"), rgb("#92999F"), rgb("#8F959B"), rgb("#9E9391"), rgb("#A0A19F"), rgb("#A0A19F"), rgb("#A0A19F"), rgb("#A09F9A"), rgb("#A19C97"), rgb("#A09F9A")),
(rgb("#999999"), rgb("#999999"), rgb("#999999"), rgb("#999999"), rgb("#999999"), rgb("#999999"), rgb("#999999"), rgb("#999999"), rgb("#999999"), rgb("#999999"), rgb("#999999")),
(rgb("#999999"), rgb("#999999"), rgb("#999999"), rgb("#999999"), rgb("#999999"), rgb("#999999"), rgb("#999999"), rgb("#999999"), rgb("#999999"), rgb("#999999"), rgb("#999999")),
(rgb("#90BCD8"), rgb("#F6FAD0"), rgb("#BFDCEA"), rgb("#E3F4F1"), rgb("#FEF5B5"), rgb("#4776B2"), rgb("#90BCD8"), rgb("#6B99C4"), rgb("#B5D6E7"), rgb("#EBF7E4"), rgb("#DCEFF6")),
(rgb("#EDF8E0"), rgb("#FCCA87"), rgb("#FEFBBD"), rgb("#FDEAA5"), rgb("#CDE6EF"), rgb("#B5D6E7"), rgb("#6B99C4"), rgb("#90BCD8"), rgb("#4776B2"), rgb("#8CB9D6"), rgb("#6B99C4")),
(rgb("#DCEFF6"), rgb("#FDE69F"), rgb("#F2F9D6"), rgb("#FEF9BA"), rgb("#E7F5EA"), rgb("#90BCD8"), rgb("#4776B2"), rgb("#6B99C4"), rgb("#6B99C4"), rgb("#B1D3E5"), rgb("#90BCD8")),
(rgb("#BAD9E8"), rgb("#FEF5B5"), rgb("#E3F4F1"), rgb("#F4FAD4"), rgb("#F6FAD0"), rgb("#6B99C4"), rgb("#6B99C4"), rgb("#4776B2"), rgb("#90BCD8"), rgb("#DCEFF6"), rgb("#BAD9E8")),
(rgb("#000000"), rgb("#FFFFFF"), rgb("#000000"), rgb("#FFFFFF"), rgb("#FFFFFF"), rgb("#FFFFFF"), rgb("#000000"), rgb("#000000"), rgb("#E7E7E7"), rgb("#000000"), rgb("#000000")),
)
#let cx(c) = 22 + 62.7 * c + 31.3
#let cy(r) = 695 + 35.7 * r + 17.8
#context canvas({
  bg(u, 726, 1106)
  txt(u, 363, 42, "平均连接（average linkage）", size: 26pt)
  // 11×11 热图单元格（灰色网格底）
  draw.rect(P(u, 18, 691), P(u, 718, 1092), fill: rgb("#BEBEBE"), stroke: none)
  for r in range(11) {
    for c in range(11) {
      let x = 22 + c * 62.7; let y = 695 + r * 35.7
      draw.rect(P(u, x, y), P(u, x + 60.6, y + 33.6), fill: mat.at(r).at(c), stroke: none)
    }
  }
  // 底部样本标签（旋转 90°）
  for c in range(11) { txtr(u, cx(c), 1054, samples.at(c), size: 18pt, ang: 90deg) }
  // 聚类树（上方的粗黑折线；按原图拓扑近似）
  let yleaf = 688
  let nodes = ((20, 0, 3), (120, 4, 6), (160, 4, 6))
  // 左侧大分支叶子 0..3
  ln(u, cx(0), yleaf, cx(0), 320, stroke: 4pt + black)
  ln(u, cx(1), yleaf, cx(1), 320, stroke: 4pt + black)
  ln(u, cx(2), yleaf, cx(2), 380, stroke: 4pt + black)
  ln(u, cx(3), yleaf, cx(3), 380, stroke: 4pt + black)
  ln(u, cx(0), 320, cx(3), 320, stroke: 4pt + black)
  ln(u, cx(2), 380, cx(3), 380, stroke: 4pt + black)
  ln(u, (cx(0) + cx(3)) / 2, 320, (cx(0) + cx(3)) / 2, 250, stroke: 4pt + black)
  // 右侧大分支叶子 4..10
  ln(u, cx(4), yleaf, cx(4), 250, stroke: 4pt + black)
  ln(u, cx(5), yleaf, cx(5), 250, stroke: 4pt + black)
  ln(u, cx(6), yleaf, cx(6), 430, stroke: 4pt + black)
  ln(u, cx(7), yleaf, cx(7), 440, stroke: 4pt + black)
  ln(u, cx(8), yleaf, cx(8), 440, stroke: 4pt + black)
  ln(u, cx(9), yleaf, cx(9), 490, stroke: 4pt + black)
  ln(u, cx(10), yleaf, cx(10), 490, stroke: 4pt + black)
  ln(u, cx(4), 250, cx(6), 250, stroke: 4pt + black)
  ln(u, cx(6), 430, cx(8), 430, stroke: 4pt + black)
  ln(u, cx(9), 490, cx(10), 490, stroke: 4pt + black)
  ln(u, (cx(9) + cx(10)) / 2, 490, (cx(9) + cx(10)) / 2, 440, stroke: 4pt + black)
  ln(u, cx(5), 250, (cx(9) + cx(10)) / 2, 250, stroke: 4pt + black)
  ln(u, (cx(4) + cx(6)) / 2, 250, (cx(4) + cx(6)) / 2, 160, stroke: 4pt + black)
  ln(u, (cx(4) + cx(6)) / 2, 160, cx(5), 160, stroke: 4pt + black)
  ln(u, cx(5), 250, cx(5), 160, stroke: 4pt + black)
  // 顶部根
  ln(u, (cx(0) + cx(3)) / 2, 250, (cx(0) + cx(3)) / 2, 20, stroke: 4pt + black)
  ln(u, (cx(0) + cx(3)) / 2, 20, 420, 20, stroke: 4pt + black)
  ln(u, 420, 20, 420, 160, stroke: 4pt + black)
  ln(u, 420, 160, (cx(4) + cx(6)) / 2, 160, stroke: 4pt + black)
})
