// 图 12.2 1900 年至 2020 年的股票风险溢价（相对于国库券，21 个国家）
#import "../cf_common.typ": *

#fig(685, 411, {
  let x0 = 52
  let x1 = 680
  let ytop = 30
  let ybot = 340
  for v in range(0, 8, step: 1) {
    let y = ym(v, 0, 7, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#e0e0e0"), w: 0.8)
    tc(x0 - 8, y, str(v) + "%", size: 12, anchor: "east")
  }
  line(x0, ybot, x1, ybot, color: rgb("#7f7f7f"), w: 1.2)
  tc(24, 30, "%", size: 12, anchor: "east")
  let data = (
    ("比利时", 3.1), ("西班牙", 3.2), ("挪威", 3.3), ("爱尔兰", 3.4), ("丹麦", 3.9),
    ("瑞士", 4.0), ("加拿大", 4.2), ("瑞典", 4.3), ("英国", 4.3), ("全球", 4.4),
    ("荷兰", 4.8), ("新西兰", 4.9), ("葡萄牙", 5.0), ("法国", 5.6), ("奥地利", 5.7),
    ("意大利", 5.8), ("美国", 5.9), ("南非", 6.0), ("芬兰", 6.1), ("澳大利亚", 6.1), ("德国", 6.2), ("日本", 6.2),
  )
  for i in range(data.len()) {
    let (lab, v) = data.at(i)
    let cx = x0 + 18 + i * 28.6
    let yv = ym(v, 0, 7, ytop, ybot)
    rect(cx - 9, yv, 18, ybot - yv, fill: rgb("#4472c4"), stroke: none)
    tr(cx + 4, ybot + 8, lab, size: 11)
    if lab == "全球" {
      tc(cx, yv - 14, "4.4%", size: 11, weight: "bold")
    }
  }
})
