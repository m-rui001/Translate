// 图 1.59：3.5 kg 装药在 20 m 深度爆炸周围的空化区
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 559
#let H = 195
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 空化区（斜线填充）剖面图
  let x0 = 58
  let x1 = 520
  let y0 = 48
  let y1 = 155
  // 空化区轮廓：上边界近水平，下边界向下弯曲
  let top = ((x0, 62), (180, 58), (320, 62), (430, 75), (495, 100), (512, 118))
  let bot = ((512, 118), (480, 135), (400, 140), (300, 138), (200, 138), (120, 138), (x0, 140))
  let region = top + bot.slice(1)
  poly(P, region, fill: rgb("#f0f0f0"), stroke: ink, sw: 1pt)
  // 斜线填充（裁剪在区域内近似）
  for k in range(0, 38) {
    let xs = x0 + k * 12
    let xe = xs + 85
    if xe > x1 { xe = x1 }
    let ys = if xs < 430 { 60 + 6 * (xs / x0 * 0) } else { 60 + (xs - 430) * 0.36 }
    let ye = if xe < 430 { 139 } else { 120 }
    ln(P, ((xs, calc.min(140, ys + 30)), (calc.min(x1, xs + 45), ye)), paint: luma(80), thick: 0.5pt)
  }
  // 坐标轴
  ln(P, ((x0, 48), (x0, 175)), thick: 1pt)
  ln(P, ((x0, 48), (520, 48)), thick: 1pt)
  arr(P, x0, 48, 530, 48, thick: 1pt)
  for (k, v) in enumerate(("0", "100", "200", "300", "400", "500", "600", "700", "800")) {
    let xx = x0 + k / 8 * (510 - x0)
    ln(P, ((xx, 48), (xx, 42)), thick: 0.8pt)
    tx(P, xx, 34, v, size: 8pt)
  }
  for (k, v) in enumerate(("0", "10", "20")) {
    let yy = 48 + k / 2 * 127
    ln(P, ((x0, yy), (50, yy)), thick: 0.8pt)
    tx(P, 44, yy, v, size: 8pt, anchor: "east")
  }
  tx(P, 290, 12, "水平距离 (ft)", size: 10pt, weight: "bold")
  tx(P, 18, 110, "深度 (ft)", size: 9pt, rot: -90deg, weight: "bold")
  tx(P, 300, 108, "空化区", size: 11pt, weight: "bold")
})
