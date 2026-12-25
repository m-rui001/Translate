// =====================================================================
// 图 4.14 —— 算术树的取值（节点 4,2 / 1,4,2,1 / 1,2,1,4）
// 以及三行系数向量（蓝色为当前参与聚合的单元，基 5 展开）
// 原图：figures/fig4.14.png（1114×342）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 1114
#let H = 342
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, ln, arr, pl, txt, rect) = (k.P, k.circle, k.ln, k.arr, k.pl, k.txt, k.rect)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 10.5pt, lang: "zh", region: "cn")

#let nblue = rgb("#4a78bd")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 左侧算术树 ----------------
  let rb = 26
  let top = ((118, 67, [4]), (247, 67, [2]))
  let mid = ((34, 164, [1]), (124, 164, [4]), (213, 164, [2]), (295, 164, [1]))
  let leaf = ((46, 270, [1]), (123, 270, [2]), (212, 270, [1]), (295, 270, [4]))
  for (x, y, lab) in top + mid + leaf {
    circle(x, y, rb, fill: nblue, stroke: none)
    txt(x, y, lab, size: 14pt, fill: white)
  }
  let lw = st(ink, 2.4pt)
  // 叶子 → 中层（按原图的分叉连线逐个还原）
  // 叶 1 → 中 1（两条汇聚线）
  ln((33, 245), (34, 192), stroke: lw)
  ln((60, 245), (37, 192), stroke: lw)
  // 叶 2 → 中 2
  ln((110, 245), (124, 192), stroke: lw)
  ln((147, 245), (126, 192), stroke: lw)
  // 叶 2 右侧 → 中 3；叶 3 → 中 3
  ln((146, 245), (211, 192), stroke: lw)
  ln((225, 246), (214, 192), stroke: lw)
  // 叶 4 → 中 4
  ln((282, 245), (293, 192), stroke: lw)
  ln((311, 245), (297, 192), stroke: lw)
  // 中层 → 顶层（中 1、中 2 → 顶 1；中 3、中 4 → 顶 2）
  ln((38, 139), (116, 95), stroke: lw)
  ln((121, 139), (119, 95), stroke: lw)
  ln((214, 139), (246, 95), stroke: lw)
  ln((292, 139), (250, 95), stroke: lw)

  // ---------------- 右侧公式与系数行 ----------------
  // 第 1 行：4 个？5 个单元
  txt(360, 24, [$tilde(W)_0 (r) = 4 + 3r$], size: 11pt, anchor: "west")
  let cw1 = 32.2
  let row1 = (4, 2, 0, 3, 1)
  for (j, v) in row1.enumerate() {
    let x0 = 359 + j * cw1
    let fillc = if j < 2 { nblue } else { white }
    rect(x0, 50, x0 + cw1, 83, fill: fillc, stroke: st(ink, 0.7pt))
    txt(x0 + cw1 / 2, 67, [#v], size: 11pt, fill: if j < 2 { white } else { ink })
  }

  // 第 2 行（25 个单元，步长 29.64）
  txt(360, 157, [$tilde(W)_1 (r_1,r_2) = (1 - r_1)(1 - r_2) + 4(1 - r_1)r_2 + 2 r_1 (1 - r_2) + r_1 r_2$], size: 11pt, anchor: "west")
  let cw = 29.64
  let row2 = (1, 4, 2, 0, 3, 2, 1, 0, 4, 3, 3, 3, 3, 3, 3, 4, 0, 1, 2, 3, 0, 2, 4, 1, 3)
  let blue2 = (0, 1, 5, 6)
  for (j, v) in row2.enumerate() {
    let x0 = 359 + j * cw
    let isblue = j in blue2
    rect(x0, 187, x0 + cw, 220, fill: if isblue { nblue } else { white }, stroke: st(ink, 0.7pt))
    txt(x0 + cw / 2, 204, [#v], size: 10pt, fill: if isblue { white } else { ink })
  }

  // 第 3 行（25 个单元）
  txt(360, 253, [$tilde(W)_2 (r_1,r_2) = (1 - r_1)(1 - r_2) + 2(1 - r_1)r_2 + r_1 (1 - r_2) + 4 r_1 r_2$], size: 11pt, anchor: "west")
  let row3 = (1, 2, 3, 4, 0, 1, 4, 2, 0, 3, 1, 1, 1, 1, 1, 1, 3, 0, 2, 4, 1, 0, 4, 3, 2)
  let blue3 = (0, 1, 5, 6)
  for (j, v) in row3.enumerate() {
    let x0 = 359 + j * cw
    let isblue = j in blue3
    rect(x0, 283, x0 + cw, 316, fill: if isblue { nblue } else { white }, stroke: st(ink, 0.7pt))
    txt(x0 + cw / 2, 300, [#v], size: 10pt, fill: if isblue { white } else { ink })
  }
})
