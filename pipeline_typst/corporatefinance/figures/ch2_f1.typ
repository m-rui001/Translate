// 图 2.1 价格与综合价格对比（带影响加价的价格柱状图）
#import "../cf_common.typ": *

#fig(685, 390, {
  let x0 = 72
  let x1 = 655
  let y0 = 340
  let y1 = 40
  // 纵轴与水平网格（0–90）
  for v in range(0, 91, step: 10) {
    let y = ym(v, 0, 90, y1, y0)
    line(x0, y, x1, y, color: rgb("#d9d9d9"), w: 0.7)
    tc(x0 - 8, y, str(v), size: 11, anchor: "east")
  }
  line(x0, y1, x0, y0, color: black, w: 1.4)
  line(x0, y0, x1, y0, color: black, w: 1.4)
  tc(360, 18, "价格与真实价格（欧元）", size: 14)
  // 三根柱：常规产品 50+30，清洁产品 60
  let bars = ((150, 50, 30), (330, 60, 0), (520, 55, 0))
  for (cx, base, extra) in bars {
    let hb = base / 90 * (y0 - y1)
    rect(cx - 52, y0 - hb, 104, hb, fill: rgb("#4472c4"), stroke: none)
    if extra > 0 {
      let he = extra / 90 * (y0 - y1)
      rect(cx - 52, y0 - hb - he, 104, he, fill: rgb("#a6a6a6"), stroke: none)
    }
  }
  tc(150, 356, "传统产品", size: 11)
  tc(330, 356, "清洁产品", size: 11)
  tc(520, 356, "传统产品", size: 11)
  tc(150, 372, "高污染", size: 10, fill: rgb("#595959"))
  tc(520, 372, "按真实价格", size: 10, fill: rgb("#595959"))
  // 图例
  rect(530, 16, 16, 14, fill: rgb("#4472c4"), stroke: none)
  tc(552, 23, "价格", size: 11, anchor: "west")
  rect(612, 16, 16, 14, fill: rgb("#a6a6a6"), stroke: none)
  tc(634, 23, "影响", size: 11, anchor: "west")
})
