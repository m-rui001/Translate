// 图 2.21 —— 后验分布模拟直方图与 Beta 理论密度（原图 560×560，base R 风格）
// 绿色直方图（#3C8D0D）为后验模拟值；黑色曲线为理论 Beta 密度（峰值约 30）。
#import "/figures/_vec_common.typ": *
#let W = 560
#let H = 560
#let u = 7.5 / W
#let green = rgb("#3C8D0D")

// 理论后验 Beta(alpha=90, beta=610) 密度（ln 归一化常数 269.8246）
#let bdens(p) = calc.exp(269.8246 + 89 * calc.ln(p) + 609 * calc.ln(1 - p))

#fig(W, H, u, P => {
  let x0 = 131 // y 轴
  let y0 = 386.5 // y=0 基线
  let sy = 7.74 // 每密度单位像素（25 → 193.5）
  // x：0.08..0.16 对应 145..445
  let xp(p) = 145 + (p - 0.08) * (300 / 0.08)
  seg(P, x0, y0, 510, y0, sw: 0.9pt)
  seg(P, x0, y0, x0, 150, sw: 0.9pt)
  // 直方图：35 个分箱（0.082..0.176），高度由理论密度加确定性抽样波动近似
  let nb = 35
  let a = 0.083
  let b = 0.176
  let bw = (b - a) / nb
  for k in range(nb) {
    let pc = a + (k + 0.5) * bw
    let base = bdens(pc) * 0.97
    let noise = 1 + 0.10 * calc.sin(k * 2.9) + 0.06 * calc.sin(k * 6.3 + 0.7)
    let hh = calc.max(0, base * noise)
    let xa = xp(a + k * bw)
    let xb = xp(a + (k + 1) * bw)
    box(P, xa + 0.2, y0 - hh * sy, xb - 0.2, y0, fill: green, paint: black, sw: 0.6pt)
  }
  // 理论密度曲线
  let pts = ()
  for k in range(120) {
    let p = 0.082 + k * (0.176 - 0.082) / 119
    pts.push((xp(p), y0 - bdens(p) * sy))
  }
  ln(P, pts, paint: black, sw: 1.7pt)
  // y 轴刻度 0,5,15,25（ticks every 5, 只标 0,5,15,25）
  for (v, lab) in ((0, "0"), (5, "5"), (10, ""), (15, "15"), (20, ""), (25, "25")) {
    seg(P, x0, y0 - v * sy, x0 - 9, y0 - v * sy, sw: 0.8pt)
    if lab != "" { t(P, x0 - 14, y0 - v * sy, lab, size: 9pt, anchor: "center", rot: 90deg) }
  }
  // x 轴刻度 0.08,0.12,0.16
  for v in (0.08, 0.12, 0.16) {
    bx-tick(P, xp(v), y0, str(v), size: 9pt, tick: 9)
  }
  t(P, 320, 535, "后验 p", size: 10pt, anchor: "center")
  t(P, 48, 260, "密度", size: 10pt, anchor: "center", rot: 90deg)
}, size: 8pt)
