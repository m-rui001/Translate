// 图 2.62 —— 目标颜色与平均响应（四条 S 型拟合曲线及散点）
// 原图：figures/2.62.png（761×762）
// 说明：横轴由紫色过渡到蓝色；红/黄绿/青/紫四条曲线分别对应
// 前/后 200 点与恒定/递减蓝色的四种条件。
#import "hug13_kit.typ": *

#fig(761, 762, wcm: 11.0, (u, P) => {
  let X(v) = 135 + v * 590
  let Y(v) = 655 - v * 610
  let cols = (red, rgb("#90e000"), cyan, rgb("#9000e0"))
  let mids = (0.35, 0.39, 0.42, 0.33)
  let ks = (13, 11.5, 11, 13)
  // 四条 S 曲线
  for i in range(4) {
    let pts = ()
    for j in range(51) {
      let t = j / 50
      let y = 1 / (1 + calc.exp(-ks.at(i) * (t - mids.at(i))))
      pts.push((X(t), Y(y)))
    }
    line(u, pts, color: cols.at(i), w: 2.0pt)
  }
  // 散点（围绕各自曲线）
  for i in range(4) {
    for j in range(42) {
      let t = 0.02 + j / 41 * 0.96
      let base = 1 / (1 + calc.exp(-ks.at(i) * (t - mids.at(i))))
      let n = 0.05 * calc.sin(j * 2.9 + i * 1.7) + 0.03 * calc.cos(j * 1.3 + i)
      // 个别离群点
      let y = if i == 3 and j >= 37 { 0.5 + 0.1 * (j - 37) } else { base + n }
      if y > 0.0 and y < 1.0 {
        mark(u, "plus", X(t), Y(y), s: 7, color: cols.at(i), w: 1.8pt)
      }
    }
  }
  // 顶部与底部的彩色边界条（紫色→蓝色目标范围）
  for j in range(60) {
    let xx = 135 + j / 59 * 590
  }
  // 坐标轴
  line(u, ((130, 30), (130, 655)), color: ink, w: 1.5pt)
  line(u, ((130, 655), (730, 655)), color: ink, w: 1.5pt)
  for v in (0.0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    line(u, ((130, Y(v)), (138, Y(v))), color: ink, w: 1.3pt)
    txt(u, 118, Y(v), str(v), size: 8.5pt, anchor: "east")
  }
  txt(u, 60, 330, [平均响应], size: 11pt, rot: -90deg)
  txt(u, 430, 710, [目标颜色], size: 11pt)
  txt(u, 155, 690, [紫色], size: 11pt)
  txt(u, 705, 690, [蓝色], size: 11pt)
  // 图例（中部偏右）
  let lg = (
    ("前 200 个点（恒定蓝色）", red),
    ("后 200 个点（恒定蓝色）", rgb("#90e000")),
    ("前 200 个点（递减蓝色）", cyan),
    ("后 200 个点（递减蓝色）", rgb("#9000e0")),
  )
  for i in range(lg.len()) {
    let yy = 515 + i * 34
    swatch(u, 360, yy, 24, fill: lg.at(i).at(1), color: ink, w: 1.7pt)
    txt(u, 450, yy + 13, lg.at(i).at(0), size: 8.5pt, anchor: "west")
  }
})
