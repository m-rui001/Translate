// 图 6.2 项目 A 和项目 B 的 IRR（NPV 与贴现率关系）
#import "../cf_common.typ": *

#fig(685, 436, {
  let x0 = 60
  let ytop = 30
  let ybot = 350
  let x1 = 660
  let yzero = ym(0, -60, 60, ytop, ybot)
  tc(360, 16, "NPV 与贴现率", size: 15)
  // 网格与刻度
  for v in range(-60, 61, step: 20) {
    let y = ym(v, -60, 60, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#d9d9d9"), w: 0.7)
    tc(x0 - 8, y, str(v), size: 10.5, anchor: "east")
  }
  line(x0, yzero, x1, yzero, color: black, w: 1.2)
  let xr(v) = xm(v, 1, 24, x0, x1)
  for v in range(1, 25) {
    let x = xr(v)
    line(x, yzero, x, yzero + 4, color: rgb("#7f7f7f"), w: 0.8)
    tr(x, yzero + 6, str(v) + "%", size: 9.5)
  }
  tc(x0 - 6, 200, "NPV", size: 12, anchor: "east")
  tc(520, 400, "贴现率", size: 12, fill: rgb("#7f7f7f"))
  // 项目 B：直线下降
  let b1 = (xr(1), ym(52, -60, 60, ytop, ybot))
  let b2 = (xr(24), ym(-52, -60, 60, ytop, ybot))
  line(b1.at(0), b1.at(1), b2.at(0), b2.at(1), color: rgb("#4472c4"), w: 2.8)
  // 项目 A：虚线拱形
  let pa = ()
  let pb = ()
  for i in range(46) {
    let yr = 1 + i * 0.5
    let vA = 10 * calc.sin((yr - 1) / 23 * 3.14) - 0.0 * yr
    let vA2 = 10 * calc.sin((yr - 1) / 23 * 3.14) * (1 - (yr - 1) / 33) - 2 * ((yr - 1) / 23)
    pa.push((xr(yr), -ym(vA, -60, 60, ytop, ybot)))
  }
  // 用平滑拱形：在 8% 附近峰值约 8，24% 为负
  let pa2 = ()
  for i in range(46) {
    let yr = 1 + i * 0.5
    let t = (yr - 1) / 23
    let v = -4 + 14 * calc.sin(3.1416 * t) * (0.75 + 0.25 * (1 - t))
    pa2.push((xr(yr), -ym(v, -60, 60, ytop, ybot)))
  }
  draw.line(..pa2, stroke: (paint: rgb("#0d0d0d"), thickness: 2.6pt, dash: "dashed"))
  // 标注
  tc(188, 80, "项目 B", size: 12)
  tc(410, 128, "项目 A", size: 12)
  // 图例
  line(190, 418, 230, 418, color: rgb("#0d0d0d"), w: 2.4, dash: "dashed")
  tc(236, 418, "NPV——无内部收益率", size: 11, anchor: "west")
  line(400, 418, 440, 418, color: rgb("#4472c4"), w: 2.6)
  tc(446, 418, "NPV——内部收益率明确", size: 11, anchor: "west")
})
