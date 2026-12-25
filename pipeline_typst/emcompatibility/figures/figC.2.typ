// 图 C.2 向量加法：C = A + B（平行四边形法则）
#import "./_kit.typ": *
#fig(286, 173, 9.5, u => {
  let bc = rgb("#1f4e9c")
  // 左：分离的 A 与 B
  let A0 = (86, 164)
  let A1 = (120, 76)
  let B0 = (108, 172)
  let B1 = (176, 150)
  arr(u, A0, A1, t: 1.4pt, scale: 0.42)
  txt(u, A1.at(0) + 8, A1.at(1) - 2, "$arrow(A)$", size: 8pt)
  arr(u, B0, B1, t: 1.4pt, scale: 0.42)
  txt(u, B1.at(0) + 10, B1.at(1) - 6, "$arrow(B)$", size: 8pt)
  // 右：平行四边形
  let O = (206, 168)
  let PA = (240, 80)
  let PB = (276, 146)
  let PC = (PA.at(0) + PB.at(0) - O.at(0), PA.at(1) + PB.at(1) - O.at(1))
  arr(u, O, PA, t: 1.4pt, scale: 0.42)
  txt(u, PA.at(0) - 6, PA.at(1) - 12, "$arrow(A)$", size: 8pt)
  arr(u, O, PB, t: 1.4pt, scale: 0.42)
  txt(u, PB.at(0) - 2, PB.at(1) + 16, "$arrow(B)$", size: 8pt)
  arr(u, PA, PC, t: 1.4pt, scale: 0.42)
  txt(u, PC.at(0) - 2, PC.at(1) - 12, "$arrow(B)$", size: 8pt)
  arr(u, PB, PC, t: 1.4pt, scale: 0.42)
  txt(u, PB.at(0) + 14, PB.at(1) - 22, "$arrow(A)$", size: 8pt)
  // 合成向量 C（蓝色）
  arr(u, O, PC, col: bc, t: 1.5pt, scale: 0.45)
  txt(u, (O.at(0) + PC.at(0)) / 2 + 10, (O.at(1) + PC.at(1)) / 2 - 26, "$arrow(C) = arrow(A) + arrow(B)$", size: 8pt, fill: bc, angle: 38deg)
})
