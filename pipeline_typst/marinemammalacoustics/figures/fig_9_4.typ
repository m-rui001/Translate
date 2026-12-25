// 图 9.4：TTS 随测试频率偏移的变化
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 562
#let H = 471
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  sp-panel(P, 85, 55, 500, 330, xmin: -1.5, xmax: 2, ymin: 0, ymax: 30, xt: (-1.5, -1.0, -0.5, 0.0, 0.5, 1.0, 1.5, 2.0), xl: ("−1.5", "−1.0", "−0.5", "0.0", "0.5", "1.0", "1.5", "2.0"), yt: (0, 10, 20, 30), yl: ("0", "10", "20", "30"), xlab: "octave re: exposure center frequency", ylab: "暂时性阈值偏移 TTS (dB)", gray: false, fs: 5.5pt)
  ln(P, ((300, 55), (300, 330)), paint: ink, thick: 0.8pt)
  ln(P, ((225, 70), (225, 300)), paint: ink, thick: 0.7pt, dash: "dashed")
  arr(P, 222, 300, 222, 70, paint: ink, thick: 0.7pt)
  circ(P, 235, 245, 3, fill: white, stroke: ink, sw: 0.7pt)
  circ(P, 260, 195, 3, fill: white, stroke: ink, sw: 0.7pt)
  circ(P, 286, 240, 3, fill: white, stroke: ink, sw: 0.7pt)
  circ(P, 345, 155, 3, fill: white, stroke: ink, sw: 0.7pt)
  circ(P, 365, 95, 3, fill: white, stroke: ink, sw: 0.7pt)
  circ(P, 380, 150, 3, fill: white, stroke: ink, sw: 0.7pt)
  circ(P, 420, 190, 3, fill: white, stroke: ink, sw: 0.7pt)
  circ(P, 445, 220, 3, fill: white, stroke: ink, sw: 0.7pt)
  circ(P, 460, 230, 3, fill: white, stroke: ink, sw: 0.7pt)
  circ(P, 430, 255, 3, fill: white, stroke: ink, sw: 0.7pt)
  box(P, 232, 222, 238, 228, fill: white, stroke: ink, sw: 0.7pt)
  box(P, 257, 207, 263, 213, fill: white, stroke: ink, sw: 0.7pt)
  box(P, 327, 122, 333, 128, fill: white, stroke: ink, sw: 0.7pt)
  box(P, 377, 177, 383, 183, fill: white, stroke: ink, sw: 0.7pt)
  box(P, 432, 212, 438, 218, fill: white, stroke: ink, sw: 0.7pt)
  box(P, 447, 247, 453, 253, fill: white, stroke: ink, sw: 0.7pt)
  poly(P, ((250, 201), (246.5, 208), (253.5, 208)), fill: white, stroke: ink, sw: 0.7pt)
  poly(P, ((300, 226), (296.5, 233), (303.5, 233)), fill: white, stroke: ink, sw: 0.7pt)
  poly(P, ((350, 96), (346.5, 103), (353.5, 103)), fill: white, stroke: ink, sw: 0.7pt)
  poly(P, ((410, 231), (406.5, 238), (413.5, 238)), fill: white, stroke: ink, sw: 0.7pt)
})
