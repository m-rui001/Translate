// 图 4.x —— T 细胞表达量 M3[, 12] 的直方图（原图 1800×1800，R base 风格）
// 白底黑柱，峰值在 0.15 附近（约 720），左侧长尾至 -6；标题 "直方图 of M3[, 12]"。
#import "/figures/_vec_common.typ": *
#let W = 1800
#let H = 1800
#let u = 14 / W
#let rnd(i) = {
  let s = calc.sin(i * 12.9898) * 43758.5453
  s - calc.floor(s)
}

#fig(W, H, u, P => {
  let px0 = 275
  let px1 = 1620
  let py0 = 390
  let py1 = 1500
  let x(v) = px0 + (v + 6.5) / 11.6 * (px1 - px0)
  let y(v) = py1 - v / 740 * (py1 - py0)
  // 直方图柱（约 110 个分箱，宽 0.1）
  for k in range(120) {
    let v = -6.2 + k * 0.1
    // 右偏：以 0.2 为中心的偏正态 + 左侧长尾
    let h = 735 * calc.exp(-0.5 * calc.pow((v - 0.18) / 0.42, 2))
    if v < 0 { h *= calc.exp(-0.22 * calc.pow(calc.abs(v - 0.18) / 1.0, 1.15)) }
    h *= 0.90 + 0.18 * rnd(k)
    if h > 2 {
      box(P, x(v), y(h), x(v + 0.1) - 0.4, y(0), fill: rgb("#4D4D4D"), paint: black, sw: 0.5pt)
    }
  }
  // 坐标轴
  seg(P, px0, py1, px1, py1, paint: black, sw: 2pt)
  seg(P, px0, py1, px0, py0 - 30, paint: black, sw: 2pt)
  for v in (-6, -4, -2, 0, 2, 4) {
    seg(P, x(v), py1, x(v), py1 + 14, paint: black, sw: 2pt)
    t(P, x(v), py1 + 42, str(v), size: 24pt, anchor: "center")
  }
  for v in (0, 100, 200, 300, 400, 500, 600, 700) {
    seg(P, px0, y(v), px0 - 14, y(v), paint: black, sw: 2pt)
    t(P, px0 - 22, y(v), str(v), size: 24pt, anchor: "end")
  }
  t(P, 940, 1648, "M3[, 12]", size: 28pt, anchor: "center")
  t(P, 150, 950, "频数", size: 28pt, anchor: "center", rot: 90deg)
  t(P, 950, 150, "直方图 of M3[, 12]", size: 34pt, anchor: "center", weight: "bold")
}, size: 10pt, font: ("Arial", "Noto Sans SC"))
