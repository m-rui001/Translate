// 图 3.11 —— 第 20 号细胞（E3.25）的探针信号强度直方图（原图 560×400，ggplot 风格）
// 深灰色柱（#4D4D4D），单峰右偏，主峰位于 3–4，长尾延伸至约 14；y 轴为 count。
#import "/figures/_vec_common.typ": *
#let W = 560
#let H = 400
#let u = 8 / W
#let dark = rgb("#4D4D4D")

// 拟合原图直方图高度的双峰 + 长尾模型
#let hv(x) = {
  let p1 = 2100 * calc.exp(-0.5 * ((x - 3.25) / 0.78) * ((x - 3.25) / 0.78))
  let p2 = 480 * calc.exp(-0.5 * ((x - 7.4) / 1.75) * ((x - 7.4) / 1.75))
  let p3 = 120 * calc.exp(-0.5 * ((x - 10.4) / 1.75) * ((x - 10.4) / 1.75))
  calc.max(8, p1 + p2 + p3)
}

#fig(W, H, u, P => {
  let px0 = 55
  let px1 = 548
  let py0 = 16
  let py1 = 315
  let x(v) = 70 + (v - 0.5) * 30.0 // 0.5..15.5
  let y(v) = 305 - v * 0.132 // 0..2100
  gpanel(P, px0, py0, px1, py1, xg: (x(5), x(10), x(15)), yg: (y(0), y(500), y(1000), y(1500), y(2000)))
  // 分箱宽 0.2，从 0.8 到 14.8
  for k in range(70) {
    let xa = 0.8 + k * 0.2
    let xb = xa + 0.2
    let hh = hv((xa + xb) / 2)
    if hh > 10 {
      box(P, x(xa) + 0.3, y(hh), x(xb) - 0.3, y(0), fill: dark, paint: none)
    }
  }
  for (v, lab) in ((0, "0"), (500, "500"), (1000, "1000"), (1500, "1500"), (2000, "2000")) {
    t(P, px0 - 8, y(v), lab, size: 9pt, anchor: "end")
  }
  for v in (5, 10, 15) {
    t(P, x(v), py1 + 18, str(v), size: 9.5pt, anchor: "center")
  }
  t(P, 300, 378, "20 E3.25", size: 11pt, anchor: "center")
  t(P, 22, 160, "计数", size: 11pt, anchor: "center", rot: 90deg)
}, size: 8pt)
