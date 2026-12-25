// 图 C.5 向量叉积 A × B 的方向（右手定则）与单位法矢 a_n
#import "./_kit.typ": *
#fig(187, 275, 8.5, u => {
  let bc = rgb("#1f4e9c")
  let O = (96, 192)
  let PB = (206, 192)
  let PA = (124, 258)
  arr(u, O, PB, t: 1.4pt, scale: 0.42)
  txt(u, PB.at(0) - 6, PB.at(1) - 16, "$arrow(B)$", size: 8pt)
  arr(u, O, PA, t: 1.4pt, scale: 0.42)
  txt(u, PA.at(0) + 4, PA.at(1) + 6, "$arrow(A)$", size: 8pt)
  // 法向单位矢量 a_n
  let PN = (126, 124)
  arr(u, O, PN, t: 1.2pt, scale: 0.36)
  txt(u, PN.at(0) - 10, PN.at(1) - 8, "$arrow(a)_n$", size: 8pt)
  // 叉积矢量（蓝色）
  let PC = (220, 62)
  arr(u, O, PC, col: bc, t: 1.6pt, scale: 0.45)
  txt(u, PC.at(0) - 4, PC.at(1) - 10, "$arrow(A) times arrow(B)$", size: 8pt, fill: bc)
  // 夹角弧
  curve(u, ((130, 192), (130, 184), (128, 176)), stroke: 0.8pt + ink)
  txt(u, 138, 186, "$phi_(A B)$", size: 7pt)
})
