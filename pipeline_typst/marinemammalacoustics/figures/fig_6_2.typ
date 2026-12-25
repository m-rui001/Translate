// 图 6.2：水獭单频 chirp 类叫声频谱图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1120
#let H = 774
#let u = 0.01089
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 左：L. canadensis；右：L. longicaudis
  sp-panel(P, 95, 45, 555, 660, xmin: 0, xmax: 0.25, ymin: 0, ymax: 9, xt: (0, 0.05, 0.1, 0.15, 0.2), xl: ("0", "0.05", "0.1", "0.15", "0.2"), yt: (0, 2, 4, 6, 8), yl: ("0", "2", "4", "6", "8"), xlab: "s", ylab: "kHz", gray: true, streak: 30)
  tx(P, 280, 35, "啾声——L. canadensis", size: 11pt)
  sp-panel(P, 590, 45, 1030, 660, xmin: 0, xmax: 0.25, ymin: 0, ymax: 9, xt: (0, 0.05, 0.1, 0.15, 0.2), xl: ("0", "0.05", "0.1", "0.15", "0.2"), yt: (0, 2, 4, 6, 8), yl: ("0", "2", "4", "6", "8"), xlab: "s", ylab: "kHz", gray: true, streak: 30)
  tx(P, 780, 35, "啾声——L. longicaudis", size: 11pt)
  // 左侧 chirp 谐波
  for (k, f) in ((0, 2.2), (1, 4.6), (2, 7.0)) {
    curve(P, ((140, 640 - f / 9 * 595), (230, 600 - (f + 0.6) / 9 * 595), (300, 590 - (f + 0.7) / 9 * 595), (380, 620 - (f + 0.5) / 9 * 595), (480, 640 - (f + 0.4) / 9 * 595)), n: 10, paint: luma(50), thick: 5pt - k * 1.2pt)
  }
  // 右侧 chirp
  for (k, f) in ((0, 1.2), (1, 3.2), (2, 5.0), (3, 6.5)) {
    curve(P, ((760, 640 - f / 9 * 595), (820, 590 - (f + 0.7) / 9 * 595), (890, 560 - (f + 0.9) / 9 * 595), (960, 610 - (f + 0.6) / 9 * 595), (1020, 640 - (f + 0.3) / 9 * 595)), n: 10, paint: luma(50), thick: 4.5pt - k * 0.8pt)
  }
})
