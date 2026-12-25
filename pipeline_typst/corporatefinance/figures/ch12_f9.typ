// 图 12.9 股票收益的协方差矩阵（N×N 对称矩阵，对角线为方差）
#import "../cf_common.typ": *

#fig(685, 484, {
  let x0 = 104
  let y0 = 78
  let cw = 90
  let ch = 64
  let n = 6
  tc(104 + ch * 3, 18, "股票", size: 20)
  draw.content((20, -(y0 + ch * 3)), text(size: 20pt, rotate(-90deg, reflow: true)[股票]), anchor: "center")
  // 列标题
  let labs = ("1", "2", "3", "...", "...", "N")
  for j in range(n) {
    tc(x0 + cw * j + cw / 2, 68, labs.at(j), size: 20)
  }
  // 行标题与单元格
  for i in range(n) {
    tc(x0 - 28, y0 + ch * i + ch / 2, labs.at(i), size: 20)
    for j in range(n) {
      let fill = if i == j { rgb("#d9d9d9") } else { white }
      rect(x0 + cw * j, y0 + ch * i, cw, ch, fill: fill, stroke: 2.8, color: black)
    }
  }
})
