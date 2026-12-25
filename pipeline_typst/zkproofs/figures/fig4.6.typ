// =====================================================================
// 图 4.6 —— 多线性扩展的逐层合并（8 → 4 → 2 个部分求值）
// 原图：figures/fig4.6.png（996×426）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 996
#let H = 426
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, txt) = (k.P, k.rect, k.ln, k.arr, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 7.2pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let lw = st(ink, 0.8pt)

  // 顶层 8 个部分求值单元
  let xs = range(9).map(i => 10 + i * 107.5)
  let labels = ("(0,0,0)", "(0,0,1)", "(0,1,0)", "(0,1,1)", "(1,0,0)", "(1,0,1)", "(1,1,0)", "(1,1,1)")
  rect(xs.first(), 10, xs.last(), 45, stroke: lw)
  for i in range(8) {
    if i > 0 { ln((xs.at(i), 10), (xs.at(i), 45), stroke: lw) }
    txt((xs.at(i) + xs.at(i + 1)) / 2, 28, [$p_i #(labels.at(i))$], size: 7.5pt)
  }

  // 中层 4 个合并框
  let mx = (10, 225, 435, 650, 870)
  let my = (105, 220)
  for i in range(4) {
    rect(mx.at(i), my.at(0), mx.at(i + 1), my.at(1), stroke: lw)
  }
  let midtext = (
    ([$(1 - r_1) dot p_i (0,0,0)$], [$+ r_1 dot p_i (1,0,0)$], [$= p_i (r_1,0,0)$]),
    ([$(1 - r_1) dot p_i (0,0,1) +$], [$r_1 dot p_i (1,0,1)$], [$= p_i (r_1,0,1)$]),
    ([$(1 - r_1) dot p_i (0,1,0)$], [$+ r_1 dot p_i (1,1,0)$], [$= p_i (r_1,1,0)$]),
    ([$(1 - r_1) dot p_i (0,1,1)$], [$+ r_1 dot p_i (1,1,1)$], [$= p_i (r_1,1,1)$]),
  )
  for i in range(4) {
    let cx = (mx.at(i) + mx.at(i + 1)) / 2
    txt(cx, 125, midtext.at(i).at(0), size: 7.5pt)
    txt(cx, 150, midtext.at(i).at(1), size: 7.5pt)
    txt(cx, 175, midtext.at(i).at(2), size: 7.5pt)
  }

  // 底层 2 个合并框
  let bx = (10, 440, 870)
  let by = (245, 345)
  rect(bx.at(0), by.at(0), bx.at(1), by.at(1), stroke: lw)
  rect(bx.at(1), by.at(0), bx.at(2), by.at(1), stroke: lw)
  let bottext = (
    ([$(1 - r_2) dot p_i (r_1,0,0) + r_2 dot p_i (r_1,1,0)$], [$= p_i (r_1,r_2,0)$]),
    ([$(1 - r_2) dot p_i (r_1,0,1) + r_2 dot p_i (r_1,1,1)$], [$= p_i (r_1,r_2,1)$]),
  )
  for i in range(2) {
    let cx = (bx.at(i) + bx.at(i + 1)) / 2
    txt(cx, 275, bottext.at(i).at(0), size: 7.5pt)
    txt(cx, 310, bottext.at(i).at(1), size: 7.5pt)
  }

  // 顶层 → 中层：每个中框接收两个顶框（第 i 个与第 i+4 个）
  for i in range(4) {
    let target = ((mx.at(i) + mx.at(i + 1)) / 2, my.at(0))
    let a0 = ((xs.at(i) + xs.at(i + 1)) / 2, 45)
    let a4 = ((xs.at(i + 4) + xs.at(i + 5)) / 2, 45)
    arr((a0.at(0), 45), target, t: 1.2pt, scale: 0.4)
    arr((a4.at(0), 45), target, t: 1.2pt, scale: 0.4)
  }
  // 中层 → 底层
  let b1 = ((bx.at(0) + bx.at(1)) / 2, by.at(0))
  let b2 = ((bx.at(1) + bx.at(2)) / 2, by.at(0))
  arr(((mx.at(0) + mx.at(1)) / 2, my.at(1)), b1, t: 1.2pt, scale: 0.4)
  arr(((mx.at(2) + mx.at(3)) / 2, my.at(1)), b1, t: 1.2pt, scale: 0.4)
  arr(((mx.at(1) + mx.at(2)) / 2, my.at(1)), b2, t: 1.2pt, scale: 0.4)
  arr(((mx.at(3) + mx.at(4)) / 2, my.at(1)), b2, t: 1.2pt, scale: 0.4)
})
