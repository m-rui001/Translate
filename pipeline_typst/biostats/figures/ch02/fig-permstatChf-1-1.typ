// 图 2.10 —— 置换检验统计量 statChf 的模拟直方图（原图 560×480，base R 风格）
// 密集淡色柱（#E8E8FA）+ 黑色描边；左侧红色竖线标出观测值 11.1。
#import "/figures/_vec_common.typ": *
#let W = 560
#let H = 480
#let u = 7.5 / W
#let fillc = rgb("#E8E8FA")

#fig(W, H, u, P => {
  let x0 = 130 // y 轴
  let y0 = 309 // y=0 基线
  let sy = 0.0316 // 每频数单位像素（5000 → 158px）
  // x：0..2000 映射到 142..466
  let xp(v) = 142 + v * (324 / 2000)
  seg(P, x0, y0, 477, y0, sw: 0.9pt)
  seg(P, x0, y0, x0, 151, sw: 0.9pt)
  // 约 95 个分箱，柱高随 statChf 增大而递减并带锯齿波动
  let nb = 95
  let bw = (2300 - 0) / nb
  for k in range(nb) {
    let vc = (k + 0.5) * bw
    // 基础高度：5000 * exp(-vc/900) + 250，叠加确定性锯齿波动模拟抽样噪声
    let base = 4900 * calc.exp(-vc / 850) + 180
    let noise = 1 + 0.24 * calc.sin(k * 2.37) + 0.13 * calc.sin(k * 5.11 + 1.2)
    let hh = base * noise
    let xa = xp(k * bw)
    let xb = xp((k + 1) * bw)
    if xa < 477 {
      box(P, xa + 0.15, y0 - hh * sy, xb - 0.15, y0, fill: fillc, paint: black, sw: 0.45pt)
    }
  }
  // y 轴刻度：每 1000 一格，标签 0,2000,5000
  for (v, lab) in ((0, "0"), (1000, ""), (2000, "2000"), (3000, ""), (4000, ""), (5000, "5000")) {
    seg(P, x0, y0 - v * sy, x0 - 8, y0 - v * sy, sw: 0.8pt)
    if lab != "" { t(P, x0 - 13, y0 - v * sy, lab, size: 9pt, anchor: "center", rot: 90deg) }
  }
  // x 轴刻度 0,500,1000,1500,2000
  for v in (0, 500, 1000, 1500, 2000) {
    bx-tick(P, xp(v), y0, str(v), size: 9pt, tick: 8)
  }
  // 观测值红线（11.1）
  seg(P, xp(11.1), 150, xp(11.1), y0, paint: rgb("#E02020"), sw: 1.6pt)
  // 标题与轴标题
  t(P, 300, 36, "直方图 of statChf", size: 10pt, anchor: "center")
  t(P, 300, 458, "statChf", size: 10pt, anchor: "center")
  t(P, 40, 230, "频数", size: 10pt, anchor: "center", rot: 90deg)
}, size: 8pt)
