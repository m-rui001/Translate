// 图 3.8 —— 随机过程轨迹（左）与 Ornstein-Uhlenbeck 过程说明（右）
// 原图：figures/3.8.png（2153×767）
#import "hug13_kit.typ": *

#fig(2153, 767, wcm: 15.5, (u, P) => {
  // ============ 左侧：扇形扩散的绿色轨迹 ============
  let x0 = 105
  let y0 = 595
  line(u, ((100, 20), (100, 600)), color: ink, w: 2.2pt)
  line(u, ((100, 600), (690, 600)), color: ink, w: 2.2pt)
  // 红色上下包络线
  let up = ()
  let dn = ()
  for i in range(61) {
    let t = i / 60
    let px = 105 + t * 555
    up.push((px, 580 - 555 * calc.pow(t, 1.35)))
    dn.push((px, 585 - 285 * calc.pow(t, 1.5)))
  }
  line(u, up, color: red, w: 2.2pt)
  line(u, dn, color: red, w: 2.2pt)
  // 多条绿色随机游走轨迹（确定性伪随机）
  for k in range(22) {
    let pts = ()
    let y = 575
    let drift = -0.3 - 0.55 * (k / 21)
    for i in range(121) {
      let px = 105 + i / 120 * 550
      let tt = i / 120
      let spread = 0.9 + 1.5 * tt
      let step = spread * (calc.sin(i * 1.7 + k * 2.1) * 0.55 + calc.cos(i * 2.9 + k * 0.7) * 0.35)
      y = y + drift * 2.1 + step
      // 约束在包络内
      let ytop = 580 - 550 * calc.pow(tt, 1.35)
      let ybot = 590 - 285 * calc.pow(tt, 1.5)
      if y < ytop { y = ytop + 6 }
      if y > ybot { y = ybot - 4 }
      pts.push((px, y))
      if k >= 16 and i > 110 { pts.push((px + 4, y - 6)) }
    }
    line(u, pts, color: rgb("#00c000"), w: 1.9pt)
  }
  // 蓝色竖线
  line(u, ((338, 290), (338, 560)), color: blue, w: 1.8pt)
  txt(u, 40, 350, [x], size: 8pt)
  txt(u, 430, 690, [时间], size: 8pt)

  // ============ 右侧英文说明 ============
  let tx = 750
  let fs = 7pt
  let rows = (
    (20, [可能的路径，对应所用的 $sigma$ 值）。]),
    (95, [该方程可解得 $x$ 值的标准差：其为 $sigma sqrt(T)$，]),
    (155, [其中 $T$ 为经过的时间。]),
    (245, [上一节关于维护投资成本/收益的分析，]),
    (305, [假设每个区间内的维护量固定。实际上，维护量]),
    (365, [可能增长到商业上可支持的最大值，然后在该值]),
    (425, [附近随时间波动，即成为一个均值回复过程。]),
    (485, [Ornstein–Uhlenbeck 过程]),
    (545, [（也称为]),
    (615, [Vasicek 过程）是最简单的均值回复过程，]),
    (675, [其对应方程为：]),
  )
  for r in rows {
    txt(u, tx, r.at(0), r.at(1), size: fs, anchor: "west")
  }
  // 公式 (3.1)
  txt(u, 760, 570, [$d x = eta (hat(x) - x) d t + sigma d z$], size: 11pt, anchor: "west")
  txt(u, 1915, 560, [(3.1)], size: 8pt)
  txt(u, tx, 640, [其中：$eta$ 为回复速度，$hat(x)$ 为均值。], size: fs, anchor: "west")
  txt(u, tx, 720, [该方程可解得给定过去信息时 $x$ 在未来时刻 $t$ 的期望值，], size: fs, anchor: "west")
})
