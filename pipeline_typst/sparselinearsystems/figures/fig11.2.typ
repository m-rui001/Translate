// 图 11.2 两种排序下的稀疏矩阵非零元分布（手工 CeTZ 重绘）
// 两个方形面板：蓝色点/短划线表示非零元，对角线为主对角，另有上下两组带状块。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 679
#let H = 300
#let width = 17cm
#let u = width / W
#let P(x, y) = (x * u, (H - y) * u)

#set page(width: width, height: H * u, margin: 0pt)
#set text(font: ("Times New Roman",), lang: "en", size: 10pt)

#let blue = rgb("#1F6FB5")
#let S = 277
#let x0s = (10, 376)
#let y0 = 11

// 在归一化坐标 (a,b) 处画一个非零点
#let dot(px, py, a, b, r: 0.75) = {
  draw.circle(P(px + a * S, py + b * S), radius: r * u, fill: blue, stroke: none)
}

#let draw-band-line(px, py, a0, b0, a1, b1, n: 46, thick: 1.0pt) = {
  // 手工排布的短划线（模拟原图点状带）
  for k in range(n) {
    let t0 = k / n
    let t1 = calc.min(1, t0 + 0.55 / n)
    let aa = a0 + (a1 - a0) * t0
    let bb = b0 + (b1 - b0) * t0
    let a2 = a0 + (a1 - a0) * t1
    let b2 = b0 + (b1 - b0) * t1
    draw.line(P(px + aa * S, py + bb * S), P(px + a2 * S, py + b2 * S), stroke: (paint: blue, thickness: thick))
  }
}

#let panel(px, variant) = {
  // 外框
  draw.rect(P(px, y0), P(px + S, y0 + S), stroke: (paint: rgb("#444444"), thickness: 0.8pt))
  // 主对角线
  draw.line(P(px, y0), P(px + S, y0 + S), stroke: (paint: blue, thickness: 1.2pt))
  // 上带 1：从 (0.38,0) 到 (0.60,0.24)
  draw-band-line(px, y0, 0.38, 0.0, 0.60, 0.235, n: 42)
  // 上带 2：从 (0.78,0) 到 (1,0.24)
  draw-band-line(px, y0, 0.78, 0.0, 1.0, 0.24, n: 36)
  // 下带 1：从 (0,0.42) 到 (0.19,0.86)
  draw-band-line(px, y0, 0.0, 0.42, 0.19, 0.86, n: 40)
  // 下带 2：从 (0,0.83) 到 (0.07,1.0)
  draw-band-line(px, y0, 0.0, 0.83, 0.07, 1.0, n: 26)
  // 手工散布的离散非零点（沿各带外侧的点云）
  let scatter = (
    (0.405, 0.015), (0.430, 0.035), (0.455, 0.055), (0.480, 0.070),
    (0.500, 0.090), (0.520, 0.115), (0.545, 0.140), (0.565, 0.160),
    (0.590, 0.185), (0.610, 0.205), (0.450, 0.030), (0.520, 0.075),
    (0.790, 0.010), (0.810, 0.030), (0.830, 0.045), (0.850, 0.065),
    (0.875, 0.080), (0.900, 0.100), (0.925, 0.115), (0.950, 0.135),
    (0.975, 0.155), (0.990, 0.175), (0.830, 0.020), (0.905, 0.070),
    (0.015, 0.440), (0.025, 0.470), (0.035, 0.495), (0.045, 0.525),
    (0.060, 0.555), (0.075, 0.585), (0.090, 0.615), (0.105, 0.640),
    (0.125, 0.665), (0.145, 0.690), (0.160, 0.720), (0.175, 0.755),
    (0.190, 0.790), (0.205, 0.825), (0.060, 0.540), (0.120, 0.640),
    (0.010, 0.850), (0.025, 0.885), (0.040, 0.920), (0.055, 0.955),
    (0.068, 0.985), (0.030, 0.860), (0.045, 0.900), (0.020, 0.910),
  )
  for (a, b) in scatter {
    // 右侧面板略作删减，体现两图略有差异
    if variant == 2 and (a * 100 + b * 37) > 122 { continue }
    dot(px, y0, a, b)
  }
}

#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  panel(x0s.at(0), 1)
  panel(x0s.at(1), 2)
})
