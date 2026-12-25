#import "../_vec_common.typ": *
// 一维自相关函数：Cy3（红）、DAPI（蓝）、FITC（绿）随半径 r 衰减
#fig(560, 352, 10 / 560, P => {
  gpanel(P, 95, 5, 430, 310, xg: (135, 185, 235, 285, 335, 385), yg: (20, 95, 170, 245, 295))
  // Cy3 红色
  let c1 = ()
  for k in range(51) {
    let r = k
    let x = 95 + 335 * r / 50
    let y = 20 + 275 * (1.15 + 1.0 * calc.exp(-r / 13))
    c1.push(P(x, y))
  }
  draw.line(..c1, stroke: (paint: rgb("#e01b1b"), thickness: 1.8pt))
  // DAPI 蓝色
  let c2 = ()
  for k in range(51) {
    let r = k
    let x = 95 + 335 * r / 50
    let y = 20 + 275 * (1.02 + 1.0 * calc.exp(-r / 7))
    c2.push(P(x, y))
  }
  draw.line(..c2, stroke: (paint: rgb("#1a1ae0"), thickness: 1.8pt))
  // FITC 绿色
  let c3 = ()
  for k in range(51) {
    let r = k
    let x = 95 + 335 * r / 50
    let y = 20 + 275 * (1.0 + 0.14 * calc.exp(-r / 10))
    c3.push(P(x, y))
  }
  draw.line(..c3, stroke: (paint: rgb("#1ab01a"), thickness: 1.8pt))
  t(P, 260, 340, [r], size: 10pt, anchor: "center")
  t(P, 20, 150, [值], size: 10pt, anchor: "center", rot: -90deg)
  for (x, s) in ((95, [0]), (162, [10]), (229, [20]), (296, [30]), (363, [40]), (430, [50])) { t(P, x, 328, s, size: 8pt, anchor: "center") }
  for (y, s) in ((20, [2.0]), (95, [1.5]), (170, [1.0])) { t(P, 86, y, s, size: 8pt, anchor: "end") }
  // 图例
  t(P, 468, 55, [channel], size: 10pt)
  draw.rect(P(450, 85), P(480, 115), fill: rgb("#ebebeb"), stroke: none)
  draw.line(P(455, 100), P(475, 100), stroke: (paint: rgb("#e01b1b"), thickness: 1.8pt))
  t(P, 490, 105, [Cy3], size: 8pt)
  draw.rect(P(450, 130), P(480, 160), fill: rgb("#ebebeb"), stroke: none)
  draw.line(P(455, 145), P(475, 145), stroke: (paint: rgb("#1a1ae0"), thickness: 1.8pt))
  t(P, 490, 150, [DAPI], size: 8pt)
  draw.rect(P(450, 175), P(480, 205), fill: rgb("#ebebeb"), stroke: none)
  draw.line(P(455, 190), P(475, 190), stroke: (paint: rgb("#1ab01a"), thickness: 1.8pt))
  t(P, 490, 195, [FITC], size: 8pt)
})
