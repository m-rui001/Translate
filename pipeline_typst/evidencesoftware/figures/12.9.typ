// =====================================================================
// 图 12.9 —— 二分图匹配（左右节点及候选边）
// 原图：figures/12.9.png（593×627）
// 橙色方块为两侧节点（内标数值）；灰色虚线为候选匹配边。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 593
#let H = 627
#let wcm = 10.5
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let org = rgb("#f0a040")
  let lx = 140
  let rx = 450
  let lvals = ("0.06", "0.25", "0.04", "0.08", "0.01")
  let rvals = ("0.03", "0.05", "0.17", "0.21", "0.1")
  let ys = (80, 185, 300, 420, 540)
  // 边（先画，位于节点下方）
  let edges = ((0, 0), (0, 1), (1, 0), (1, 1), (2, 2), (3, 2), (3, 3), (4, 4), (2, 1), (0, 3))
  for (li, ri) in edges {
    draw.line(P(lx + 60, ys.at(li)), P(rx - 60, ys.at(ri)), stroke: st(c: rgb("#808080"), w: 2.6, dash: "dashed"))
  }
  for i in range(5) {
    rect(lx - 62, ys.at(i) - 30, lx + 62, ys.at(i) + 30, fill: org, c: rgb("#c06010"), w: 2.4)
    txt(lx, ys.at(i), lvals.at(i), px: 36)
    rect(rx - 62, ys.at(i) - 30, rx + 62, ys.at(i) + 30, fill: org, c: rgb("#c06010"), w: 2.4)
    txt(rx, ys.at(i), rvals.at(i), px: 36)
  }
})
