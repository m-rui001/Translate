// 图 16.5 股利与股份回购占市场总市值的百分比（2018 年，七国对比）
#import "../cf_common.typ": *

#fig(685, 331, {
  let x0 = 64
  let x1 = 640
  let ytop = 20
  let ybot = 252
  for v in range(0, 6, step: 1) {
    let y = ym(v, 0, 5, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#d9d9d9"), w: 0.8)
    tc(x0 - 8, y, str(v) + "%", size: 13, anchor: "east")
  }
  line(x0, ytop, x0, ybot, color: black, w: 1.4)
  line(x0, ybot, x1, ybot, color: black, w: 1.4)
  let data = (
    ("美国", 3.2, 2.0), ("英国", 1.95, 4.3), ("德国", 1.0, 3.3),
    ("法国", 1.0, 3.1), ("澳大利亚", 0.85, 4.35), ("日本", 0.7, 2.0), ("中国", 0.1, 2.75),
  )
  for i in range(data.len()) {
    let (lab, buy, div) = data.at(i)
    let cx = 98 + i * 86
    let yb = ym(buy, 0, 5, ytop, ybot)
    let yd = ym(div, 0, 5, ytop, ybot)
    rect(cx - 24, yb, 22, ybot - yb, fill: rgb("#4472c4"), stroke: none)
    rect(cx + 2, yd, 22, ybot - yd, fill: rgb("#ed7d31"), stroke: none)
    let lines = lab.split("\n")
    for j in range(lines.len()) {
      tc(cx, ybot + 18 + j * 16, lines.at(j), size: 12)
    }
  }
  // 图例
  rect(240, 314, 14, 14, fill: rgb("#4472c4"), stroke: none)
  tc(260, 321, "回购", size: 12, anchor: "west")
  rect(345, 314, 14, 14, fill: rgb("#ed7d31"), stroke: none)
  tc(365, 321, "股利", size: 12, anchor: "west")
})
