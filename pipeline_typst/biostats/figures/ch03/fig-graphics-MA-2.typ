// 图 3.43(b) —— 秩变换后的 MA 图：M 对 rank(A)（原图 480×480，ggplot 风格）
// 与 (a) 同一批点，但横轴改为 A 的秩（0–45000），点云在横向上被摊平，依赖关系更易察觉。
#import "/figures/_vec_common.typ": *
#let W = 480
#let H = 480
#let u = 7.5 / W
#let rnd(i, k) = {
  let x = calc.sin(i * 12.9898 + k * 78.233) * 43758.5453
  x - calc.floor(x)
}

#fig(W, H, u, P => {
  let px0 = 60
  let px1 = 458
  let py0 = 18
  let py1 = 400
  let x(r) = 68 + r * 380 // rank 0..1
  let y(v) = 330 - v * 36.0
  gpanel(P, px0, py0, px1, py1, xg: (x(0.25), x(0.5), x(0.75)), yg: (y(-5), y(-2.5), y(0), y(2.5)))
  for i in range(1800) {
    let rr = rnd(i, 1)
    let u2 = rnd(i, 2)
    let half = 2.55 - 0.9 * rr * rr
    let m = (2 * u2 - 1) * (2.35 + 0.4 * calc.sin(i * 0.5)) * (0.95 - 0.2 * calc.max(0.0, rr - 0.75) * 4)
    if i < 14 {
      cr(P, x(rnd(i + 50, 4)), y(-4.6 + rnd(i + 50, 5) * 0.8), 1.8 * u, fill: black)
    } else {
      cr(P, x(rr), y(m), 1.7 * u, fill: black)
    }
  }
  for (r, lab) in ((0, "0"), (10000, "10000"), (20000, "20000"), (30000, "30000"), (40000, "40000")) {
    t(P, x(r / 45000), py1 + 20, lab, size: 8pt, anchor: "center")
  }
  for (v, lab) in ((-5.0, "-5.0"), (-2.5, "-2.5"), (0.0, "0.0"), (2.5, "2.5")) {
    t(P, px0 - 8, y(v), lab, size: 8.5pt, anchor: "end")
  }
  t(P, (px0 + px1) / 2, 452, "rank(A)", size: 12pt, anchor: "center")
  t(P, 24, (py0 + py1) / 2, "M", size: 12pt, anchor: "center", rot: 90deg)
}, size: 8pt)
