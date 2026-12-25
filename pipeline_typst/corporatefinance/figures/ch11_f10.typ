// 图 11.10 Inditex 随时间变化的年度价值流构成——雄心勃勃的轨迹
#import "../cf_common.typ": *

#fig(685, 474, {
  let x0 = 90
  let x1 = 540
  let ytop = 40
  let ybot = 430
  tc(330, 16, "Inditex 随时间推移的价值创造与价值毁损——目标", size: 14)
  for v in range(-5, 16, step: 5) {
    let y = ym(v, -5, 15, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#d9d9d9"), w: 0.9)
    tc(x0 - 8, y, if v == 0 { "0.0" } else { str(v * 1.0) }, size: 12, anchor: "east")
  }
  line(x0, ytop, x0, ybot, color: black, w: 1.2)
  let zero = ym(0, -5, 15, ytop, ybot)
  line(x0, zero, x1, zero, color: black, w: 1.4)
  tc(46, 230, "单位：十亿欧元", size: 13)
  let groups = (
    (2021, (4.1, -2.8, -3.6, 4.7)),
    (2030, (6.0, -2.7, -3.8, 5.6)),
    (2050, (9.2, 0.0, 0.0, 8.4)),
  )
  let cx0 = 140
  for i in range(3) {
    let (yr, vals) = groups.at(i)
    let base = cx0 + i * 150
    let offs = ((-32, rgb("#4472c4")), (-4, rgb("#e03020")), (12, rgb("#9bbb59")), (42, rgb("#7030a0")))
    for j in range(4) {
      let (off, col) = offs.at(j)
      let v = vals.at(j)
      if v != 0 {
        let yv = ym(v, -5, 15, ytop, ybot)
        let top = calc.min(zero, yv)
        rect(base + off, top, 20, calc.abs(zero - yv), fill: col, stroke: none)
      }
    }
    tc(base, 300, str(yr), size: 18)
  }
  let labs = (("SV+ 流量", rgb("#4472c4")), ("SV- 流量", rgb("#e03020")), ("EV- 流量", rgb("#9bbb59")), ("FV+ 流量", rgb("#7030a0")))
  for i in range(4) {
    rect(600, 160 + i * 46, 14, 14, fill: labs.at(i).at(1), stroke: none)
    tc(622, 167 + i * 46, labs.at(i).at(0), size: 13, anchor: "west")
  }
})
