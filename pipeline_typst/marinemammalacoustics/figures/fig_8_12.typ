// 图 8.12：海象水下行为听力图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 562
#let H = 406
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  sp-panel(P, 95, 55, 500, 330, xmin: 0.1, xmax: 100, ymin: 40, ymax: 140, xt: (0.1, 1, 10, 100), xl: ("0.1", "1", "10", "100"), yt: (40, 60, 80, 100, 120, 140), yl: ("40", "60", "80", "100", "120", "140"), xlab: "频率 (kHz)", ylab: "阈值 (dB re 1 μPa)", gray: false, xlog: true, fs: 5.5pt)
  curve(P, ((118.8, 110.0), (189.4, 165.0), (270.6, 214.5), (351.9, 253.0), (418.7, 280.5), (459.4, 269.5), (486.9, 214.5)), n: 6, paint: luma(30), thick: 0.8pt, dash: none)
  curve(P, ((135.6, 132.0), (216.9, 181.5), (294.4, 225.5), (365.0, 258.5), (429.4, 275.0), (470.1, 247.5), (493.8, 178.8)), n: 6, paint: luma(65), thick: 0.8pt, dash: "dashed")
  curve(P, ((95.0, 88.0), (176.3, 143.0), (253.8, 192.5), (335.1, 236.5), (405.6, 264.0), (453.2, 247.5), (479.1, 192.5)), n: 6, paint: luma(100), thick: 0.8pt, dash: "dotted")
})
