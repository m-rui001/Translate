// =====================================================================
// 图 3.3 —— 概率值 (1-r_i)/(r_i) 的展开树
// 原图：figures/fig3.3.png（1445×284）
// 三层：底层 (1-r1), r1；中层 4 个二次项框；顶层 8 个三次项框。
// 所有权重/框位置按原图像素实测。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 1445
#let H = 284
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, txt) = (k.P, k.rect, k.ln, k.arr, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 7pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let lw = st(ink, 0.8pt)
  let fs = 7pt
  // 顶层 8 个框（x 边界、y=18..51）与标签
  let tx = (12, 241, 425, 654, 793, 977, 1116, 1256, 1431)
  let tlab = (
    [$(1 - r_1) dot (1 - r_2) dot (1 - r_3)$],
    [$(1 - r_1) dot (1 - r_2) dot r_3$],
    [$(1 - r_1) dot r_2 dot (1 - r_3)$],
    [$(1 - r_1) dot r_2 dot r_3$],
    [$r_1 dot (1 - r_2) dot (1 - r_3)$],
    [$r_1 dot (1 - r_2) dot r_3$],
    [$r_1 dot r_2 dot (1 - r_3)$],
    [$r_1 dot r_2 dot r_3$],
  )
  for i in range(8) {
    rect(tx.at(i), 18, tx.at(i + 1), 51, stroke: lw)
    txt((tx.at(i) + tx.at(i + 1)) / 2, 35, tlab.at(i), size: fs)
  }

  // 中层 4 个框（y=136..169）
  let mx = (384, 544, 658, 773, 1041)
  let mlab = (
    [$(1 - r_1) dot (1 - r_2)$],
    [$(1 - r_1) dot r_2$],
    [$r_1 dot (1 - r_2)$],
    [$r_1 dot r_2$],
  )
  for i in range(4) {
    rect(mx.at(i), 136, mx.at(i + 1), 169, stroke: lw)
    txt((mx.at(i) + mx.at(i + 1)) / 2, 153, mlab.at(i), size: fs)
  }

  // 底层 2 个框（y=238..271）
  let bx = (555, 628, 713)
  rect(bx.at(0), 238, bx.at(1), 271, stroke: lw)
  rect(bx.at(1), 238, bx.at(2), 271, stroke: lw)
  txt((bx.at(0) + bx.at(1)) / 2, 255, [$(1 - r_1)$], size: fs)
  txt((bx.at(1) + bx.at(2)) / 2, 255, [$r_1$], size: fs)

  let sc = 0.55
  // 底层 → 中层：左框连中层 1、2；右框连中层 3、4
  arr((592, 238), (450, 169), scale: sc)
  arr((600, 238), (595, 169), scale: sc)
  arr((655, 238), (715, 169), scale: sc)
  arr((665, 238), (860, 169), scale: sc)

  // 中层 → 顶层：各二次项按 r3 取 0/1 展开
  let topc = range(8).map(i => (tx.at(i) + tx.at(i + 1)) / 2)
  let midc = range(4).map(i => (mx.at(i) + mx.at(i + 1)) / 2)
  // m1 → 顶层 1..4
  for j in (0, 1, 2, 3) { arr((midc.at(0) - 20 + j * 12, 136), (topc.at(j), 51), scale: sc) }
  // m2 → 顶层 3,4
  for j in (2, 3) { arr((midc.at(1) - 8 + (j - 2) * 14, 136), (topc.at(j), 51), scale: sc) }
  // m3 → 顶层 5,6
  for j in (4, 5) { arr((midc.at(2) - 12 + (j - 4) * 16, 136), (topc.at(j), 51), scale: sc) }
  // m4 → 顶层 7,8
  for j in (6, 7) { arr((midc.at(3) - 20 + (j - 6) * 30, 136), (topc.at(j), 51), scale: sc) }
})
