// 图 8.33：齿鲸类临界比比较
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 562
#let H = 832
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  sp-panel(P, 95, 55, 500, 330, xmin: 100, xmax: 100000, ymin: 5, ymax: 55, xt: (100, 1000), xl: ("100", "1000", "10000", "100000"), yt: (20, 40), yl: ("10", "20", "30", "40", "50"), xlab: "频率 (Hz)", ylab: "临界比 (dB)", gray: false, xlog: true, fs: 5.5pt, title: "a")
  circ(P, 126.1, 286.0, 3.0, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 131.7, 269.5, 3.0, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 176.3, 264.0, 3.0, fill: luma(50), stroke: luma(40), sw: 0.6pt)
  circ(P, 225.1, 247.5, 3.0, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 230.7, 231.0, 3.0, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 248.0, 253.0, 3.0, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 298.2, 231.0, 3.0, fill: luma(50), stroke: luma(40), sw: 0.6pt)
  circ(P, 303.8, 214.5, 3.0, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 347.0, 198.0, 3.0, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 369.9, 203.5, 3.0, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 375.5, 187.0, 3.0, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 420.1, 181.5, 3.0, fill: luma(50), stroke: luma(40), sw: 0.6pt)
  circ(P, 468.9, 148.5, 3.0, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 474.5, 132.0, 3.0, fill: white, stroke: luma(40), sw: 0.6pt)
  sp-panel(P, 95, 430, 500, 700, xmin: 100, xmax: 100000, ymin: 5, ymax: 55, xt: (100, 1000), xl: ("100", "1000", "10000", "100000"), yt: (20, 40), yl: ("10", "20", "30", "40", "50"), xlab: "频率 (Hz)", ylab: "临界比 (dB)", gray: false, xlog: true, fs: 5.5pt, title: "b")
  circ(P, 126.1, 646.0, 3.0, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 131.7, 629.8, 3.0, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 176.3, 624.4, 3.0, fill: luma(50), stroke: luma(40), sw: 0.6pt)
  circ(P, 225.1, 640.6, 3.0, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 230.7, 624.4, 3.0, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 248.0, 613.6, 3.0, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 298.2, 592.0, 3.0, fill: luma(50), stroke: luma(40), sw: 0.6pt)
  circ(P, 303.8, 575.8, 3.0, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 347.0, 592.0, 3.0, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 369.9, 565.0, 3.0, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 375.5, 548.8, 3.0, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 420.1, 543.4, 3.0, fill: luma(50), stroke: luma(40), sw: 0.6pt)
  circ(P, 468.9, 543.4, 3.0, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 474.5, 527.2, 3.0, fill: white, stroke: luma(40), sw: 0.6pt)
})
