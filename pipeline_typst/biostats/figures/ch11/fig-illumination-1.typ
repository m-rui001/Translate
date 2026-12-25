#import "../_vec_common.typ": *
// 不均匀光照场：中心亮、四周暗的平滑灰度图
#fig(362, 522, 7 / 362, P => {
  draw.rect(P(0, 0), P(362, 522), fill: black, stroke: none)
  // 由内向外多层同心圆模拟光照渐变
  for k in range(26) {
    let q = 1 - k / 25
    let c = rgb(int(calc.round(40 + 215 * q)), int(calc.round(40 + 215 * q)), int(calc.round(40 + 215 * q)))
    draw.circle(P(175, 250), radius: (190 * q + 15) * 1pt, fill: c, stroke: none)
  }
})
