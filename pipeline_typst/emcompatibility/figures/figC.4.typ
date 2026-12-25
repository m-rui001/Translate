// 图 C.4 点积的几何意义：A 在 B 上的投影 |A|cos(φ_AB) 与 B 在 A 上的投影 |B|cos(φ_AB)
#import "./_kit.typ": *
#fig(244, 221, 9.0, u => {
  let dk = rgb("#222222")
  let O = (104, 246)
  let PA = (252, 258)
  let PB = (256, 68)
  // 向量
  arr(u, O, PA, t: 1.4pt, scale: 0.42)
  arr(u, O, PB, t: 1.4pt, scale: 0.42)
  txt(u, PA.at(0) - 10, PA.at(1) - 18, "$arrow(A)$", size: 8pt)
  txt(u, PB.at(0) - 10, PB.at(1) - 4, "$arrow(B)$", size: 8pt)
  // 从 B 端到 A 的垂足投影
  let footA = (258, 244) // A 上靠近 B 的投影点（图中垂足）
  ln(u, PB, footA, stroke: 0.8pt + dk, dash: (4pt, 3pt))
  // A 到 B 的垂足
  let footB = (238, 256)
  ln(u, O, footB, stroke: 0.8pt + dk)
  ln(u, footB, PB, stroke: 0.8pt + dk, dash: (4pt, 3pt))
  // 直角标记
  ln(u, (254, 234), (261, 226), stroke: 0.7pt + dk)
  ln(u, (236, 244), (244, 244), stroke: 0.7pt + dk)
  // 相角弧 φ_AB
  curve(u, ((150, 250), (148, 240), (146, 230)), stroke: 0.8pt + ink)
  txt(u, 152, 236, "$phi_(A B)$", size: 7pt)
  // 投影标注
  txt(u, 108, 122, "$|arrow(A)| cos(phi_(A B))$", size: 7pt, angle: 57deg)
  txt(u, 238, 274, "$|arrow(B)| cos(phi_(A B))$", size: 7pt)
  // 投影花括号（简化用双线）
  ln(u, (258, 244), (270, 236), stroke: 0.6pt + dk)
  ln(u, (188, 262), (198, 258), stroke: 0.6pt + dk)
  ln(u, (290, 250), (300, 250), stroke: 0.6pt + dk)
})
