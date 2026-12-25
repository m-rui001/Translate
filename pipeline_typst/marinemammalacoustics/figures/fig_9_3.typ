// 图 9.3：TTS 与暴露时间对数关系
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 562
#let H = 396
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  sp-panel(P, 95, 55, 500, 330, xmin: 0.2, xmax: 100, ymin: 0, ymax: 90, xt: (1, 10, 100), xl: ("", "", ""), yt: (0, 20, 40, 60, 80), yl: ("0", "20", "40", "60", "80"), xlab: "log (time)", ylab: "暂时性阈值偏移 TTS (dB)", gray: false, xlog: true, fs: 5.5pt)
  tx(P, 85, 315, "×", size: 9pt)
  ln(P, ((170, 55), (170, 330)), paint: ink, thick: 0.8pt, dash: "dashed")
  circ(P, 95.4, 281.1, 3, fill: white, stroke: ink, sw: 0.7pt)
  circ(P, 96.2, 253.6, 3, fill: white, stroke: ink, sw: 0.7pt)
  circ(P, 97.4, 220.0, 3, fill: white, stroke: ink, sw: 0.7pt)
  circ(P, 98.7, 183.3, 3, fill: white, stroke: ink, sw: 0.7pt)
  circ(P, 100.3, 146.7, 3, fill: white, stroke: ink, sw: 0.7pt)
  box(P, 92.4, 284.2, 98.4, 290.2, fill: white, stroke: ink, sw: 0.7pt)
  box(P, 93.6, 253.7, 99.6, 259.7, fill: white, stroke: ink, sw: 0.7pt)
  box(P, 94.8, 238.4, 100.8, 244.4, fill: white, stroke: ink, sw: 0.7pt)
  box(P, 96.1, 210.9, 102.1, 216.9, fill: white, stroke: ink, sw: 0.7pt)
  box(P, 97.3, 198.7, 103.3, 204.7, fill: white, stroke: ink, sw: 0.7pt)
  poly(P, ((95.4, 260.7), (91.9, 253.7), (98.9, 253.7)), fill: white, stroke: ink, sw: 0.7pt)
  poly(P, ((96.6, 217.9), (93.1, 210.9), (100.1, 210.9)), fill: white, stroke: ink, sw: 0.7pt)
  poly(P, ((97.8, 196.5), (94.3, 189.5), (101.3, 189.5)), fill: white, stroke: ink, sw: 0.7pt)
  poly(P, ((99.1, 165.9), (95.6, 158.9), (102.6, 158.9)), fill: white, stroke: ink, sw: 0.7pt)
  poly(P, ((100.3, 104.8), (96.8, 97.8), (103.8, 97.8)), fill: white, stroke: ink, sw: 0.7pt)
  tx(P, 110, 80, "1 × 40 s", size: 6.5pt, anchor: "west")
  tx(P, 110, 130, "4 × 10 s", size: 6.5pt, anchor: "west")
  tx(P, 110, 175, "1 × 10 s", size: 6.5pt, anchor: "west")
})
