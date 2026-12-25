// =====================================================================
// 图 14.1 —— 多项式 q(z) 的矩阵分解展开
// 原图：figures/fig14.1.png（1170×675）
// q(z) = 3 + 5z + 7z² + 9z³ + z⁴ + 2z⁵ + 3z⁶ + 4z⁷ + 2z⁸ + 4z⁹
//        + 6z¹⁰ + 8z¹¹ + 3z¹³ + 6z¹⁴ + 9z¹⁵
// 上半部分为行向量・4×4 矩阵・列向量；下半部分为 16 个系数与 z^0..z^15 的内积。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 1170
#let H = 675
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, txt) = (k.P, k.rect, k.ln, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 12pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let lw = st(ink, 1.1pt)
  let gridbox(xs, ys, vals, fs: 12pt) = {
    rect(xs.first(), ys.first(), xs.last(), ys.last(), stroke: lw)
    for x in xs.slice(1, -1) { ln((x, ys.first()), (x, ys.last()), stroke: lw) }
    for y in ys.slice(1, -1) { ln((xs.first(), y), (xs.last(), y), stroke: lw) }
    for (i, row) in vals.enumerate() {
      for (j, v) in row.enumerate() {
        txt((xs.at(j) + xs.at(j + 1)) / 2, (ys.at(i) + ys.at(i + 1)) / 2, v, size: fs)
      }
    }
  }

  // 顶部多项式公式
  txt(35, 100, [$
    q(z) = 3 + 5z + 7z^2 + 9z^3 + z^4 + 2z^5 + 3z^6 + 4z^7 + 2z^8 + 4z^9
    + 6z^(10) + 8z^(11) + 3z^(13) + 6z^(14) + 9z^(15)
  $], size: 12.5pt, anchor: "west")

  // ---------------- 第一种表示：行向量 · 4×4 矩阵 · 列向量 ----------------
  txt(85, 255, [=], size: 17pt)
  let rxs = (150, 206, 263, 319, 375)
  gridbox(rxs, (225, 275), (( [$1$], [$z^4$], [$z^8$], [$z^(12)$] ),), fs: 12pt)
  txt(420, 250, [$dot.c$], size: 16pt)

  let mxs = (455, 511, 567, 623, 679)
  let mys = (165, 211, 257, 303, 349)
  gridbox(mxs, mys, (
    ([$3$], [$5$], [$7$], [$9$]),
    ([$1$], [$2$], [$3$], [$4$]),
    ([$2$], [$4$], [$6$], [$8$]),
    ([$0$], [$3$], [$6$], [$9$]),
  ), fs: 12pt)
  txt(720, 253, [\$dot.c\$], size: 16pt)

  let cxs = (765, 815)
  let cys = (165, 211, 257, 303, 349)
  gridbox(cxs, cys, (
    ([$1$],), ([$z$],), ([$z^2$],), ([$z^3$],),
  ), fs: 12pt)

  // ---------------- 第二种表示：16 个系数与 16 个幂次 ----------------
  let lxs = range(17).map(i => 155 + i * 56.25)
  let coeff = ([$3$], [$5$], [$7$], [$9$], [$1$], [$2$], [$3$], [$4$],
               [$2$], [$4$], [$6$], [$8$], [$0$], [$3$], [$6$], [$9$])
  gridbox(lxs, (430, 475), (coeff,), fs: 12pt)
  txt(85, 510, [=], size: 17pt)
  txt(600, 508, [\$dot.c\$], size: 18pt)
  let powers = range(16).map(i => if i == 0 { [$1$] } else { [$z^(#i)$] })
  gridbox(lxs, (535, 580), (powers,), fs: 11pt)
})
