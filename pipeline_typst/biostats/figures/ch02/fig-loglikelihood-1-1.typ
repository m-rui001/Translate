// 图 2.x —— 对数似然曲线 log f(p|y) 随 p 的变化（原图 480×512，base R 风格）
// 曲线在 p≈0.1 处达峰（约 -30），随后缓慢下降，并在 p 接近 1 时急剧跌落至约 -1700。
#import "/figures/_vec_common.typ": *
#let W = 480
#let H = 512
#let u = 7.2 / W

// 对数似然模型（由原图曲线拟合）：k=50, n=500 的二项对数似然平移 +130
#let loglik(p) = 50 * calc.ln(p) + 450 * calc.ln(1 - p) + 130

#fig(W, H, u, P => {
  let bx0 = 130
  let bx1 = 413
  let by0 = 130
  let by1 = 349
  // 映射：x 0..1 → x0=140, 250px/单位；y 0 at 138.5，-500 at 198.5
  let x(p) = 140 + 250 * p
  let y(v) = 138.5 - v * 0.12
  bpanel(P, bx0, by0, bx1, by1, sw: 1.2pt)
  // x 轴刻度 0.0,0.4,0.8（另有两个次刻度）
  for (p, lab) in ((0.0, "0.0"), (0.4, "0.4"), (0.8, "0.8")) {
    seg(P, x(p), by1, x(p), by1 + 9, sw: 0.9pt)
    t(P, x(p), by1 + 20, lab, size: 10pt, anchor: "center")
  }
  for p in (0.2, 0.6, 1.0) {
    seg(P, x(p), by1, x(p), by1 + 9, sw: 0.9pt)
  }
  // y 轴刻度 0, -500, -1000, -1500（标签只标 0,-500,-1500）
  for (v, lab) in ((0, "0"), (-500, "-500"), (-1000, ""), (-1500, "-1500")) {
    seg(P, bx0, y(v), bx0 - 9, y(v), sw: 0.9pt)
    if lab != "" { t(P, bx0 - 14, y(v), lab, size: 10pt, anchor: "center", rot: 90deg) }
  }
  t(P, 280, 490, "p", size: 12pt, anchor: "center")
  t(P, 55, 240, "log f(p|y)", size: 11pt, anchor: "center", rot: 90deg)
  // 曲线：p 从 0.012 到 0.995
  let pts = ()
  for k in range(160) {
    let p = 0.012 + k * (0.985 - 0.012) / 159
    pts.push((x(p), y(loglik(p))))
  }
  ln(P, pts, paint: black, sw: 1.25pt)
}, size: 8pt)
