// =====================================================================
// 图 6.1 —— 2×2 矩阵乘法 A·B 的算术电路（8 个乘积、4 个求和）
// 原图：figures/fig6.1.png（976×435）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 976
#let H = 435
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, arr, txt) = (k.P, k.circle, k.arr, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 11pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let r = 27
  // 输入节点（底部一行）
  let ins = (
    (47, 375, [$A_(11)$]), (114, 375, [$A_(12)$]), (174, 375, [$A_(21)$]), (226, 375, [$A_(22)$]),
    (286, 375, [$B_(11)$]), (346, 375, [$B_(12)$]), (413, 375, [$B_(21)$]), (478, 375, [$B_(22)$]),
  )
  // 乘积节点（中间一行）
  let prods = (43, 105, 166, 223, 284, 340, 397, 455)
  // 求和节点（顶部一行）
  let sums = (100, 192, 283, 374)

  for (x, y, lab) in ins {
    circle(x, y, r, fill: white, stroke: st(ink, 0.9pt))
    txt(x, y + 3, lab, size: 12pt)
  }
  for (i, x) in prods.enumerate() {
    circle(x, 245, r, fill: white, stroke: st(ink, 0.9pt))
    txt(x, 245, [$times$], size: 15pt)
  }
  for x in sums {
    circle(x, 87, r, fill: white, stroke: st(ink, 0.9pt))
    txt(x, 87, [$+$], size: 15pt)
  }

  // 输入 → 乘积（按矩阵乘法语义：C_ij = Σ_k A_ik B_kj）
  // x1=A11B11, x2=A12B21 | x3=A21B11, x4=A22B21 | x5=A11B12, x6=A12B22 | x7=A21B12, x8=A22B22
  let inidx = ((0, 4), (1, 6), (2, 4), (3, 6), (0, 5), (1, 7), (2, 5), (3, 7))
  for (p, pair) in inidx.enumerate() {
    let px = prods.at(p)
    for ci in pair {
      let (ix, iy, _) = ins.at(ci)
      arr((ix, iy - r), (px, 245 + r), t: 1.4pt, scale: 0.42)
    }
  }
  // 乘积 → 求和（每对乘积送入一个 + 节点）
  for s in range(4) {
    let sx = sums.at(s)
    for t in range(2) {
      let px = prods.at(2 * s + t)
      arr((px, 245 - r), (sx, 87 + r), t: 1.4pt, scale: 0.42)
    }
  }
})
