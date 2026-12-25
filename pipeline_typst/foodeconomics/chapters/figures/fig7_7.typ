// 图 7.7 按地区划分的极端贫困率（1990–2019，%）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1022
#let H = 567
#let wcm = 15.5
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let brown = rgb("#8a5a3a")
#let dkred = rgb("#8a3a4a")
#let dkblue = rgb("#2a4a7a")
#let olive = rgb("#8a8a3a")
#let X(i) = 90 + i * (960 - 90) / 29
#let Y(p) = 530 - p * (480 / 60)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for (p, t) in ((0, "0%"), (10, "10%"), (20, "20%"), (30, "30%"), (40, "40%"), (50, "50%"), (60, "60%")) {
    ln((85, Y(p)), (975, Y(p)), col: gridc, t: 1.1pt)
    txt(75, Y(p), t, size: fs(17), anchor: "east")
  }
  ln((90, 50), (90, 532), col: gray, t: 2.0pt)
  ln((90, 530), (975, 530), col: gray, t: 2.0pt)
  for (i, yr) in ((0, "1990"), (5, "1995"), (10, "2000"), (15, "2005"), (20, "2010"), (25, "2015"), (29, "2019")) { txt(X(i), 546, yr, size: fs(17)) }
  let line(vals, col) = pl(vals.enumerate().map(p => (X(p.at(0) * 29 / (vals.len() - 1)), Y(p.at(1)))), stroke: (paint: col, thickness: 2.6pt))
  let ssa = (53,56,58,58.5,57,56.5,57,56.5,56,55.5,54,52,50,48,46,45,44,41,40,38,38,37,35)
  let sa = (49.5,48,45.5,44,42,41,41,40,40,39,35,33,30,29,28,27,21,20,19,18,17,16,13,12,10,9)
  let world = (37.8,37.1,36,34,32,31,31,29.5,28,26.5,25,23,22,21.5,21.5,19,18,16,13,12,11,10,9,8.5,8,7.8)
  let eap = (66,63,60,56,51,45.5,45.5,46.5,43,40,37,33,30,26,22,21,19.5,17,13,11,10,7.5,4.5,3.2,2.2,1.8,1.0)
  line(eap, olive)
  line(world, brown)
  line(sa, dkblue)
  line(ssa, dkred)
  txt(970, Y(35) - 10, [撒哈拉以南非洲], size: fs(19), fill: dkred, anchor: "north-west")
  txt(970, Y(9.5) - 10, [南亚 \ 世界], size: fs(19), fill: dkblue, anchor: "north-west")
  txt(970, Y(2) - 8, [东亚与太平洋], size: fs(19), fill: olive, anchor: "north-west")
})
