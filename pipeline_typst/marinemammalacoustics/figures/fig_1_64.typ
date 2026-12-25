// 图 1.64：三维海底地形与声线轨迹（UTM 坐标）
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 562
#let H = 942
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 三维视角：x/y 水平轴与深度轴；海底面及射线束
  // 坐标轴
  arr(P, 70, 850, 520, 850, thick: 0.9pt)
  arr(P, 70, 850, 70, 120, thick: 0.9pt)
  tx(P, 300, 900, "距离，x (km)", size: 9pt)
  tx(P, 30, 480, "深度 (m)", size: 9pt, rot: -90deg)
  // 海底（蓝绿色渐变多边形）
  poly(P, ((80, 700), (180, 560), (300, 600), (380, 500), (470, 560), (520, 470), (520, 760), (430, 800), (330, 730), (200, 790), (100, 750)), fill: rgb("#5fb8c8"), stroke: none)
  poly(P, ((80, 700), (180, 560), (300, 600), (380, 500), (470, 560), (400, 690), (260, 720), (150, 790)), fill: rgb("#2f7fb5"), stroke: none)
  poly(P, ((300, 600), (380, 500), (470, 560), (400, 690)), fill: rgb("#1f5f9c"), stroke: none)
  // 声线路径（红/黑/蓝）
  for k in range(0, 7) {
    let x0 = 120 + k * 52
    let y0 = 200 + k * 22
    curve(P, ((x0, y0), (x0 + 40, 330 + k * 20), (x0 + 20, 460 + k * 22), (x0 + 80, 560 + k * 18), (x0 + 40, 660 + k * 15)), n: 8, paint: if calc.rem(k, 3) == 0 { red } else if calc.rem(k, 3) == 1 { ink } else { blu }, thick: 0.9pt)
  }
  // 声源/接收点
  circ(P, 120, 200, 7, fill: red, stroke: none)
  tx(P, 130, 180, "声源", size: 8pt, fill: red, anchor: "west")
  // 深度刻度
  for (k, v) in enumerate(("0", "2000", "4000", "6000")) {
    let yy = 850 - k / 3 * 730
    ln(P, ((70, yy), (62, yy)), thick: 0.6pt)
    tx(P, 56, yy, v, size: 8pt, anchor: "east")
  }
})
