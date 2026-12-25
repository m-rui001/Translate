// 图 2.x —— 二项似然函数（原图 640×720，base R 风格）
// 观测到 k=9、n=100 时的似然 L(p)=C(100,9) p^9 (1-p)^91，以黑色散点绘制。
#import "/figures/_vec_common.typ": *
#let W = 640
#let H = 720
#let u = 8 / W

// 组合数 C(n,k)
#let comb(n, k) = {
  let r = 1.0
  for i in range(k) { r = r * (n - i) / (i + 1) }
  r
}
#let binom-lik(p, n: 100, k: 9) = comb(n, k) * calc.pow(p, k) * calc.pow(1 - p, n - k)

#fig(W, H, u, P => {
  let bx0 = 130
  let bx1 = 573
  let by0 = 130
  let by1 = 557
  // 映射：x 0..0.30；y 0 at 540.5，0.12 at 178
  let x(p) = bx0 + p / 0.30 * (bx1 - bx0)
  let y(v) = 540.5 - v * 3020.8
  bpanel(P, bx0, by0, bx1, by1, sw: 1.2pt)
  // 主刻度（标签）与次刻度
  for (p, lab) in ((0.00, "0.00"), (0.10, "0.10"), (0.20, "0.20"), (0.30, "0.30")) {
    seg(P, x(p), by1, x(p), by1 + 9, sw: 0.9pt)
    t(P, x(p), by1 + 20, lab, size: 10pt, anchor: "center")
  }
  for p in (0.05, 0.15, 0.25) {
    seg(P, x(p), by1, x(p), by1 + 9, sw: 0.9pt)
  }
  for (v, lab) in ((0.00, "0.00"), (0.04, "0.04"), (0.08, "0.08"), (0.12, "0.12")) {
    seg(P, bx0, y(v), bx0 - 9, y(v), sw: 0.9pt)
    t(P, bx0 - 14, y(v), lab, size: 10pt, anchor: "center", rot: 90deg)
  }
  for v in (0.02, 0.06, 0.10) {
    seg(P, bx0, y(v), bx0 - 9, y(v), sw: 0.9pt)
  }
  t(P, 350, 705, "probability of success", size: 11pt, anchor: "center")
  t(P, 38, 330, "likelihood", size: 11pt, anchor: "center", rot: 90deg)
  // 似然散点（p 从 0.004 到 0.30，步长 0.003）
  for k in range(67) {
    let p = 0.004 + k * 0.0045
    if p <= 0.30 {
      cr(P, x(p), y(binom-lik(p)), 3.2 * u, fill: black)
    }
  }
}, size: 8pt)
