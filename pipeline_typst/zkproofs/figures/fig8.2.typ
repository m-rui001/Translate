// =====================================================================
// 图 8.2 —— 小型算术电路及其轨迹（w1,w2,w3 → z1..z6）
// 原图：figures/fig8.2.png（1254×737）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 1254
#let H = 737
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, arr, pl, txt) = (k.P, k.circle, k.arr, k.pl, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 14pt, lang: "zh", region: "cn")

#let nblue = rgb("#4472c4")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let r = 38
  let lv = (
    ((270, 315, [$times$]),),
    ((200, 430, [$times$]), (340, 430, [$+$])),
    ((160, 565, [$w_1$]), (260, 565, [$w_2$]), (380, 565, [$w_3$])),
  )
  let rv = (
    ((735, 315, [$z_6$]),),
    ((650, 430, [$z_4$]), (790, 430, [$z_5$])),
    ((605, 565, [$z_1$]), (725, 565, [$z_2$]), (835, 565, [$z_3$])),
  )
  for tree in (lv, rv) {
    for lvl in tree {
      for (x, y, lab) in lvl {
        circle(x, y, r, fill: nblue, stroke: st(ink, 0.5pt))
        txt(x, y, lab, size: if y > 500 { 12pt } else { 15pt }, fill: white)
      }
    }
  }
  // 左树边
  let le = (
    (2, 0, 1, 0), (2, 1, 1, 0), (2, 1, 1, 1), (2, 2, 1, 1),
    (1, 0, 0, 0), (1, 1, 0, 0),
  )
  let re = (
    (2, 0, 1, 0), (2, 1, 1, 0), (2, 1, 1, 1), (2, 2, 1, 1),
    (1, 0, 0, 0), (1, 1, 0, 0),
  )
  for (tree, es) in ((lv, le), (rv, re)) {
    for (cl, ci, pl_, pi) in es {
      let (cx, cy, _) = tree.at(cl).at(ci)
      let (px, py, _) = tree.at(pl_).at(pi)
      let dx = px - cx
      let dy = py - cy
      let dd = calc.sqrt(dx * dx + dy * dy)
      arr((cx + dx / dd * r, cy + dy / dd * r), (px - dx / dd * r, py - dy / dd * r), t: 2.3pt, scale: 0.5)
    }
  }
  // 中间粗块箭头
  pl(((418, 410), (548, 410), (548, 390), (578, 428), (548, 466), (548, 446), (418, 446)), fill: ink, stroke: none, close: true)
})
