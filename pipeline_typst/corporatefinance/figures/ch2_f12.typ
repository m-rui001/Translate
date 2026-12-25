// 图 2.12 转型动态的 X 曲线（双 S 曲线与转型阶段标注）
#import "../cf_common.typ": *

#fig(685, 362, {
  // 背景爆发状浅蓝图形
  let cx = 342
  let cy = 180
  let pts = ()
  for i in range(36) {
    let a = i * 10deg
    let r = if calc.rem(i, 2) == 0 { 250 } else { 170 }
    pts.push((cx + r * calc.cos(a), cy + r * calc.sin(a) * 0.72))
  }
  poly(pts, fill: rgb("#e6eef8"), stroke: none, close: true)
  // 两条粗弯箭头：旧体系衰落（上→右下）与新体系兴起（左下→上）
  let old = ((18, 60), (90, 76), (160, 100), (225, 132), (265, 158), (300, 196), (380, 240), (470, 280), (560, 310), (660, 322))
  let new = ((18, 310), (95, 298), (165, 280), (225, 250), (270, 220), (305, 186), (370, 122), (440, 84), (520, 58), (620, 44), (665, 42))
  // 旧体系箭头（右侧，向下）
  poly(old, stroke: 26, color: rgb("#8faadc"))
  poly(((660, 322), (688, 336), (662, 356)), fill: rgb("#8faadc"), stroke: none, close: true)
  // 新体系箭头（右侧，向上/向右上）
  poly(new, stroke: 24, color: rgb("#4472c4"))
  poly(((665, 42), (690, 40), (672, 66)), fill: rgb("#4472c4"), stroke: none, close: true)
  // 两条体系在中心的白色断口
  circ(342, 186, 42, fill: white, stroke: none)
  // 阶段圆点
  let dots = ((80, 76), (170, 104), (254, 148), (462, 282), (576, 312))
  for (x, y) in dots { circ(x, y, 7, fill: rgb("#2e5b9e"), stroke: none) }
  let dots2 = ((78, 312), (166, 282), (250, 246), (326, 196), (444, 86), (574, 48))
  for (x, y) in dots2 { circ(x, y, 7, fill: rgb("#2e5b9e"), stroke: none) }
  // 阶段文字
  tc(64, 40, "优化", size: 11)
  tc(168, 66, "失稳", size: 11)
  tc(286, 110, "颠覆", size: 11)
  tc(442, 72, "制度化", size: 11)
  tc(600, 28, "稳定", size: 11)
  tc(56, 336, "试验", size: 11)
  tc(148, 300, "加速", size: 11)
  tc(228, 264, "萌芽", size: 11)
  tc(422, 252, "瓦解", size: 11)
  tc(592, 296, "退出", size: 11)
})
