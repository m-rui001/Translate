// 图 8.35：齿鲸类听觉滤波器形状
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 818
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  sp-panel(P, 65, 60, 480, 350, xmin: 0.01, xmax: 300, ymin: -60, ymax: 0, xt: (0.01, 0.1, 1, 10, 100), xl: ("0.01", "0.1", "1", "10", "100"), yt: (0,), yl: ("−60", "−40", "−20", "0"), xlab: "频率 (kHz)", ylab: "振幅 (dB)", gray: false, xlog: true, fs: 5pt, title: "a")
  curve(P, ((65.0, 180.8), (129.8, 108.3), (185.6, 69.7), (250.4, 60.0), (343.1, 60.0), (407.9, 69.7), (435.8, 98.7), (463.7, 180.8)), n: 6, paint: luma(35), thick: 0.85pt, dash: none)
  tx(P, 109.2, 98.7, "LF", size: 6pt)
  curve(P, ((129.8, 350.0), (174.0, 263.0), (213.5, 176.0), (250.4, 108.3), (294.6, 64.8), (343.1, 60.0), (398.9, 74.5), (435.8, 132.5), (463.7, 205.0)), n: 6, paint: luma(35), thick: 0.85pt, dash: none)
  tx(P, 174.0, 214.7, "HF", size: 6pt)
  curve(P, ((185.6, 350.0), (222.5, 272.7), (266.7, 185.7), (306.2, 108.3), (350.4, 60.0), (387.3, 69.7), (426.8, 127.7)), n: 6, paint: luma(35), thick: 0.85pt, dash: none)
  tx(P, 229.8, 263.0, "VHF", size: 6pt)
  draw.line(P(65, 60.0), P(480, 60.0), stroke: (paint: luma(60), thickness: 0.7pt, dash: "dotted"))
  sp-panel(P, 590, 60, 1020, 350, xmin: 0.01, xmax: 300, ymin: -60, ymax: 0, xt: (0.01, 0.1, 1, 10, 100), xl: ("0.01", "0.1", "1", "10", "100"), yt: (0,), yl: ("−60", "−40", "−20", "0"), xlab: "频率 (kHz)", ylab: "振幅 (dB)", gray: false, xlog: true, fs: 5pt, title: "b")
  curve(P, ((590.0, 253.3), (657.1, 176.0), (715.0, 108.3), (782.1, 69.7), (827.9, 60.0), (878.1, 60.0), (936.0, 89.0), (974.2, 156.7), (1012.4, 234.0)), n: 6, paint: luma(35), thick: 0.85pt, dash: none)
  tx(P, 635.8, 156.7, "PCW", size: 6pt)
  curve(P, ((618.9, 350.0), (686.0, 263.0), (753.2, 166.3), (811.0, 89.0), (856.8, 60.0), (895.0, 64.8), (936.0, 108.3), (974.2, 195.3), (1012.4, 263.0)), n: 6, paint: luma(35), thick: 0.85pt, dash: none)
  tx(P, 671.2, 253.3, "OCW", size: 6pt)
  draw.line(P(590, 60.0), P(1020, 60.0), stroke: (paint: luma(60), thickness: 0.7pt, dash: "dotted"))
  sp-panel(P, 65, 450, 480, 740, xmin: 0.01, xmax: 300, ymin: -60, ymax: 0, xt: (0.01, 0.1, 1, 10, 100), xl: ("0.01", "0.1", "1", "10", "100"), yt: (0,), yl: ("−60", "−40", "−20", "0"), xlab: "频率 (kHz)", ylab: "振幅 (dB)", gray: false, xlog: true, fs: 5pt, title: "c")
  curve(P, ((65.0, 730.3), (129.8, 633.7), (185.6, 546.7), (241.4, 479.0), (287.3, 450.0), (334.1, 454.8), (387.3, 488.7), (435.8, 585.3), (472.7, 653.0)), n: 6, paint: luma(35), thick: 0.85pt, dash: none)
  tx(P, 109.2, 570.8, "PCA", size: 6pt)
  curve(P, ((65.0, 715.8), (137.1, 624.0), (194.6, 546.7), (246.1, 488.7), (294.6, 454.8), (334.1, 450.0), (371.0, 469.3), (415.2, 537.0), (463.7, 643.3)), n: 6, paint: luma(35), thick: 0.85pt, dash: none)
  tx(P, 129.8, 624.0, "OCA", size: 6pt)
  draw.line(P(65, 450.0), P(480, 450.0), stroke: (paint: luma(60), thickness: 0.7pt, dash: "dotted"))
  sp-panel(P, 590, 450, 1020, 740, xmin: 0.01, xmax: 300, ymin: -60, ymax: 0, xt: (0.01, 0.1, 1, 10, 100), xl: ("0.01", "0.1", "1", "10", "100"), yt: (0,), yl: ("−60", "−40", "−20", "0"), xlab: "频率 (kHz)", ylab: "振幅 (dB)", gray: false, xlog: true, fs: 5pt, title: "d")
  curve(P, ((590.0, 788.3), (635.8, 715.8), (686.0, 633.7), (743.9, 537.0), (799.0, 469.3), (849.2, 450.0), (885.7, 450.0), (936.0, 488.7), (974.2, 556.3), (1012.4, 643.3)), n: 6, paint: luma(35), thick: 0.85pt, dash: none)
  tx(P, 743.9, 570.8, "SI", size: 6pt)
  draw.line(P(590, 450.0), P(1020, 450.0), stroke: (paint: luma(60), thickness: 0.7pt, dash: "dotted"))
})
