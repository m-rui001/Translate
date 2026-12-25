// 图 2.4：波浪破碎前与破碎期间的水下声谱
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 908
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 上下两幅频谱图：(a) 破碎前 (b) 破碎期间
  sp-panel(P, 120, 45, 1060, 400, xmin: 0, xmax: 10, ymin: 0, ymax: 22, xt: (0, 2, 4, 6, 8, 10), xl: ("0", "2", "4", "6", "8", "10"), yt: (0, 5, 10, 15, 20), yl: ("0", "5", "10", "15", "20"), xlab: "时间 (s)", ylab: "频率 (kHz)", title: "(a) 破碎前")
  sp-panel(P, 120, 480, 1060, 835, xmin: 0, xmax: 10, ymin: 0, ymax: 22, xt: (0, 2, 4, 6, 8, 10), xl: ("0", "2", "4", "6", "8", "10"), yt: (0, 5, 10, 15, 20), yl: ("0", "5", "10", "15", "20"), xlab: "时间 (s)", ylab: "频率 (kHz)", title: "(b) 破碎中")
  // 破碎前：低频弱能量、在 22.5 kHz 处截止
  for k in range(0, 6) {
    curve(P, ((125, 385 - k * 8), (300, 350 - k * 10), (500, 370 - k * 8), (760, 330 - k * 12), (1055, 360 - k * 8)), n: 8, paint: luma(90), thick: 3pt)
  }
  // 破碎期间：宽带能量上升、高频截止以上仍可见
  for k in range(0, 10) {
    curve(P, ((125, 825 - k * 22), (280, 800 - k * 26), (460, 780 - k * 24), (700, 760 - k * 30), (1055, 740 - k * 28)), n: 8, paint: luma(70), thick: 5pt)
  }
  // 22.5 kHz 抗混叠滤波器指示
  ln(P, ((120, 62), (1060, 62)), paint: luma(80), thick: 0.7pt, dash: "dashed")
  tx(P, 230, 78, "22.5 kHz 抗混叠滤波器", size: 7pt, anchor: "west")
})
