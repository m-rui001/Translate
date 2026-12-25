// =====================================================================
// 图 2.2 —— 由向量 a、b 生成的线性组合 q_a(X)、q_b(X) 与取值向量
// 原图：figures/fig2.2.png（954×555）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 954
#let H = 555
#let k = kit(W, H, wcm: 13.0)
#let (P, rect, ln, pl, txt) = (k.P, k.rect, k.ln, k.pl, k.txt)

#set page(width: 13.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 11pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let lw = st(ink, 1.0pt)
  let vec(x0, x1, y0, y1, vals, fs: 11pt) = {
    let n = vals.len()
    let dy = (y1 - y0) / n
    rect(x0, y0, x1, y1, stroke: lw)
    for i in range(1, n) { ln((x0, y0 + i * dy), (x1, y0 + i * dy), stroke: lw) }
    for (i, v) in vals.enumerate() { txt((x0 + x1) / 2, y0 + (i + 0.5) * dy, v, size: fs) }
  }
  // 左侧 a
  vec(75, 130, 197, 283, ([$2$], [$1$], [$1$]), fs: 10pt)
  txt(100, 303, [$a$], size: 13pt)
  pl(((135, 232), (232, 232), (232, 213), (275, 241), (232, 269), (232, 250), (135, 250)), fill: ink, stroke: none, close: true)
  // q_a 取值向量
  vec(285, 345, 85, 440, ([$2$], [$1$], [$1$], [$2$], [$4$], [$7$], [$0$], [$5$], [$0$], [$7$], [$4$]))

  // 右侧 b
  vec(530, 585, 193, 280, ([$2$], [$1$], [$0$]), fs: 10pt)
  txt(555, 300, [$b$], size: 13pt)
  pl(((590, 230), (675, 230), (675, 212), (718, 238), (675, 264), (675, 246), (590, 246)), fill: ink, stroke: none, close: true)
  // q_b 取值向量
  vec(750, 810, 90, 410, ([$2$], [$1$], [$0$], [$10$], [$9$], [$8$], [$7$], [$6$], [$5$], [$4$], [$3$]))

  // 底部两条公式
  txt(75, 445, [$q_a(X) = (X - 1)(X - 2) - X(X - 2) + 2^(-1) X(X - 1)$], size: 10.5pt, anchor: "west")
  txt(520, 445, [$q_b(X) = (X - 1)(X - 2) - X(X - 2) = 2 - X$], size: 10.5pt, anchor: "west")
})
