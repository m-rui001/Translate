// ============================================================
// 图 16.9：美/德/印/中四国风电与光伏容量因子偏差分布（点带图）
// 原图 883×405 px；每个面板 3 列：海上风电、陆上风电、光伏
// 说明：原图为密集抖动散点云，按分布形态以确定性伪随机点阵复现
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 7.34cm, margin: 0pt)
#set text(font: font, size: 7.5pt)
#let W = 883
#let H = 405

#canvas(length: 16cm / 883, {
  rect(0, 0, W, H, fill: white)
  let y0 = 190.0
  let ky = (348.0 - 32.0) / 120.0
  // 横向网格 -60%..60%，每 20%
  for v in (-60, -40, -20, 0, 20, 40, 60) {
    let y = y0 - v * ky
    if v != 0 { seg(18, y, 860, y, col: rgb("#d9d9d9"), w: 0.6pt, dash: "dotted") }
    txt(10, y, str(v) + "%", size: 8.5pt, fill: ink, anchor: "east")
  }
  let panels = (
    ((135, "美国"), ((82, -8, 26, 0.5), (154, -5, 30, 0.7), (226, 4, 34, 0.8))),
    ((360, "德国"), ((298, -6, 22, 0.6), (366, -4, 23, 0.7), (434, 0, 29, 0.8))),
    ((560, "印度"), ((500, -5, 22, 0.6), (568, 2, 27, 0.7), (634, 4, 32, 0.8))),
    ((742, "中国"), ((680, -4, 24, 0.7), (742, 5, 28, 0.7), (804, 8, 26, 0.8))),
  )
  let pcol = (rgb("#29a3cf"), rgb("#6cc24a"), rgb("#f5b800"))
  let prand(i) = { let q = calc.sin(i * 12.9898 + 4.1414) * 43758.5453; q - calc.floor(q) }
  let prand2(i) = { let q = calc.sin(i * 78.233 + 1.234) * 12345.678; q - calc.floor(q) }
  for ((px, title), cols) in panels {
    txt(px, 16, title, size: 10pt, fill: ink, weight: "bold")
    seg(px, 30, px, 350, col: rgb("#e0e0e0"), w: 0.6pt)
    for j in range(3) {
      let (cx, mean, sd, skew) = cols.at(j)
      seg(cx, 34, cx, 186, col: rgb("#bfbfbf"), w: 0.8pt)
      seg(cx, 194, cx, 342, col: rgb("#bfbfbf"), w: 0.8pt)
      // 70 个点，近似正态分布（三角和）
      for i in range(0, 78) {
        let r = (prand(i + j * 100 + px) + prand2(i + j * 50 + px) + prand(i * 3 + j) - 1.5) / 1.5
        let yv = mean + r * sd * (if r > 0 { 1 + skew * 0.6 } else { 1 })
        let jx = (prand2(i * 7 + j * 13 + px) - 0.5) * 44.0
        let py = y0 - yv * ky
        if py > 30 and py < 352 {
          circ(cx + jx, py, 2.6, fill: white, stroke: pcol.at(j), sw: 1.1pt)
        }
      }
    }
  }
  // 少数离群点
  let outl = ((132, 55, 0), (132, 8, 0), (128, -52, 0), (226, 58, 2), (226, -60, 2), (742, 50, 1), (804, 56, 2), (360, -38, 0))
  for (x, v, j) in outl { circ(x, y0 - v * ky, 3.2, fill: white, stroke: pcol.at(j), sw: 1.2pt) }
  // 底部图例
  let lx = (288, 448, 618)
  let lc = ("海上风电", "陆上风电", "光伏")
  for j in range(3) {
    circ(lx.at(j), 380, 4.4, fill: white, stroke: pcol.at(j), sw: 1.4pt)
    txt(lx.at(j) + 12, 380, lc.at(j), size: 9pt, fill: ink, anchor: "west")
  }
})
