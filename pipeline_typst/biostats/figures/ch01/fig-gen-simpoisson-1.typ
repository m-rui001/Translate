// 图 1.5 —— 对 B(10000, 1e-4) 做 300000 次模拟所得计数的频率直方图（原图 1120×880）
// 淡紫色柱（lavender）+ 黑色描边，近似 Poisson(1) 形状；y 轴计数 0–50000。
#import "/figures/_vec_common.typ": *
#let W = 1120
#let H = 880
#let u = 10.5 / W
#let lav = rgb("#E6E6FA")

// 各整数计数 k=0..18 的频数（按原图量取）
#let cnt = (2200, 10500, 25000, 42000, 52000, 51800, 43800, 31000, 19200, 10800, 6000, 3000, 1400, 600, 250, 100, 45, 20, 8)

#fig(W, H, u, P => {
  let x0 = 131
  let y0 = 710
  let ymax = 53000
  let sy = (y0 - 118) / ymax
  let xc(k) = 184 + 45.3 * k
  let bw = 17.5
  // 坐标轴
  seg(P, x0, y0, 1025, y0, sw: 0.9pt)
  seg(P, x0, y0, x0, 120, sw: 0.9pt)
  // 直方柱
  for k in range(cnt.len()) {
    let top = y0 - cnt.at(k) * sy
    box(P, xc(k) - bw, top, xc(k) + bw, y0, fill: lav, paint: black, sw: 0.8pt)
  }
  // y 轴刻度
  for i in range(6) {
    let v = i * 10000
    let lab = if v == 0 { "0" } else { str(v) }
    by-tick(P, x0, y0 - v * sy, lab, size: 8.5pt, tick: 9)
  }
  // x 轴标签：0..10 逐个，之后 12,14,16,18
  let xl = (0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 12, 14, 16, 18)
  for k in xl {
    bx-tick(P, xc(k), y0, str(k), size: 8.5pt, tick: 0)
  }
}, size: 8pt)
