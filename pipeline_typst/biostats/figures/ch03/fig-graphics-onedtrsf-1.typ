// 图 3.13 —— 第 64 号细胞（E4.5 EPI）探针强度的变换后直方图（原图 560×560，ggplot 风格）
// 深灰柱（#4D4D4D），x=64 E4.5 (EPI)（约 1–14.5），y=count（0–1500）；右偏、主峰 2.5–4.5。
#import "/figures/_vec_common.typ": *
#let W = 560
#let H = 560
#let u = 8 / W
#let rnd(i) = {
  let s = calc.sin(i * 12.9898) * 43758.5453
  s - calc.floor(s)
}

// 轮廓高度函数（count 近似）
#let hv(x) = {
  let a = 1450 * calc.exp(-0.5 * calc.pow((x - 3.5) / 1.05, 2))
  let b = 300 * calc.exp(-0.5 * calc.pow((x - 8.2) / 1.1, 2))
  let c = 110 * calc.exp(-0.5 * calc.pow((x - 11.0) / 1.4, 2))
  let v = a + b + c
  if x < 1.1 or x > 14.6 { 0 } else { v }
}

#fig(W, H, u, P => {
  let px0 = 55
  let px1 = 535
  let py0 = 28
  let py1 = 505
  let x(v) = px0 + (v - 0.5) / 14.8 * (px1 - px0)
  let y(v) = py1 - v / 1650 * (py1 - py0)
  gpanel(P, px0, py0, px1, py1, xg: (x(5), x(10), x(15)), yg: (y(0), y(500), y(1000), y(1500)))
  // 0.2 宽分箱柱
  for k in range(70) {
    let xa = 1.0 + k * 0.2
    let xb = xa + 0.2
    let h = hv((xa + xb) / 2) * (0.86 + 0.28 * rnd(k))
    if h > 15 {
      box(P, x(xa), y(h), x(xb) - 0.4, y(0), fill: rgb("#4D4D4D"), paint: none)
    }
  }
  for v in (5, 10, 15) { t(P, x(v), py1 + 18, str(v), size: 9.5pt, anchor: "center") }
  for v in (0, 500, 1000, 1500) { t(P, px0 - 8, y(v), str(v), size: 9pt, anchor: "end") }
  t(P, 295, 535, "64 E4.5 (EPI)", size: 11.5pt, anchor: "center")
  t(P, 22, 270, "计数", size: 11pt, anchor: "center", rot: 90deg)
}, size: 8pt)
