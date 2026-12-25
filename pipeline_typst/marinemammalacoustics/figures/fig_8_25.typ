// 图 8.25：齿鲸类 AEP 与行为阈值差异
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 752
#let H = 519
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  sp-panel(P, 95, 55, 680, 440, xmin: 0.2, xmax: 200, ymin: -30, ymax: 40, xt: (1, 10, 100), xl: ("0.2", "1", "10", "100"), yt: (0, 20, 40), yl: ("−30", "−20", "−10", "0", "10", "20", "30", "40"), xlab: "频率 (kHz)", ylab: "AEP 阈值 − 行为阈值 (dB)", gray: false, xlog: true, fs: 5.5pt)
  circ(P, 172.6, 220.0, 4, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 231.3, 247.5, 4, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 290.0, 264.0, 4, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 348.7, 275.0, 4, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 407.4, 291.5, 4, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 460.6, 302.5, 4, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 519.3, 308.0, 4, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 578.0, 297.0, 4, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 621.3, 275.0, 4, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 655.6, 247.5, 4, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 212.4, 198.0, 4, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 324.3, 319.0, 4, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 441.7, 341.0, 4, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 503.9, 330.0, 4, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 562.6, 319.0, 4, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 602.4, 286.0, 4, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 636.7, 253.0, 4, fill: white, stroke: luma(40), sw: 0.6pt)
})
