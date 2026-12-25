// 图 8.5 债券的预期收益率与到期收益率对比
#import "../cf_common.typ": *

#fig(685, 365, {
  let x0 = 66
  let x1 = 660
  let ytop = 24
  let ybot = 300
  for v in range(0, 8, step: 1) {
    let y = ym(v * 0.5, 0, 3.5, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#d9d9d9"), w: 0.8)
    tc(x0 - 8, y, str(v * 0.5) + ".0%", size: 11, anchor: "east")
  }
  line(x0, ytop, x0, ybot, color: black, w: 1.2)
  line(x0, ybot, x1, ybot, color: black, w: 1.2)
  // 政府债券：2.0 / 2.0；公司债券：2.5 / 3.0
  let bars = ((160, 2.0, 2.0, "政府债券"), (500, 2.5, 3.0, "公司债券"))
  for (cx, a, b, lab) in bars {
    rect(cx - 55, ym(a, 0, 3.5, ytop, ybot), 50, ybot - ym(a, 0, 3.5, ytop, ybot), fill: rgb("#d9d9d9"), stroke: none)
    rect(cx - 5, ym(b, 0, 3.5, ytop, ybot), 50, ybot - ym(b, 0, 3.5, ytop, ybot), fill: rgb("#767171"), stroke: none)
    tc(cx, ybot + 22, lab, size: 12.5)
  }
  // 图例
  rect(180, 336, 14, 14, fill: rgb("#d9d9d9"), stroke: none)
  tc(202, 343, "期望收益", size: 12, anchor: "west")
  rect(365, 336, 14, 14, fill: rgb("#767171"), stroke: none)
  tc(387, 343, "到期收益率", size: 12, anchor: "west")
})
