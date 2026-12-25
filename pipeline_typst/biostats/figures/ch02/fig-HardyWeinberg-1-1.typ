// 图 2.11 —— 塔希提数据的对数似然曲线（原图 640×720，base R 风格）
// 对数似然在 p≈0.58 处达峰；紫色水平线为最大值参考，蓝色竖线为 MLE p≈0.58。
#import "/figures/_vec_common.typ": *
#let W = 640
#let H = 720
#let u = 8 / W

// 二项对数似然模型（k=58, n=100，整体缩放 10 倍以匹配原图纵轴 -500..-2500）
#let loglik(p) = 10 * (58 * calc.ln(p) + 42 * calc.ln(1 - p))

#fig(W, H, u, P => {
  let bx0 = 130
  let bx1 = 573
  let by0 = 130
  let by1 = 557
  // x：0..1 映射到 146..557（R 默认 4% 扩展）；y：0 在 131.5，-500 在 217
  let x(p) = 146 + 411 * p
  let y(v) = 131.5 - v * 0.171
  bpanel(P, bx0, by0, bx1, by1, sw: 1.2pt)
  // x 轴刻度与标签 0.0,0.2,...,1.0
  for (p, lab) in ((0.0, "0.0"), (0.2, "0.2"), (0.4, "0.4"), (0.6, "0.6"), (0.8, "0.8"), (1.0, "1.0")) {
    seg(P, x(p), by1, x(p), by1 + 9, sw: 0.9pt)
    t(P, x(p), by1 + 20, lab, size: 10pt, anchor: "center")
  }
  // y 轴：每 500 一格，标签 -500,-1500,-2500
  for i in range(6) {
    let v = -500 * i
    seg(P, bx0, y(v), bx0 - 9, y(v), sw: 0.9pt)
  }
  for (v, lab) in ((-500, "-500"), (-1500, "-1500"), (-2500, "-2500")) {
    t(P, bx0 - 14, y(v), lab, size: 10pt, anchor: "center", rot: 90deg)
  }
  t(P, 352, 700, "p", size: 12pt, anchor: "center", style: "italic")
  // 对数似然曲线
  let pts = ()
  for k in range(140) {
    let p = 0.008 + k * (0.992 - 0.008) / 139
    pts.push((x(p), y(loglik(p))))
  }
  ln(P, pts, paint: black, sw: 1.6pt)
  // 紫色水平线（最大值约 -680）与蓝色竖线（MLE p=0.58）
  seg(P, bx0, y(-680), bx1, y(-680), paint: rgb("#9B59B6"), sw: 1.4pt)
  seg(P, x(0.58), by0, x(0.58), by1, paint: rgb("#1F2DB5"), sw: 2pt)
}, size: 8pt)
