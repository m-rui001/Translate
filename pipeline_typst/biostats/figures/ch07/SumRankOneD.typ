// 矩阵 X 的秩一分解求和示意（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 16cm, height: 3.39cm, margin: 0pt)
#let u = 16.0 / 1600
#context canvas({
  bg(u, 1600, 339)
  // 左侧矩阵 X
  draw.rect(P(u, 30, 62), P(u, 260, 292), fill: rgb("#3A0CE0"), stroke: 1pt + black)
  txt(u, 145, 178, "X", size: 40pt, fill: white)
  txt(u, 306, 178, "=", size: 32pt)
  // 三组 u_i 竖条 × v_i 横条，以及 s_i 圆标
  let groups = ((500, "#7CFC00", "#FF1A1A", "u₁", "v₁", "s₁"), (835, "#8DFFB0", "#FF4DFF", "u₂", "v₂", "s₂"), (1170, "#8B5A2B", "#4AA3E8", "u₃", "v₃", "s₃"))
  for (gx, ucol, vcol, ulab, vlab, slab) in groups {
    // 竖条 u_i
    draw.rect(P(u, gx, 54), P(u, gx + 38, 292), fill: rgb(ucol), stroke: 1.2pt + black)
    // 横条 v_i
    draw.rect(P(u, gx + 38, 14), P(u, gx + 245, 46), fill: rgb(vcol), stroke: 1.2pt + black)
    // 左上圆标 s_i（白底紫边）
    draw.circle(P(u, gx + 12, 36), radius: 26 * u, fill: rgb("#4B2BD6"), stroke: 1.5pt + black)
    draw.circle(P(u, gx + 12, 36), radius: 20 * u, fill: white, stroke: none)
    txt(u, gx + 12, 36, slab, size: 18pt, fill: rgb("#2B1BC0"))
    // 标签
    txt(u, gx - 36, 214, ulab, size: 25pt)
    txt(u, gx + 132, 72, vlab, size: 25pt)
  }
  // 加号与省略号
  txt(u, 700, 178, "+", size: 34pt)
  txt(u, 1040, 178, "+", size: 34pt)
  txt(u, 1410, 178, "+", size: 34pt)
  txt(u, 1510, 178, "...", size: 34pt)
})
