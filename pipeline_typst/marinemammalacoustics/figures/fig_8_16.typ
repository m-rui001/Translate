// 图 8.16：鳍脚类空气中行为听力图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 562
#let H = 402
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  sp-panel(P, 95, 55, 500, 330, xmin: 0.02, xmax: 60, ymin: -20, ymax: 100, xt: (0.1, 1, 10), xl: ("0.02", "0.1", "1", "10", "60"), yt: (0, 20, 40, 60, 80, 100), yl: ("−20", "0", "20", "40", "60", "80", "100"), xlab: "频率 (kHz)", ylab: "阈值 (dB re 20 μPa)", gray: false, xlog: true, fs: 5.5pt)
  curve(P, ((130.1, 96.2), (196.9, 142.1), (267.0, 181.0), (328.0, 210.8), (383.5, 226.9), (433.1, 220.0), (472.7, 187.9), (490.8, 146.7)), n: 6, paint: luma(30), thick: 0.8pt, dash: none)
  curve(P, ((115.5, 77.9), (185.6, 128.3), (257.8, 169.6), (322.6, 201.7), (374.3, 220.0), (426.4, 210.8), (464.9, 178.8), (485.4, 132.9)), n: 6, paint: luma(65), thick: 0.8pt, dash: "dashed")
  curve(P, ((150.6, 110.0), (222.8, 151.2), (287.6, 187.9), (348.5, 215.4), (398.1, 229.2), (444.4, 215.4), (479.5, 174.2)), n: 6, paint: luma(100), thick: 0.8pt, dash: "dotted")
})
