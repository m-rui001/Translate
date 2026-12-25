// 图 2.x —— Poisson 似然曲线（原图 560×720，base R 风格）
// 红色曲线为（对数）似然随 λ 的变化；紫色水平线标出最大值，蓝色竖线位于 λ≈0.55。
#import "/figures/_vec_common.typ": *
#let W = 560
#let H = 720
#let u = 8 / W

// 分段点构造平滑似然曲线（λ 从 0.05 到 0.93）
#let lik(l) = {
  // 用二次型近似：峰位 0.56、峰值 -100.5，左侧较陡、右侧较缓
  if l <= 0.56 {
    -100.5 - 190.0 * (0.56 - l) * (0.56 - l) * (1.0 + 0.6 * (0.56 - l))
  } else {
    -100.5 - 240.0 * (l - 0.56) * (l - 0.56)
  }
}

#fig(W, H, u, P => {
  // 坐标系：绘图框 x 131..493（λ 0..1），y 130..557
  let bx0 = 131
  let bx1 = 493
  let by0 = 130
  let by1 = 557
  let x(lam) = bx0 + lam * (bx1 - bx0)
  let y(v) = 140 + (-100 - v) * 4.8125
  // 框
  bpanel(P, bx0, by0, bx1, by1, sw: 1.2pt)
  // 刻度与标签
  for lam in (0.2, 0.4, 0.6, 0.8) {
    seg(P, x(lam), by1, x(lam), by1 + 9, sw: 0.9pt)
    t(P, x(lam), by1 + 18, str(lam), size: 10pt, anchor: "center")
  }
  for v in (-100, -120, -140, -160, -180) {
    seg(P, bx0, y(v), bx0 - 9, y(v), sw: 0.9pt)
    t(P, bx0 - 14, y(v), str(v), size: 10pt, anchor: "center", rot: 90deg)
  }
  t(P, (bx0 + bx1) / 2, 690, "λ", size: 12pt, anchor: "center", style: "italic")
  // 红色似然曲线
  let pts = ()
  for k in range(121) {
    let lam = 0.05 + k * (0.93 - 0.05) / 120
    pts.push((x(lam), y(lik(lam))))
  }
  ln(P, pts, paint: rgb("#FF0000"), sw: 1.4pt)
  // 紫色水平线（最大值）与蓝色竖线（λ=0.55）
  seg(P, bx0, y(-100.5), bx1, y(-100.5), paint: rgb("#9B59B6"), sw: 1.6pt)
  seg(P, x(0.55), by0, x(0.55), by1, paint: rgb("#0000FF"), sw: 2pt)
}, size: 8pt)
