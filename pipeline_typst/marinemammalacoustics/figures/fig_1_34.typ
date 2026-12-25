// 图 1.34：台湾以东的声线轨迹与海底地形（示意三维图）
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 809
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 三维海底地形与声线轨迹（轴测示意）
  // 侧壁网格
  for i in range(0, 9) {
    let t = i / 8
    ln(P, ((100 + t * 170, 520 - t * 160), (100 + t * 170, 180 - t * 40)), paint: luma(210), thick: 0.5pt)
    ln(P, ((100 + t * 170, 180 - t * 40), (600 + t * 170, 470 - t * 150)), paint: luma(210), thick: 0.5pt)
  }
  // 海底面（蓝绿渐变多边形）
  poly(P, ((95, 470), (360, 330), (610, 470), (930, 330), (700, 640), (430, 520), (300, 690), (95, 530)), fill: rgb("#6fc3d0"), stroke: none)
  poly(P, ((360, 330), (610, 470), (700, 640), (430, 520)), fill: rgb("#3b7cc4"), stroke: none)
  // 岛屿/浅水棕色区域
  poly(P, ((300, 300), (430, 240), (650, 300), (780, 280), (710, 360), (500, 370), (360, 330)), fill: rgb("#c97b4a"), stroke: none)
  // 多组声线束（红/黑/蓝）
  for k in range(0, 7) {
    let x0 = 360 + k * 78
    let pts = ((x0, 360), (x0 - 30, 430 + k * 8), (x0 + 20, 500 + k * 12), (x0 + 55, 560 + k * 8), (x0 + 20, 620 + k * 6))
    curve(P, pts, n: 6, paint: if calc.rem(k, 3) == 0 { red } else if calc.rem(k, 3) == 1 { ink } else { blu }, thick: 0.8pt)
  }
  // 深度轴（左）
  ln(P, ((95, 470), (95, 690)), thick: 0.7pt)
  for (yy, v) in ((470, "−6000"), (510, "−4000"), (550, "−2000"), (590, "0"), (630, "2000"), (670, "4000"), (705, "6000")) {
    ln(P, ((95, yy), (86, yy)), thick: 0.7pt)
    tx(P, 80, yy, v, size: 8pt, anchor: "east")
  }
  tx(P, 55, 560, "深度 (m)", size: 9pt, rot: -90deg)
  // 水平范围轴
  ln(P, ((95, 690), (300, 770)), thick: 0.7pt)
  ln(P, ((300, 770), (720, 690)), thick: 0.7pt)
  for (k, yy) in enumerate((0, 1, 2, 3, 4, 5, 6)) {
    let xx = 130 + k * 30
    ln(P, ((xx, 708 + k * 8), (xx - 8, 714 + k * 8)), thick: 0.6pt)
    tx(P, xx - 4, 730 + k * 8, str(k * 50), size: 8pt)
  }
  tx(P, 230, 770, "距离，x (km)", size: 9pt)
  tx(P, 690, 742, "距离，y (km)", size: 9pt)
  for (k, xx) in enumerate((600, 680, 760, 840)) {
    tx(P, xx, 690 - (xx - 600) * 0.3 + 16, str((k + 3) * 100), size: 8pt)
  }
  // 右侧色标
  box(P, 1040, 40, 1068, 680, fill: rgb("#3b7cc4"), stroke: luma(40), sw: 0.6pt)
  for (i, v) in enumerate(("6000", "4000", "2000", "0", "−2000", "−4000", "−6000")) {
    let yy = 60 + i * 100
    tx(P, 1078, yy, v, size: 8pt, anchor: "west")
  }
})
