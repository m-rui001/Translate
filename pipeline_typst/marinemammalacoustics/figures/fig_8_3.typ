// 图 8.3：听觉诱发电位（AEP）输入-输出函数
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 562
#let H = 400
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  sp-panel(P, 95, 55, 500, 330, xmin: 15, xmax: 80, ymin: -6, ymax: 4, xt: (), xl: ("20", "30", "40", "50", "60", "70"), yt: (0,), yl: ("−6", "−4", "−2", "0", "2", "4"), xlab: "刺激级 (dB re 1 μPa)", ylab: "AEP 振幅 (μV)", gray: false, xlog: true, fs: 5.5pt)
  circ(P, 164.6, 319.0, 2.6, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 187.7, 253.0, 2.6, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 218.6, 187.0, 2.6, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 246.0, 154.0, 2.6, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 262.7, 231.0, 2.6, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 285.8, 176.0, 2.6, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 306.8, 220.0, 2.6, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 332.3, 181.5, 2.6, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 360.8, 159.5, 2.6, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 386.3, 143.0, 2.6, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 409.3, 140.2, 2.6, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 430.4, 132.0, 2.6, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 449.8, 123.8, 2.6, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 300.0, 198.0, 2.6, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 376.4, 154.0, 2.6, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 395.8, 137.5, 2.6, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 422.2, 143.0, 2.6, fill: white, stroke: luma(40), sw: 0.6pt)
  circ(P, 438.3, 137.5, 2.6, fill: white, stroke: luma(40), sw: 0.6pt)
  ln(P, ((164.6, 297.0), (278.3, 192.5), (360.8, 156.8), (449.8, 137.5)), paint: luma(35), thick: 0.9pt, dash: none)
  tx(P, 330, 300, "r² = 0.71, p < 0.001", size: 6pt)
})
