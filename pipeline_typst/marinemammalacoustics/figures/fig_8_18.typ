// 图 8.18：西印度海牛行为听力图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 562
#let H = 388
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  sp-panel(P, 95, 55, 500, 320, xmin: 0.02, xmax: 60, ymin: 40, ymax: 140, xt: (0.1, 1, 10), xl: ("0.02", "0.1", "1", "10", "60"), yt: (40, 60, 80, 100, 120, 140), yl: ("40", "60", "80", "100", "120", "140"), xlab: "频率 (kHz)", ylab: "阈值 (dB re 1 μPa)", gray: false, xlog: true, fs: 5.5pt)
  curve(P, ((141.4, 108.0), (211.5, 161.0), (274.8, 208.7), (328.0, 245.8), (383.5, 267.0), (429.9, 251.1), (464.9, 208.7), (485.4, 161.0)), n: 6, paint: luma(30), thick: 0.8pt, dash: none)
  curve(P, ((165.1, 129.2), (232.0, 176.9), (292.9, 219.3), (348.5, 251.1), (398.1, 261.7), (439.1, 240.5), (468.2, 192.8)), n: 6, paint: luma(65), thick: 0.8pt, dash: "dashed")
  curve(P, ((115.5, 81.5), (196.9, 134.5), (257.8, 182.2), (313.4, 219.3), (374.3, 240.5), (418.6, 224.6), (455.7, 176.9)), n: 6, paint: luma(100), thick: 0.8pt, dash: "dotted")
})
