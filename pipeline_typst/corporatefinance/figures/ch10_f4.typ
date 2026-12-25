// 图 10.4 私募股权 J 曲线（现金流与累计现金流）
#import "../cf_common.typ": *

#fig(685, 337, {
  let x0 = 80
  let x1 = 660
  let ytop = 34
  let ybot = 268
  tc(360, 16, "私募股权基金现金流的 J 曲线", size: 15)
  for v in range(-40, 61, step: 20) {
    let y = ym(v, -40, 60, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#d9d9d9"), w: 0.7)
    tc(x0 - 8, y, str(v), size: 11, anchor: "east")
  }
  let zero = ym(0, -40, 60, ytop, ybot)
  line(x0, zero, x1, zero, color: black, w: 1.2)
  line(x0, ytop, x0, ybot, color: black, w: 1.2)
  tc(30, 150, "现金流（百万美元）", size: 11, anchor: "west")
  // 资本调用（蓝，负）与分配（橙，正）
  let calls = (-10, -20, -22, -7, -5, 0, 0, 0, 0, 0)
  let dists = (0, 0, 6, 8, 11, 13, 16, 16, 16, 12)
  for i in range(10) {
    let cx = xm(i + 1, 0.5, 10.5, x0, x1)
    if calls.at(i) != 0 {
      let yv = ym(calls.at(i), -40, 60, ytop, ybot)
      rect(cx - 12, zero, 24, yv - zero, fill: rgb("#4472c4"), stroke: none)
    }
    if dists.at(i) != 0 {
      let yv = ym(dists.at(i), -40, 60, ytop, ybot)
      rect(cx - 12, yv, 24, zero - yv, fill: rgb("#ed7d31"), stroke: none)
    }
    tc(cx, ybot + 16, str(i + 1), size: 11)
  }
  tc(642, 286, "年份", size: 11)
  // 累计现金流曲线（灰）
  let cum = (-10, -30, -46, -45, -39, -26, -10, 6, 22, 34)
  let pts = ()
  for i in range(cum.len()) {
    pts.push((xm(i + 1, 0.5, 10.5, x0, x1), -ym(cum.at(i), -40, 60, ytop, ybot)))
  }
  draw.line(..pts, stroke: (paint: rgb("#a6a6a6"), thickness: 2.6pt))
  // 图例
  rect(38, 310, 20, 14, fill: rgb("#4472c4"), stroke: none)
  tc(62, 317, "出资通知（现金流出）", size: 11, anchor: "west")
  rect(250, 310, 20, 14, fill: rgb("#ed7d31"), stroke: none)
  tc(274, 317, "分配（现金流入）", size: 11, anchor: "west")
  line(460, 317, 494, 317, color: rgb("#a6a6a6"), w: 2.6)
  tc(500, 317, "累计现金流", size: 11, anchor: "west")
})
