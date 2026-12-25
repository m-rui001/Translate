// 图 2.x —— 两个 Poisson 分布的频数柱状图（原图 640×640，base R 风格）
// 绿色柱（#4C9A00）+ 黑色描边，x = 0,1,2；y 频数 0–50。
#import "/figures/_vec_common.typ": *
#let W = 640
#let H = 640
#let u = 8.5 / W
#let g = rgb("#4C9A00")

#fig(W, H, u, P => {
  let y0 = 473
  let sy = 5.9 // 每单位频数像素
  let x0 = 130
  // 坐标轴（L 形）
  seg(P, x0, y0, 575, y0, sw: 0.9pt)
  seg(P, x0, y0, x0, 165, sw: 0.9pt)
  // 三根柱：频数约 57.8、33.7、6.8
  let hs = (57.8, 33.7, 6.8)
  let xc = (191.5, 351.5, 511.5)
  for k in range(3) {
    box(P, xc.at(k) - 42.5, y0 - hs.at(k) * sy, xc.at(k) + 42.5, y0, fill: g, paint: black, sw: 0.9pt)
  }
  // y 轴刻度 0..50，每 10 一格（竖排标签）
  for v in (0, 10, 20, 30, 40, 50) {
    by-tick(P, x0, y0 - v * sy, str(v), size: 8.5pt, tick: 8)
  }
  // x 轴标签 0,1,2
  for k in range(3) {
    bx-tick(P, xc.at(k), y0, str(k), size: 8.5pt, tick: 0)
  }
}, size: 8pt)
