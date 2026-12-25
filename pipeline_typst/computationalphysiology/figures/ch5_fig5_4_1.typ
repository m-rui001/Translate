// ============================================================
//  ch5_fig5_4_1 —— 图 5.4（1/6）t = 50.00 s 时细胞簇膜电位（连续场）
//  原图 723×549 px。左侧为蓝色分叶状细胞团，右侧竖直色标
//  −70 → −10（mV）；顶部标题 “t = 50.00 s”。
//  细胞团与色标以矢量色块示意近似（初始时刻全场均一深蓝）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_plot.typ": *

#let W = 723
#let H = 549
#let u = 11.5cm / W
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", lang: "zh", region: "cn")

#let blue = rgb("#3a3aff")
#let red = rgb("#ff2a1a")
#let green = rgb("#3ad03a")
#let yellow = rgb("#f0e020")
#let cyan = rgb("#30c0f0")

// 电位 → 颜色（−70 蓝 → −50 青 → −30 绿 → −20 黄 → −10 红）
#let vcol(v) = {
  let t = calc.max(0, calc.min(1, (v + 70) / 60))
  if t < 0.25 { rgb(int(calc.round(58 + (48 - 58) * t * 4)), 58, 255) }
  else if t < 0.5 { let f = (t - 0.25) * 4; rgb(int(calc.round(48 + 10 * f)), int(calc.round(192 + 16 * f)), int(calc.round(240 - 182 * f))) }
  else if t < 0.68 { let f = (t - 0.5) / 0.18; rgb(int(calc.round(58 + 182 * f)), int(calc.round(208 + 16 * f)), int(calc.round(58 - 26 * f))) }
  else if t < 0.85 { let f = (t - 0.68) / 0.17; rgb(240, int(calc.round(224 - 180 * f)), int(calc.round(32 - 10 * f))) }
  else { rgb(255, 44, 22) }
}

// 色标
#let colorbar(x0, y0, x1, y1) = {
  let steps = 120
  for i in range(steps) {
    let t = 1 - i / (steps - 1)
    let v = -70 + t * 60
    draw.rect(p-pt(x0, y0 + i * (y1 - y0) / steps, u), p-pt(x1, y0 + (i + 1) * (y1 - y0) / steps, u), fill: vcol(v), stroke: none)
  }
  draw.rect(p-pt(x0, y0, u), p-pt(x1, y1, u), fill: none, stroke: 0.7pt + rgb("#333333"))
  for k in range(7) {
    let v = -70 + k * 10
    let yy = y1 - k / 6 * (y1 - y0)
    draw.line(p-pt(x1, yy, u), p-pt(x1 + 5, yy, u), stroke: 0.7pt + rgb("#333333"))
    p-text(u, x1 + 8, yy, str(v), size: 7.4pt, anchor: "west")
  }
}

// 细胞团（由若干圆形细胞拼成）
#let cluster(val-fn, cell-stroke: false, rad: 23) = {
  for gy in range(11) {
    for gx in range(13) {
      let jx = calc.rem(gx * 17 + gy * 29, 15) - 7
      let jy = calc.rem(gx * 31 + gy * 11, 15) - 7
      let x = 46 + gx * 39 + jx
      let y = 78 + gy * 41 + jy
      let dx = (x - 282) / 232
      let dy = (y - 292) / 204
      let d = dx * dx + dy * dy
      if d < 1.0 {
        draw.circle(p-pt(x, y, u), radius: rad * u, fill: vcol(val-fn(x, y)), stroke: if cell-stroke { 0.7pt + rgb("#1a2a5a") } else { none })
      }
    }
  }
}

#context canvas({
  p-rect(u, 0, 0, W, H, fill: white)
  cluster((x, y) => -70, cell-stroke: false, rad: 27)
  colorbar(566, 34, 596, 506)
  p-text(u, 300, 24, [t = 50.00 s], size: 15pt, weight: "bold")
  p-text(u, 700, 270, [膜电位 (mV)], size: 13pt, angle: -90deg)
})
