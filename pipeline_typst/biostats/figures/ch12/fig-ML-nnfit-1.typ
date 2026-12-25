#import "../_vec_common.typ": *
// 神经网络超参数网格：隐藏单元数与重复交叉验证准确率（三种权重衰减）
#fig(600, 680, 10 / 600, P => {
  gpanel(P, 90, 130, 590, 520, xg: (150, 250, 340, 440, 540), yg: (150, 220, 290, 360, 430, 500))
  let xs = (115, 240, 365, 490, 590)
  let series = (
    (rgb("#2a9ad0"), (0.715, 0.758, 0.773, 0.752, 0.747)),
    (rgb("#f0a020"), (0.781, 0.784, 0.787, 0.783, 0.771)),
    (rgb("#2ab08a"), (0.763, 0.761, 0.760, 0.755, 0.747)),
  )
  let yy(v) = 500 - (v - 0.70) * 1000
  for (c, vs) in series {
    let pts = ()
    for (i, v) in vs.enumerate() { pts.push((P(xs.at(i), yy(v)), i, v)) }
    let pp = pts.map(((q, _, _)) => q)
    draw.line(..pp, stroke: (paint: c, thickness: 1.6pt))
    for (q, i, v) in pts { draw.circle(q, radius: 4.5pt, fill: white, stroke: (paint: c, thickness: 1.6pt)) }
  }
  // 图例（顶部横排）
  t(P, 300, 25, [Weight Decay], size: 11pt, anchor: "center")
  for (i, (c, s)) in ((rgb("#2a9ad0"), "0"), (rgb("#f0a020"), "0.01"), (rgb("#2ab08a"), "0.1")).enumerate() {
    let lx = 45 + i * 190
    draw.line(P(lx, 93), P(lx + 55, 93), stroke: (paint: c, thickness: 1.6pt))
    draw.circle(P(lx + 15, 93), radius: 4.5pt, fill: white, stroke: (paint: c, thickness: 1.6pt))
    draw.circle(P(lx + 42, 93), radius: 4.5pt, fill: white, stroke: (paint: c, thickness: 1.6pt))
    t(P, lx + 68, 98, s, size: 9pt)
  }
  for i in range(2, 9) { t(P, 130 + (i - 2) * 58, 550, str(i), size: 9pt, anchor: "center") }
  t(P, 340, 610, [\#Hidden Units], size: 11pt, anchor: "center")
  t(P, 30, 320, [准确率 (Repeated Cross-Validation)], size: 10pt, anchor: "center", rot: -90deg)
  for (y, s) in ((500, [0.72]), (430, [0.74]), (360, [0.76]), (290, [0.78]), (220, [0.80])) { t(P, 80, y, s, size: 9pt, anchor: "end") }
})
