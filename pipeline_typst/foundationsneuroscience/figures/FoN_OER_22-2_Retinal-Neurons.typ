// ============================================================
//  图：视网膜神经元类型（FoN_OER_22-2_Retinal-Neurons，1281x656）
//  自外向内：感光细胞（视杆/视锥）、水平细胞、双极细胞、
//  无长突细胞与神经节细胞。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 656 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 656), fill: white, stroke: none)

  let xs = (860, 960, 1060)
  // 感光细胞（紫、蓝、紫）
  photorec(u, xs.at(0), 75, 320, col: rgb("#8a5aa8"))
  photorec(u, xs.at(1), 75, 320, col: rgb("#3f7fc0"))
  photorec(u, xs.at(2), 75, 320, col: rgb("#8a5aa8"))
  // 水平细胞（灰色/淡蓝小体，位于感光细胞突触层）
  for i in range(3) {
    let x = xs.at(i)
    draw.circle(P(x, 345), radius: 0.10, fill: rgb("#b0b0b0"), stroke: 1pt + black)
    draw.line(P(x - 40, 355), P(x + 40, 355), stroke: 2.4pt + rgb("#9a9a9a"))
    draw.bezier(P(x - 20, 320), P(x - 8, 348), P(x - 14, 330), P(x - 10, 342), stroke: 1.2pt + black)
    draw.bezier(P(x + 20, 320), P(x + 8, 348), P(x + 14, 330), P(x + 10, 342), stroke: 1.2pt + black)
  }
  // 双极细胞（绿色）
  for x in xs { bipolar(u, x, 370, 470) }
  // 无长突细胞（淡蓝色小体，水平连接）
  for i in range(3) {
    let x = xs.at(i)
    draw.circle(P(x + 20, 490), radius: 0.09, fill: rgb("#5a9fe0"), stroke: 1pt + black)
    draw.line(P(x - 25, 500), P(x + 50, 500), stroke: 2pt + rgb("#3f7fc0"))
  }
  // 神经节细胞（橙色）
  for x in xs { ganglion(u, x, 520, 640) }
  // 层间竖向连接
  for x in xs {
    draw.line(P(x, 320), P(x, 370), stroke: 1.1pt + black)
    draw.line(P(x, 470), P(x, 520), stroke: 1.1pt + black)
  }

  // 左侧标签
  T(P(720, 90), [光感受器], size: 10.5pt, anchor: "end")
  ARR(P(730, 90), P(845, 90), stroke: 0.9pt + black, scale: 0.45)
  T(P(720, 320), [水平细胞], size: 10.5pt, anchor: "end")
  ARR(P(730, 325), P(820, 345), stroke: 0.9pt + black, scale: 0.45)
  T(P(720, 420), [双极细胞], size: 10.5pt, anchor: "end")
  ARR(P(730, 420), P(845, 420), stroke: 0.9pt + black, scale: 0.45)
  T(P(720, 490), [无长突细胞], size: 10.5pt, anchor: "end")
  ARR(P(730, 492), P(835, 495), stroke: 0.9pt + black, scale: 0.45)
  T(P(720, 580), [神经节细胞], size: 10.5pt, anchor: "end")
  ARR(P(730, 580), P(845, 580), stroke: 0.9pt + black, scale: 0.45)
})
