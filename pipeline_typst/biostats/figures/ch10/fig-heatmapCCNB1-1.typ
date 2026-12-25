#import "../_vec_common.typ": *
// CCNB1 邻域相关热图：灰阶矩阵 + 行列聚类树 + 注释色条
#fig(960, 720, 12 / 960, P => {
  draw.rect(P(0, 0), P(960, 720), fill: white, stroke: none)
  // 图例（左上）
  draw.rect(P(160, 40), P(180, 56), fill: rgb("#d62728"), stroke: none)
  t(P, 186, 52, [Neighbors(CCNB1)], size: 8pt)
  draw.rect(P(160, 62), P(180, 78), fill: rgb("#1f3fd8"), stroke: none)
  t(P, 186, 74, [CCNB1], size: 8pt)
  // 矩阵区域
  let x0 = 360
  let y0 = 150
  let cell = 12.5
  let n = 21
  // 聚类树（顶部）
  let tr = (paint: black, thickness: 1pt)
  for k in range(0, n, step: 2) {
    let xa = x0 + k * cell
    let xb = x0 + (k + 1) * cell + cell
    draw.line(P(xa, y0 - 8), P(xb, y0 - 8), stroke: tr)
    draw.line(P((xa + xb) / 2, y0 - 8), P((xa + xb) / 2, y0 - 20 - calc.rem(k, 4) * 6), stroke: tr)
  }
  draw.line(P(x0 + cell, y0 - 34), P(x0 + 9 * cell, y0 - 34), stroke: tr)
  draw.line(P(x0 + 10 * cell, y0 - 36), P(x0 + 20 * cell, y0 - 36), stroke: tr)
  draw.line(P(x0 + 5 * cell, y0 - 34), P(x0 + 5 * cell, y0 - 55), stroke: tr)
  draw.line(P(x0 + 15 * cell, y0 - 36), P(x0 + 15 * cell, y0 - 55), stroke: tr)
  draw.line(P(x0 + 5 * cell, y0 - 55), P(x0 + 15 * cell, y0 - 55), stroke: tr)
  // 注释色条（矩阵上方）
  for k in (4, 8, 12, 13, 14, 15, 16, 17, 18, 19) {
    draw.rect(P(x0 + k * cell, y0 - 16), P(x0 + (k + 1) * cell, y0 - 4), fill: if k >= 13 { rgb("#d62728") } else { rgb("#d62728") }, stroke: none)
  }
  draw.rect(P(x0 + 12 * cell, y0 - 16), P(x0 + 13 * cell, y0 - 4), fill: rgb("#1f3fd8"), stroke: none)
  // 灰阶矩阵格子（由参数决定深浅）
  for i in range(n) {
    for j in range(n) {
      let v = calc.sin(i * 1.3 + j * 0.9) * calc.cos(i * 0.7 - j * 1.1)
      let dark = (i > 12 and j > 12 and calc.rem(i + j, 3) != 0) or (calc.abs(i - 3) < 1 and calc.abs(j - 3) < 1) or (calc.rem(i * j, 11) == 0) or (calc.rem(i + j, 9) == 0)
      let c = if dark { rgb("#666666") } else { rgb("#f2f2f2") }
      draw.rect(P(x0 + j * cell, y0 + i * cell), P(x0 + (j + 1) * cell, y0 + (i + 1) * cell), fill: c, stroke: (paint: rgb("#d9d9d9"), thickness: 0.5pt))
    }
  }
  draw.rect(P(x0, y0), P(x0 + n * cell, y0 + n * cell), fill: none, stroke: (paint: rgb("#666666"), thickness: 1pt))
  // 左侧树与注释条
  for k in range(0, n, step: 2) {
    let ya = y0 + k * cell
    let yb = y0 + (k + 2) * cell
    draw.line(P(x0 - 10, ya), P(x0 - 10, yb), stroke: tr)
    draw.line(P(x0 - 10, (ya + yb) / 2), P(x0 - 25 - calc.rem(k, 4) * 5, (ya + yb) / 2), stroke: tr)
  }
  for i in (0, 1, 2, 3, 5, 6, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20) {
    draw.rect(P(x0 - 12, y0 + i * cell + 1), P(x0 - 2, y0 + (i + 1) * cell - 1), fill: if i >= 12 { rgb("#d62728") } else { rgb("#d62728") }, stroke: none)
  }
  draw.rect(P(x0 - 22, y0 + 12 * cell + 1), P(x0 - 14, y0 + 13 * cell - 1), fill: rgb("#1f3fd8"), stroke: none)
  // 行标签（右侧）
  let genes = ("CCNB2", "KIAA0101", "DLGAP5", "MKI67", "MCM2", "SHCBP1", "TRIP13", "MELK", "TYMS", "NCAPH", "TTK", "KIF4A", "RACGAP1", "BIRC5", "KIF11", "KIF20A", "NUSAP1", "BUB1B", "CDC20", "PBK", "NDC80", "HMMR")
  for (i, s) in genes.enumerate() { t(P, x0 + n * cell + 60, y0 + (i + 0.5) * cell + 4, s, size: 6.2pt) }
  // 列标签（底部，旋转）
  let colg = ("CCNB2", "KIAA0101", "DLGAP5", "MKI67", "MCM2", "SHCBP1", "TRIP13", "MELK", "TYMS", "NCAPH", "TTK", "KIF4A", "RACGAP1", "BIRC5", "KIF11", "NUSAP1", "BUB1B", "CDC20", "PBK", "NDC80", "HMMR")
  for (j, s) in colg.enumerate() { t(P, x0 + (j + 0.5) * cell + 3, y0 + n * cell + 20, s, size: 6.2pt, anchor: "start", rot: 90deg) }
})
