// 图 6.13  p 值的假设检验：正态分布阴影区域
// 原图 1063×352
#import "_kit.typ": *
#fig(1063, 352, wcm: 13, h => {
  let (P, txt, ln, curve, pl) = (h.P, h.txt, h.ln, h.curve, h.pl)
  let base = 352
  let mean = 505
  let sd = 190
  let amp = 352
  let col-light = rgb("#cfc9e4")
  let col-mid = rgb("#8d83c4")
  let col-dark = rgb("#6f63b5")
  // 曲线 y 值
  let fy(x) = base - amp * calc.exp(-0.5 * ((x - mean) / sd) * ((x - mean) / sd))
  // 通过采样构造各分区的填充多边形
  let fill-region(xa, xb, col) = {
    let pts = ((xa, base),)
    let n = 40
    for i in range(0, n + 1) {
      let x = xa + (xb - xa) * i / n
      pts.push((x, fy(x)))
    }
    pts.push((xb, base))
    pl(pts, fill: col, stroke: none, close: true)
  }
  // 分区边界：左尾 -1.96σ，右带 1.645σ~1.96σ，右尾 >1.96σ
  let xl = mean - 1.96 * sd
  let xdash = mean + 1.645 * sd
  let xr = mean + 1.96 * sd
  fill-region(0, xl, col-mid)
  fill-region(xl, xdash, col-light)
  fill-region(xdash, xr, col-dark)
  fill-region(xr, 1063, col-mid)
  // 顶部轮廓曲线
  let cpts = ()
  for i in range(0, 101) {
    let x = i * 1063 / 100
    cpts.push((x, fy(x)))
  }
  curve(cpts, stroke: st(ink, 1.6pt))
  // 垂直界线
  ln((xl, base), (xl, fy(xl)), stroke: st(ink, 1.6pt))
  ln((xr, base), (xr, fy(xr)), stroke: st(ink, 1.6pt))
  ln((xdash, base), (xdash, fy(xdash)), stroke: st(ink, 1.6pt, dash: "dashed"))
  // 文本
  txt(128, 268, [p = .025], size: 11pt, font: "Arial")
  txt(838, 206, [p = .05], size: 11pt, font: "Arial")
  txt(954, 276, [p = .025], size: 11pt, font: "Arial")
})
