// 图 2.2：1 Hz–100 kHz 主要与局部水下声源频谱
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1120
#let H = 142
#let u = 0.01089
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 横轴频率（对数），纵轴源级；叠加不同声源/噪声机理的谱带
  sp-panel(P, 70, 20, 1080, 105, xmin: 0.1, xmax: 100000, ymin: 0, ymax: 10, xlog: true, xt: (0.1, 1, 10, 100, 1000, 10000, 100000), xl: ("0.1", "1", "10", "100", "10³", "10⁴", "10⁵"), yt: (), xlab: "频率 (Hz)", ylab: "声源级 (dB)", gray: false, title: "水下声源 1 Hz – 100 kHz")
  // 主要区域带
  box(P, 70, 42, 330, 88, fill: rgb("#b7d7c7").transparentize(35%), stroke: none)
  tx(P, 200, 65, "航运/工业", size: 6.5pt)
  box(P, 330, 35, 620, 82, fill: rgb("#b7cfe8").transparentize(35%), stroke: none)
  tx(P, 475, 58, "风与海浪", size: 6.5pt)
  box(P, 620, 50, 860, 98, fill: rgb("#e6c7d9").transparentize(35%), stroke: none)
  tx(P, 740, 74, "降水", size: 6.5pt)
  box(P, 860, 30, 1040, 70, fill: rgb("#f2dfae").transparentize(35%), stroke: none)
  tx(P, 950, 50, "热力", size: 6.5pt)
  // 各声源谱线
  curve(P, ((80, 52), (200, 62), (400, 58), (700, 70), (900, 74)), n: 8, paint: blu, thick: 1pt)
  curve(P, ((80, 34), (250, 40), (500, 46), (800, 55), (1050, 62)), n: 8, paint: grn, thick: 1pt)
  curve(P, ((300, 74), (500, 82), (700, 88), (900, 93), (1060, 95)), n: 8, paint: red, thick: 1pt)
  curve(P, ((520, 88), (680, 92), (860, 97), (1040, 100)), n: 8, paint: gold, thick: 1pt)
  curve(P, ((80, 20), (180, 26), (280, 22), (400, 30), (500, 38)), n: 8, paint: org, thick: 1pt)
  tx(P, 150, 104, "生物", size: 6pt, fill: org)
})
