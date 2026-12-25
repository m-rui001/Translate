// 图 2.23 —— DESeq2 的似然、先验与后验密度及 MAP 预测区间（原图 1016×1032）
// 绿色基因：窄而高的似然与后验；紫红色基因：宽而平的似然与后验；黑线为先验；
// 水平误差棒为 MAP 对数倍数变化的 95% 区间。
#import "/figures/_vec_common.typ": *
#let W = 1016
#let H = 1032
#let u = 10 / W
#let gcol = rgb("#10B981") // 绿色
#let pcol = rgb("#8B6BC8") // 紫红色

#let gauss(v, mu, sig, h) = h * calc.exp(-0.5 * ((v - mu) / sig) * ((v - mu) / sig))

#fig(W, H, u, P => {
  let bx0 = 225
  let bx1 = 881
  let by0 = 95
  let by1 = 796
  // 映射：x -1..3；y 0..4.55
  let x(v) = 245 + (v + 1) * 152
  let y(v) = 782 - v * 152
  // 顶部与右侧面板留白（原图仅 L 形边框 + 封闭框）
  bpanel(P, bx0, by0, bx1, by1, sw: 2pt)
  // 刻度
  for v in (-1, 0, 1, 2, 3) {
    seg(P, x(v), by1, x(v), by1 + 16, sw: 2pt)
    t(P, x(v), by1 + 42, str(v), size: 15pt, anchor: "center")
  }
  for v in range(5) {
    seg(P, bx0, y(v), bx0 - 16, y(v), sw: 2pt)
    t(P, bx0 - 42, y(v), str(v), size: 15pt, anchor: "center", rot: 90deg)
  }
  t(P, 553, 968, "log₂ 倍数变化", size: 16pt, anchor: "center")
  t(P, 80, 500, "密度", size: 16pt, anchor: "center", rot: 90deg)
  // 面板标签 D
  t(P, 52, 62, "D", size: 30pt, anchor: "center")
  // 黑色先验密度
  let prior = ()
  for k in range(120) {
    let v = -1.0 + k * 4.0 / 119
    let h = 0.34 * calc.exp(-0.5 * ((v + 0.15) / 1.15) * ((v + 0.15) / 1.15)) + 0.03
    prior.push((x(v), y(h)))
  }
  ln(P, prior, paint: black, sw: 2pt)
  // 紫红色似然（虚线，宽平）与后验（实线）
  let pl = ()
  let pp = ()
  for k in range(140) {
    let v = -1.0 + k * 4.0 / 139
    pl.push((x(v), y(gauss(v, 1.12, 0.38, 0.80))))
    pp.push((x(v), y(gauss(v, 1.62, 0.52, 0.68))))
  }
  ln(P, pl, paint: pcol, sw: 2.2pt, dash: (6pt, 4pt))
  ln(P, pp, paint: pcol, sw: 2.2pt)
  // 绿色似然（实线，窄高）与后验（虚线）
  let gl = ()
  let gp = ()
  for k in range(160) {
    let v = 0.8 + k * 1.8 / 159
    gl.push((x(v), y(gauss(v, 1.65, 0.08, 3.72))))
    gp.push((x(v), y(gauss(v, 1.67, 0.075, 3.85))))
  }
  ln(P, gl, paint: gcol, sw: 2.2pt)
  ln(P, gp, paint: gcol, sw: 2.2pt, dash: (6pt, 4pt))
  // 水平误差棒与 MAP 点（绿色两条、紫红色三条）
  let errbar(mu, h, a, b, col, r: 9) = {
    ln(P, ((x(a), y(h)), (x(b), y(h))), paint: col, sw: 2pt)
    seg(P, x(a), y(h) - 14, x(a), y(h) + 14, paint: col, sw: 2pt)
    seg(P, x(b), y(h) - 14, x(b), y(h) + 14, paint: col, sw: 2pt)
    cr(P, x(mu), y(h), r * u, fill: col)
  }
  errbar(1.78, 4.0, 1.55, 2.02, gcol, r: 9)
  errbar(1.64, 3.74, 1.60, 1.68, gcol, r: 9)
  errbar(1.18, 1.18, 0.48, 1.88, pcol, r: 9)
  errbar(1.12, 0.78, 1.05, 1.19, pcol, r: 9)
  errbar(1.62, 0.68, 1.55, 1.69, pcol, r: 9)
}, size: 9pt)
