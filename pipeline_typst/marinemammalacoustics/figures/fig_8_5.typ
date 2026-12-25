// 图 8.5：齿鲸类水下行为听力图（河豚与鼠海豚等）
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 562
#let H = 797
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  sp-panel(P, 90, 55, 500, 360, xmin: 0.1, xmax: 150, ymin: 0, ymax: 140, xt: (0.1, 1, 10, 100), xl: ("0.1", "1", "10", "100"), yt: (0, 20, 40, 60, 80, 100, 120, 140), yl: ("0", "40", "80", "120"), xlab: "频率 (kHz)", ylab: "阈值 (dB re 1 μPa)", gray: false, xlog: true, fs: 5.5pt, title: "(a)")
  sp-panel(P, 90, 460, 500, 760, xmin: 0.1, xmax: 150, ymin: 0, ymax: 140, xt: (0.1, 1, 10, 100), xl: ("0.1", "1", "10", "100"), yt: (0, 20, 40, 60, 80, 100, 120, 140), yl: ("0", "40", "80", "120"), xlab: "频率 (kHz)", ylab: "阈值 (dB re 1 μPa)", gray: false, xlog: true, fs: 5.5pt, title: "(b)")
  curve(P, ((90.0, 163.9), (180.2, 207.5), (257.9, 240.2), (348.2, 262.0), (425.9, 268.5), (464.8, 251.1), (487.5, 218.4)), n: 6, paint: luma(35), thick: 0.8pt, dash: none)
  curve(P, ((128.9, 142.1), (219.1, 196.6), (309.3, 229.3), (387.0, 240.2), (438.4, 233.6), (477.3, 196.6), (496.1, 163.9)), n: 6, paint: luma(35), thick: 0.8pt, dash: "dashed")
  curve(P, ((180.2, 174.8), (257.9, 218.4), (348.2, 240.2), (409.8, 246.7), (448.6, 229.3), (471.4, 185.7)), n: 6, paint: luma(35), thick: 0.8pt, dash: "dotted")
  curve(P, ((219.1, 153.0), (309.3, 207.5), (387.0, 229.3), (438.4, 218.4), (464.8, 174.8)), n: 6, paint: luma(35), thick: 0.8pt, dash: "dashed")
  curve(P, ((90.0, 142.1), (167.7, 181.4), (241.8, 211.9), (319.5, 229.3), (381.1, 233.6), (418.4, 218.4), (438.4, 185.7)), n: 6, paint: luma(35), thick: 0.8pt, dash: none)
  tx(P, 150, 500, "1  Chinese river dolphin", size: 6pt, anchor: "west")
  tx(P, 150, 525, "2  Amazon river dolphin", size: 6pt, anchor: "west")
  tx(P, 150, 550, "3  Harbor porpoise", size: 6pt, anchor: "west")
  tx(P, 150, 575, "4  Bottlenose dolphin", size: 6pt, anchor: "west")
  tx(P, 150, 600, "5  Beluga", size: 6pt, anchor: "west")
  curve(P, ((180.2, 545.7), (257.9, 592.9), (335.7, 627.1), (399.5, 640.0), (448.6, 631.4), (477.3, 599.3)), n: 6, paint: luma(35), thick: 0.8pt, dash: none)
  curve(P, ((219.1, 556.4), (296.8, 599.3), (370.9, 631.4), (425.9, 648.6), (464.8, 635.7), (487.5, 605.7)), n: 6, paint: luma(35), thick: 0.8pt, dash: "dashed")
  curve(P, ((257.9, 567.1), (335.7, 610.0), (399.5, 642.1), (448.6, 657.1), (477.3, 642.1), (496.1, 614.3)), n: 6, paint: luma(35), thick: 0.8pt, dash: "dotted")
  curve(P, ((309.3, 524.3), (387.0, 577.9), (438.4, 620.7), (471.4, 635.7), (492.0, 627.1)), n: 6, paint: luma(35), thick: 0.8pt, dash: "dashed")
  curve(P, ((151.6, 535.0), (219.1, 577.9), (309.3, 605.7), (387.0, 620.7), (438.4, 610.0), (464.8, 571.4)), n: 6, paint: luma(35), thick: 0.8pt, dash: none)
})
