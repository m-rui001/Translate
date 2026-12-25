// 图 8.29：海豹行为听力图（单面板）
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
  sp-panel(P, 95, 55, 500, 335, xmin: 0.01, xmax: 50, ymin: 60, ymax: 140, xt: (0.01, 0.1, 1, 10), xl: ("0.01", "0.1", "1", "10", "100"), yt: (60, 80, 100, 120, 140), yl: ("60", "80", "100", "120", "140"), xlab: "频率 (kHz)", ylab: "阈值 (dB re 1 μPa)", gray: false, xlog: true, fs: 5.5pt)
  curve(P, ((114.3, 132.0), (160.9, 167.0), (204.5, 188.0), (248.1, 160.0), (281.0, 202.0), (314.0, 286.0), (346.9, 300.0), (366.2, 258.0), (390.5, 237.0), (423.5, 223.0), (451.4, 132.0)), n: 6, paint: luma(30), thick: 0.9pt, dash: none)
})
