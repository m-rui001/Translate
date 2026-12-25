// ============================================================
//  ch5_fig5_4_6 —— 图 5.4（6/6）t = 50.18 s 时细胞簇膜电位（细胞分辨）
//  原图 725×554 px。与 5_4_5 同一时刻，每个细胞带独立边界线；
//  底部有一个尚未完全去极化的橙色细胞。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_plot.typ": *

#let W = 725
#let H = 554
#let u = 11.5cm / W
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", lang: "zh", region: "cn")

#let vcol(v) = {
  let t = calc.max(0, calc.min(1, (v + 70) / 60))
  if t < 0.25 { rgb(int(calc.round(58 + (48 - 58) * t * 4)), 58, 255) }
  else if t < 0.5 { let f = (t - 0.25) * 4; rgb(int(calc.round(48 + 10 * f)), int(calc.round(192 + 16 * f)), int(calc.round(240 - 182 * f))) }
  else if t < 0.68 { let f = (t - 0.5) / 0.18; rgb(int(calc.round(58 + 182 * f)), int(calc.round(208 + 16 * f)), int(calc.round(58 - 26 * f))) }
  else if t < 0.85 { let f = (t - 0.68) / 0.17; rgb(240, int(calc.round(224 - 180 * f)), int(calc.round(32 - 10 * f))) }
  else { rgb(255, 44, 22) }
}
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
// 去极化背景；底部中央一个橙色（未完全去极化）细胞
#let val-fn(x, y) = {
  let d = calc.sqrt((x - 300) * (x - 300) + (y - 250) * (y - 250))
  -10 - 22 * calc.max(0, calc.min(1, (d - 120) / 260))
}
#let cluster(cell-stroke: true) = {
  for gy in range(11) {
    for gx in range(13) {
      let jx = calc.rem(gx * 17 + gy * 29, 15) - 7
      let jy = calc.rem(gx * 31 + gy * 11, 15) - 7
      let x = 46 + gx * 39 + jx
      let y = 78 + gy * 41 + jy
      let dx = (x - 282) / 232
      let dy = (y - 292) / 204
      if dx * dx + dy * dy < 1.0 {
        let v = val-fn(x, y)
        // 底部中央特殊细胞（橙黄）
        if calc.abs(x - 286) < 20 and calc.abs(y - 462) < 22 { v = -28 }
        draw.circle(p-pt(x, y, u), radius: 20 * u, fill: vcol(v), stroke: 0.8pt + rgb("#5a1a10"))
      }
    }
  }
}

#context canvas({
  p-rect(u, 0, 0, W, H, fill: white)
  cluster()
  colorbar(568, 34, 598, 506)
  p-text(u, 300, 24, [t = 50.18 s], size: 15pt, weight: "bold")
  p-text(u, 702, 270, [膜电位 (mV)], size: 13pt, angle: -90deg)
})
