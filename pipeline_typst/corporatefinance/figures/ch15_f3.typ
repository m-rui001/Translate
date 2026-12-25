// 图 15.3 静态权衡理论中的最优资本结构（WACC 最小时的最优杠杆）
#import "../cf_common.typ": *

#fig(685, 519, {
  let x0 = 92
  let x1 = 650
  let ytop = 58
  let ybot = 428
  tc(2, 36, "WACC", size: 20)
  line(x0, ytop, x0, ybot, color: black, w: 2.2)
  line(x0, ybot, x1, ybot, color: black, w: 2.2)
  tc(510, 500, "债务/价值（杠杆）", size: 20)
  // 曲线：左端平缓下降后在 30% 附近见底，然后上升
  let curve = ((92, 300), (130, 300), (180, 310), (240, 318), (288, 322), (350, 320), (420, 312), (480, 290), (540, 250), (590, 200), (640, 130))
  // 平滑折线
  let pts = ()
  for i in range(0, 100) {
    let t = i / 99
    let x = 92 + t * 548
    // 用二次函数近似：最低点在 x=288 左右
    let tb = (x - 292) / 548
    let yv = 322 + 260 * calc.pow(calc.max(tb, 0), 2.1) - 28 * calc.sin(calc.min(t, 0.5) * 3.14) * (if x < 292 { 1 } else { 0 })
    pts.push((x, calc.min(yv, 428)))
  }
  poly(pts, stroke: 4.2, color: rgb("#d92020"))
  // Ru 点与标注
  circ(92, 300, 11, fill: black, stroke: none)
  tc(126, 176, "R", size: 18)
  tc(140, 190, "u", size: 12)
  line(132, 206, 104, 290, color: black, w: 1.4)
  // 最小 WACC 点
  circ(288, 330, 11, fill: black, stroke: none)
  line(288, 330, 288, ybot, color: black, w: 1.4, dash: "dashed")
  line(92, 330, 288, 330, color: black, w: 1.4, dash: "dashed")
  tc(360, 146, "最低 WACC", size: 20)
  line(336, 162, 296, 316, color: black, w: 1.4)
})
