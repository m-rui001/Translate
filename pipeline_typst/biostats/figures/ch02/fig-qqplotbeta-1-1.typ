// 图 2.22 —— 蒙特卡洛样本与模拟样本的 QQ 图（原图 560×560，base R 风格）
// 横轴 pPostMC、纵轴 pPostEmp；蓝线近似 y=x（尾部略平），黑色为经验分位曲线。
#import "/figures/_vec_common.typ": *
#let W = 560
#let H = 560
#let u = 7.5 / W

#fig(W, H, u, P => {
  let bx0 = 130
  let bx1 = 493
  let by0 = 130
  let by1 = 397
  // x: 0.06..0.22 → 面板；y: 0.08..0.18 → 面板
  let x(v) = 130 + (v - 0.06) * (363 / 0.16)
  let y(v) = 397 - (v - 0.08) * (267 / 0.10)
  bpanel(P, bx0, by0, bx1, by1, sw: 1.2pt)
  // x 轴刻度 0.08,0.12,0.16,0.20
  for v in (0.08, 0.12, 0.16, 0.20) {
    seg(P, x(v), by1, x(v), by1 + 9, sw: 0.9pt)
    t(P, x(v), by1 + 20, str(v), size: 9.5pt, anchor: "center")
  }
  // y 轴刻度：每 0.02 一格，仅标 0.10,0.14
  for (v, lab) in ((0.08, ""), (0.10, "0.10"), (0.12, ""), (0.14, "0.14"), (0.16, "")) {
    seg(P, bx0, y(v), bx0 - 9, y(v), sw: 0.9pt)
    if lab != "" { t(P, bx0 - 14, y(v), lab, size: 9.5pt, anchor: "center", rot: 90deg) }
  }
  t(P, 315, 520, "pPostMC", size: 10.5pt, anchor: "center")
  t(P, 42, 265, "pPostEmp", size: 10.5pt, anchor: "center", rot: 90deg)
  // 黑色经验分位曲线（在低端稍低于对角线）
  let blackpts = ((0.080, 0.078), (0.088, 0.082), (0.094, 0.090), (0.100, 0.096), (0.110, 0.108), (0.125, 0.123), (0.140, 0.140), (0.155, 0.155), (0.170, 0.171), (0.185, 0.175), (0.196, 0.176))
  ln(P, blackpts.map(((a, b)) => (x(a), y(b))), paint: black, sw: 1.6pt)
  // 蓝色参考/拟合曲线（尾部趋平）
  let bluepts = ((0.082, 0.080), (0.095, 0.094), (0.110, 0.110), (0.125, 0.125), (0.140, 0.140), (0.155, 0.155), (0.170, 0.170), (0.178, 0.175), (0.188, 0.177), (0.195, 0.177))
  ln(P, bluepts.map(((a, b)) => (x(a), y(b))), paint: rgb("#2A4BC4"), sw: 1.6pt)
}, size: 8pt)
