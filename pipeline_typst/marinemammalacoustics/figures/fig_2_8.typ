// 图 2.8：螳螂虾连续隆隆声 (a, b)
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 398
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 两幅频谱图：(a) 与 (b)
  sp-panel(P, 110, 25, 535, 320, xmin: 0, xmax: 10, ymin: 0, ymax: 2, xt: (0, 2, 4, 6, 8, 10), xl: ("0", "2", "4", "6", "8", "10"), yt: (0, 0.5, 1, 1.5, 2), yl: ("0", "0.5", "1.0", "1.5", "2.0"), xlab: "时间 (s)", ylab: "频率 (kHz)", title: "(a)")
  sp-panel(P, 605, 25, 1030, 320, xmin: 0, xmax: 10, ymin: 0, ymax: 2, xt: (0, 2, 4, 6, 8, 10), xl: ("0", "2", "4", "6", "8", "10"), yt: (0, 0.5, 1, 1.5, 2), yl: ("0", "0.5", "1.0", "1.5", "2.0"), xlab: "时间 (s)", ylab: "频率 (kHz)", title: "(b)")
  // 低频隆隆声带
  for k in range(0, 10) {
    curve(P, ((115, 300 - k * 3), (220, 292 - k * 4), (350, 300 - k * 3), (450, 290 - k * 4), (530, 300 - k * 2)), n: 8, paint: luma(65), thick: 2.5pt)
    curve(P, ((610, 305 - k * 3), (720, 298 - k * 4), (840, 305 - k * 3), (950, 296 - k * 4), (1025, 305 - k * 2)), n: 8, paint: luma(65), thick: 2.5pt)
  }
})
