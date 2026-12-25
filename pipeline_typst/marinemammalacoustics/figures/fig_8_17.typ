// 图 8.17：海獭水中与空气中行为听力图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 562
#let H = 362
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  sp-panel(P, 95, 55, 500, 320, xmin: 0.05, xmax: 40, ymin: 0, ymax: 120, xt: (0.1, 1, 10), xl: ("0.05", "0.1", "1", "10", "40"), yt: (0, 20, 40, 60, 80, 100, 120), yl: ("0", "20", "40", "60", "80", "100", "120"), xlab: "频率 (kHz)", ylab: "阈值 (dB re 20 μPa)", gray: false, xlog: true, fs: 5.5pt)
  curve(P, ((123.5, 81.5), (179.0, 125.7), (245.6, 165.4), (318.5, 200.8), (374.0, 220.6), (416.0, 231.7), (458.0, 214.0), (482.6, 183.1)), n: 6, paint: luma(30), thick: 0.8pt, dash: none)
  curve(P, ((137.0, 99.2), (203.6, 138.9), (263.0, 174.2), (332.0, 205.2), (385.1, 222.8), (427.1, 227.2), (463.8, 205.2), (486.5, 169.8)), n: 6, paint: luma(65), thick: 0.8pt, dash: "dashed")
  curve(P, ((106.0, 66.0), (172.6, 108.0), (234.5, 147.8), (301.1, 183.1), (360.5, 205.2), (409.6, 214.0), (451.6, 196.3)), n: 6, paint: luma(100), thick: 0.8pt, dash: "dotted")
})
