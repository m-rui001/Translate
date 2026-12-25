// 三种变换后方差随均值的变化（三分面六边形分箱 + 红线，手写 CeTZ 近似）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 16cm, height: 6.4cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 16.0 / 1600
// 每个分面的局部坐标变换器
#let fx(i, v) = 80 + i * 510 + v * 450 / 15000
#let fy(v) = 560 - v * 500
#context canvas({
  bg(u, 1600, 640)
  for i in range(3) {
    gpanel(u, 65 + i * 510, 15, 555 + i * 510, 590, gx: (80 + i * 510, 230 + i * 510, 380 + i * 510, 530 + i * 510), gy: (fy(0.25), fy(0.5), fy(0.75), fy(1)))
    gaxis(u, 65 + i * 510, 15, 555 + i * 510, 590,
      xticks: ((80 + i * 510, "0"), (230 + i * 510, "5000"), (380 + i * 510, "10000"), (530 + i * 510, "15000")),
      yticks: ((fy(0), "0.00"), (fy(0.25), "0.25"), (fy(0.5), "0.50"), (fy(0.75), "0.75"), (fy(1), "1.00")),
      xlab: "rank(mean)", ylab: ("sd(log2)", "sd(vst)", "sd(rlog)").at(i), xoff: 16, yoff: 8, xlab-off: 42, ylab-off: 46, tick: 9pt, lab: 11pt)
    // 六边形分箱云
    let r = 5.2; let dx = r * 1.732; let dy = r * 1.5
    for a in range(0, 56) {
      for b in range(0, 42) {
        let cx = 68 + i * 510 + a * dx + (if calc.rem(b, 2) == 1 { dx / 2 } else { 0 })
        let cy = 15 + b * dy
        if cx > 554 + i * 510 or cy > 589 { continue }
        let t = (cx - (80 + i * 510)) / 450 * 15000
        let s = (560 - cy) / 500
        // 三种变换下 sd 的典型上界与密度分布
        let smax = if i == 0 { 0.08 + 0.85 * calc.exp(-((t - 5200) * (t - 5200)) / 9000000) + 0.10 * calc.exp(-((t - 13000) * (t - 13000)) / 12000000) } else if i == 1 { 0.05 + 0.10 * calc.exp(-((t - 5000) * (t - 5000)) / 3000000) + 0.06 * calc.exp(-((t - 12000) * (t - 12000)) / 15000000) } else { 0.015 + 0.09 * calc.exp(-((t - 8500) * (t - 8500)) / 8000000) }
        let dens = calc.exp(-((s - smax * 0.45) * (s - smax * 0.45)) / (2 * (smax * 0.30 + 0.02) * (smax * 0.30 + 0.02))) * (if t > 300 { 1 } else { 0.4 }) * calc.exp(-((t - 6500) * (t - 6500)) / 26000000)
        if s < smax + 0.03 and dens > 0.14 {
          let q = calc.min(1, dens / 0.85)
          let col = if q > 0.8 { rgb("#0A2E55") } else if q > 0.5 { rgb("#1C5A94") } else if q > 0.3 { rgb("#4C8FBD") } else { rgb("#9FC5DE") }
          dot(u, cx, cy, r: 4.6, fill: col)
        }
      }
    }
    // 红色平滑趋势线（按原图形态取控制点，折线加密）
    let ctrl = if i == 0 { ((0, 0), (1200, 0), (2200, 0), (3000, 0.22), (3800, 0.58), (4500, 0.72), (5200, 0.78), (6000, 0.70), (7000, 0.48), (8500, 0.28), (10000, 0.18), (12000, 0.165), (13500, 0.17), (14500, 0.18)) } else if i == 1 { ((0, 0), (1800, 0), (2600, 0), (3200, 0.09), (4000, 0.14), (5000, 0.16), (6000, 0.145), (7000, 0.15), (8500, 0.17), (10000, 0.16), (12000, 0.155), (13500, 0.16), (14500, 0.17)) } else { ((0, 0), (2500, 0), (3000, 0.01), (3800, 0.02), (4300, 0.01), (5000, 0.005), (6000, 0.03), (7200, 0.075), (8200, 0.10), (9500, 0.09), (11500, 0.088), (13500, 0.095), (14500, 0.10)) }
    let pts = ()
    for (tx, ty) in ctrl { pts.push((fx(i, tx), fy(ty))) }
    pl(u, pts, stroke: 1.4pt + rgb("#E41A1C"))
  }
})
