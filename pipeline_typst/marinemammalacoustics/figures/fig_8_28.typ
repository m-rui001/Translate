// 图 8.28：海豹水下与空气中听力图（两联）
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 562
#let H = 828
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  sp-panel(P, 95, 55, 500, 300, xmin: 1, xmax: 200, ymin: 60, ymax: 150, xt: (1, 10, 100), xl: ("1", "10", "100"), yt: (60, 80, 100, 120, 140), yl: ("60", "80", "100", "120", "140"), xlab: "频率 (kHz)", ylab: "阈值 (dB re 1 μPa)", gray: false, xlog: true, fs: 5.5pt, title: "a")
  sp-panel(P, 95, 380, 500, 650, xmin: 1, xmax: 100, ymin: 55, ymax: 80, xt: (1, 10, 100), xl: ("1", "10", "100"), yt: (60, 80), yl: ("55", "60", "65", "70", "75", "80"), xlab: "频率 (kHz)", ylab: "阈值 (dB re 1 μPa)", gray: false, xlog: true, fs: 5.5pt, title: "b")
  curve(P, ((179.0, 142.1), (218.0, 163.9), (271.0, 177.5), (324.0, 191.1), (355.0, 196.6), (377.0, 256.4), (408.0, 136.7)), n: 6, paint: luma(35), thick: 0.8pt, dash: none)
  curve(P, ((179.0, 136.7), (232.0, 142.1), (284.9, 185.7), (341.0, 191.1), (366.8, 202.0), (386.0, 267.3), (408.0, 163.9)), n: 6, paint: luma(35), thick: 0.8pt, dash: "dashed")
  curve(P, ((201.0, 223.8), (254.0, 218.3), (302.0, 240.1), (341.0, 223.8), (366.8, 202.0), (386.0, 163.9), (401.3, 104.0)), n: 6, paint: luma(35), thick: 0.8pt, dash: "dotted")
  curve(P, ((156.0, 407.0), (236.5, 417.8), (297.5, 466.4), (358.5, 477.2), (419.4, 520.4), (455.1, 596.0), (480.4, 552.8)), n: 6, paint: luma(35), thick: 0.8pt, dash: none)
  curve(P, ((156.0, 498.8), (252.6, 450.2), (333.2, 498.8), (378.1, 563.6), (439.0, 520.4), (468.6, 585.2)), n: 6, paint: luma(35), thick: 0.8pt, dash: "dashed")
  curve(P, ((156.0, 531.2), (277.9, 542.0), (338.8, 520.4), (378.1, 585.2), (429.8, 574.4), (462.1, 606.8), (480.4, 531.2)), n: 6, paint: luma(35), thick: 0.8pt, dash: "dotted")
})
