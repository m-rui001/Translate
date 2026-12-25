// 图 3.43(a) —— MA 图：M 对 A 的散点图（原图 480×480，ggplot 风格）
// 密集成片的黑色点云，M 在 0 附近、范围约 -5 到 4；A 约 2.5 到 15。
#import "/figures/_vec_common.typ": *
#let W = 480
#let H = 480
#let u = 7.5 / W

// 确定性伪随机（基于正弦哈希），避免使用真实随机数
#let rnd(i, k) = {
  let x = calc.sin(i * 12.9898 + k * 78.233) * 43758.5453
  x - calc.floor(x)
}

#fig(W, H, u, P => {
  let px0 = 60
  let px1 = 458
  let py0 = 18
  let py1 = 400
  let x(v) = 68 + (v - 2) * 29.0 // A: 2..15 → 68..445
  let y(v) = 330 - v * 36.0 // M: -5..3.4 → 510? 直接映射
  // 面板与网格
  gpanel(P, px0, py0, px1, py1, xg: (x(5), x(10), x(15)), yg: (y(-5), y(-2.5), y(0), y(2.5)))
  // 黑色散点云：中心密、边缘稀疏，高 A 处上下收窄
  for i in range(1800) {
    let u1 = rnd(i, 1)
    let u2 = rnd(i, 2)
    let a = 3.2 + 11.6 * u1
    let half = 2.55 - 0.035 * calc.max(0.0, a - 8.0)
    let m = (2 * u2 - 1) * half + 0.15 * calc.sin(i * 0.7)
    // 少量离群点
    if i < 14 {
      let aa = 3.5 + rnd(i + 50, 4) * 8
      cr(P, x(aa), y(-4.6 + rnd(i + 50, 5) * 0.8), 1.8 * u, fill: black)
    } else {
      cr(P, x(a), y(m), 1.7 * u, fill: black)
    }
  }
  // 坐标轴标签
  for (v, lab) in ((5, "5"), (10, "10"), (15, "15")) {
    t(P, x(v), py1 + 20, lab, size: 9pt, anchor: "center")
  }
  for (v, lab) in ((-5.0, "-5.0"), (-2.5, "-2.5"), (0.0, "0.0"), (2.5, "2.5")) {
    t(P, px0 - 8, y(v), lab, size: 8.5pt, anchor: "end")
  }
  t(P, (px0 + px1) / 2, 452, "A", size: 12pt, anchor: "center")
  t(P, 24, (py0 + py1) / 2, "M", size: 12pt, anchor: "center", rot: 90deg)
}, size: 8pt)
