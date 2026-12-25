// 图 9.9 环形天线（屏蔽环实物示意）与场强随距离变化曲线
#import "./_kit.typ": *
#fig(629, 499, 11.0, u => {
  // ---------- 顶部环形天线示意 ----------
  let cx = 275.0
  let cy = 48.0
  // 铜环（外圈与内圈）
  circ(u, cx, cy, 76, stroke: 4.0pt + rgb("#b06e45"))
  circ(u, cx, cy, 70, stroke: 1.0pt + rgb("#e0b090"))
  circ(u, cx, cy, 82, stroke: 1.0pt + rgb("#9a5a38"))
  // 底部接头
  rect(u, cx - 6, cy + 70, cx + 6, cy + 86, fill: rgb("#c9a227"), stroke: 0.5pt + dgray)
  rect(u, cx - 10, cy + 84, cx + 10, cy + 94, fill: rgb("#8a8a8a"), stroke: 0.5pt + dgray)
  // 高光
  circ(u, cx - 50, cy - 38, 5, fill: rgb("#e8c8b0"))

  // ---------- 下方对数坐标图 ----------
  let x0 = 48.0
  let y0 = 470.0
  let x1 = 610.0
  let y1 = 128.0
  // 竖网格：4 个十倍频（对数刻度）
  let dec = (x1 - x0) / 4.0
  for d in range(0, 4) {
    for m in range(1, 10) {
      let x = x0 + d * dec + dec * calc.log(m) / calc.log(10)
      ln(u, (x, y1), (x, y0), stroke: 0.35pt + rgb("#6a6a6a"))
    }
  }
  // 横网格
  for i in range(0, 11) {
    let y = y1 + i * (y0 - y1) / 10.0
    ln(u, (x0, y), (x1, y), stroke: 0.35pt + rgb("#6a6a6a"))
  }
  ln(u, (x0 - 8, y0), (x1, y0), stroke: 0.8pt + ink)
  ln(u, (x0, y1 - 10), (x0, y0), stroke: 0.8pt + ink)
  // 蓝色曲线（远场后趋于平台）
  let blue = ((x0 + 4, 162), (x0 + 70, 200), (x0 + 140, 248), (x0 + 210, 300), (x0 + 270, 342), (x0 + 320, 372), (x0 + 370, 392), (x0 + 420, 400), (x0 + 500, 401), (x1 - 4, 402))
  curve(u, blue, stroke: 1.2pt + rgb("#2f3fb5"))
  // 红色曲线（-20 dB/dec 直线）
  ln(u, (x0 + 4, 164), (x0 + 318, 470), stroke: 1.0pt + rgb("#c0392b"))
  // 图例（右上白底框）
  rect(u, 410, 130, 590, 200, fill: white, stroke: 0.5pt + rgb("#555555"))
  ln(u, (425, 150), (455, 150), stroke: 1.0pt + rgb("#2f3fb5"))
  ln(u, (425, 172), (455, 172), stroke: 1.0pt + rgb("#c0392b"))
})
