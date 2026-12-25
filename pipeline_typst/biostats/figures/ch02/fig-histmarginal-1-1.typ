// 图 2.20 —— Y 的边际分布直方图（原图 560×560，base R 风格）
// 橙色直方图（#F5A623）+ 黑色描边，近似 Normal(38, 8) 的 10 万个模拟值频数。
#import "/figures/_vec_common.typ": *
#let W = 560
#let H = 560
#let u = 7.5 / W
#let orange = rgb("#F5A623")

// 正态密度（μ=38, σ=8），整体乘以 100000 得到每单位宽度的频数
#let nd(x) = 100000 * calc.exp(-0.5 * ((x - 38) / 8) * ((x - 38) / 8)) / (8 * calc.sqrt(2 * calc.pi))

#fig(W, H, u, P => {
  let x0 = 131 // y 轴
  let y0 = 386.5 // y=0 基线
  let sy = 0.0235 // 每频数单位像素（6000 → 141px）
  // x：10..70 映射到 145..470
  let xp(v) = 145 + (v - 10) * (325 / 60)
  seg(P, x0, y0, 480, y0, sw: 0.9pt)
  seg(P, x0, y0, x0, 143, sw: 0.9pt)
  // 直方图：分箱宽度 1，从 12 到 67
  for v in range(12, 67) {
    let xc = v + 0.5
    let base = nd(xc)
    let noise = 1 + 0.05 * calc.sin(v * 2.7) + 0.035 * calc.sin(v * 5.3 + 0.6)
    let hh = base * noise
    if hh > 1 {
      let xa = xp(v)
      let xb = xp(v + 1)
      box(P, xa + 0.2, y0 - hh * sy, xb - 0.2, y0, fill: orange, paint: black, sw: 0.55pt)
    }
  }
  // y 轴刻度 0,2000,4000,6000（ticks every 2000；标签 0,2000,4000）
  for (v, lab) in ((0, "0"), (2000, "2000"), (4000, "4000"), (6000, "")) {
    seg(P, x0, y0 - v * sy, x0 - 9, y0 - v * sy, sw: 0.8pt)
    if lab != "" { t(P, x0 - 14, y0 - v * sy, lab, size: 9pt, anchor: "center", rot: 90deg) }
  }
  // x 轴刻度 10..70 每 10
  for v in (10, 20, 30, 40, 50, 60, 70) {
    bx-tick(P, xp(v), y0, str(v), size: 9pt, tick: 9)
  }
  t(P, 300, 530, "Y", size: 10pt, anchor: "center")
  t(P, 48, 260, "频数", size: 10pt, anchor: "center", rot: 90deg)
}, size: 8pt)
