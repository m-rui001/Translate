// 图 5.4 SEEA——生态系统账户序列（存量账户与流量账户的五个六边形）
#import "../cf_common.typ": *

#fig(685, 452, {
  // 浅蓝大六边形背景
  let bg = ((10, 226), (105, 6), (580, 6), (675, 226), (580, 446), (105, 446))
  poly(bg, fill: rgb("#d6e8e8"), stroke: none, close: true)
  // 顶部标题
  tc(210, 36, "存量账户", size: 13, weight: "bold")
  tc(210, 58, "（及存量变化）", size: 12, weight: "bold", italic: true)
  tc(478, 36, "流量账户", size: 13, weight: "bold")
  // 中间白色虚线
  line(345, 6, 345, 448, color: white, w: 2, dash: "dashed")
  // 六边形辅助
  let hex(cx, cy, r, col, num, lines) = {
    let pts = ()
    for i in range(6) {
      let a = (i * 60 + 30) * 1deg
      pts.push((cx + r * calc.cos(a), cy + r * calc.sin(a)))
    }
    poly(pts, fill: col, stroke: 1.6, color: white, close: true)
    if num != 0 {
      circ(cx - r * 0.55, cy - r * 0.55, 10, fill: rgb("#d9e2f3"), stroke: none)
      tc(cx - r * 0.55, cy - r * 0.55, str(num), size: 10)
    }
    for (i, s) in lines.enumerate() {
      tc(cx, cy - r * 0.2 + i * 20, s, size: 11, fill: white, weight: "bold")
    }
  }
  let c1 = rgb("#4472c4")
  let c2 = rgb("#1f3864")
  hex(128, 122, 62, c1, 1, ("生态系统", "范围"))
  hex(232, 122, 58, c1, 2, ("生态系统", "状况"))
  hex(468, 128, 74, c1, 3, ("生态系统", "服务", "（流量与使用）"))
  hex(468, 330, 80, c2, 4, ("生态系统", "服务", "（流量与使用）"))
  hex(162, 318, 80, c2, 5, ("生态系统", "资产账户", "（存量与变化", "存量内）"))
  // 连接箭头
  line(190, 122, 172, 122, color: black, w: 2.6, both: true)
  line(140, 185, 140, 208, color: black, w: 2.6)
  line(140, 208, 388, 208, color: black, w: 2.6, arrow: true)
  line(462, 190, 462, 250, color: black, w: 2.6, both: true)
  line(388, 318, 244, 318, color: black, w: 2.6, arrow: true)
  // 图例
  hex(610, 386, 18, c1, 0, ())
  tc(636, 380, "实物", size: 11, anchor: "west")
  tc(636, 396, "账户", size: 11, anchor: "west")
  hex(610, 430, 18, c2, 0, ())
  tc(636, 424, "货币", size: 11, anchor: "west")
  tc(636, 440, "账户", size: 11, anchor: "west")
})
