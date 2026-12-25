// 图 7.6 按地区划分的全球极端贫困人口（1990–2019）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1022
#let H = 577
#let wcm = 15.5
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#666666")
#let brown = rgb("#8a5a3a")
#let dkred = rgb("#8a3a4a")
#let dkblue = rgb("#2a4a7a")
#let olive = rgb("#8a8a3a")
#let X(i) = 130 + i * (960 - 130) / 29
#let Y(v) = 530 - v * (505 / 2.0)   // v 以十亿计

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for (v, t) in ((2.0, "2 billion"), (1.5, "1.5 billion"), (1.0, "1 billion"), (0.5, "500 million"), (0.0, "0")) {
    let y = Y(v)
    ln((115, y), (975, y), col: gridc, t: 1.1pt)
    txt(105, y, t, size: fs(17), anchor: "east")
  }
  ln((120, 25), (120, 530), col: gray, t: 2.0pt)
  ln((120, 530), (975, 530), col: gray, t: 2.0pt)
  for (i, yr) in ((0, "1990"), (5, "1995"), (10, "2000"), (15, "2005"), (20, "2010"), (25, "2015"), (29, "2019")) {
    txt(X(i), 546, yr, size: fs(17))
  }
  // 各地区的贫困人口（单位：十亿；1990–2019 年度近似）
  let world = (1.98,1.99,1.96,1.92,1.86,1.77,1.73,1.80,1.76,1.68,1.60,1.50,1.40,1.34,1.32,1.25,1.20,1.11,1.00,0.93,0.87,0.80,0.78,0.76,0.72,0.68,0.63)
  let ssa = (0.28,0.30,0.32,0.34,0.36,0.37,0.38,0.38,0.38,0.39,0.39,0.39,0.39,0.39,0.39,0.38,0.38,0.38,0.37,0.37,0.38,0.38,0.39,0.39,0.40,0.40,0.40)
  let sa = (0.56,0.57,0.56,0.56,0.55,0.54,0.54,0.55,0.56,0.57,0.58,0.58,0.59,0.56,0.54,0.52,0.50,0.49,0.47,0.41,0.37,0.34,0.32,0.29,0.25,0.22,0.19)
  let eap = (1.05,1.03,0.99,0.95,0.89,0.83,0.78,0.76,0.70,0.66,0.61,0.55,0.47,0.42,0.38,0.34,0.30,0.27,0.24,0.21,0.14,0.09,0.05,0.03,0.02,0.02,0.01)
  // 平滑折线（只连接可见年度）
  let drawseries(vals, col) = {
    let pts = vals.enumerate().map(p => (X(p.at(0) * 29 / (vals.len() - 1)), Y(p.at(1))))
    pl(pts, stroke: (paint: col, thickness: 2.4pt))
  }
  drawseries(world, brown)
  drawseries(ssa, dkred)
  drawseries(sa, dkblue)
  drawseries(eap, olive)
  // 线尾标注
  txt(972, Y(world.at(26)) - 14, [世界], size: fs(19), fill: brown, anchor: "north-west")
  txt(972, Y(ssa.at(26)) - 12, [撒哈拉以南非洲], size: fs(19), fill: dkred, anchor: "north-west")
  txt(972, Y(sa.at(26)) - 12, [南亚], size: fs(19), fill: dkblue, anchor: "north-west")
  txt(972, Y(eap.at(26)) - 12, [东亚与太平洋], size: fs(19), fill: olive, anchor: "north-west")
})
