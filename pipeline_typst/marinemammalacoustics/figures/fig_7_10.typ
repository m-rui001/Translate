// 图 7.10：儒艮声音：(a) chirp-squeak、(b) 脉冲突发声、(c) bark 及过渡声频谱图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 1400
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 4 个面板 a-d：不同声音的频谱与时频
  sp-panel(P, 95, 45, 800, 250, xmin: 0, xmax: 1.5, ymin: 0, ymax: 20, xt: (0, 0.2, 0.4, 0.6, 0.8, 1, 1.2, 1.4), xl: ("0", "0.2", "0.4", "0.6", "0.8", "1", "1.2", "1.4"), yt: (0, 5, 10, 15, 20), yl: ("0", "5", "10", "15", "20"), xlab: "时间 (s)", ylab: "频率 (kHz)", title: "a)", gray: true, streak: 20)
  curve(P, ((220, 200), (280, 120), (320, 90), (350, 150), (380, 220)), n: 8, paint: luma(50), thick: 4pt)
  curve(P, ((620, 200), (680, 110), (720, 80), (760, 160), (790, 220)), n: 8, paint: luma(50), thick: 4pt)
  sp-panel(P, 95, 350, 800, 560, xmin: 0, xmax: 1.0, ymin: 0, ymax: 22, xt: (0, 0.2, 0.4, 0.6, 0.8), xl: ("0", "0.2", "0.4", "0.6", "0.8"), yt: (0, 5, 10, 15, 20), yl: ("0", "5", "10", "15", "20"), xlab: "时间 (s)", ylab: "频率 (kHz)", title: "b)", gray: true, streak: 20)
  for j in range(0, 15) {
    let xx = 330 + j * 18
    ln(P, ((xx, 530), (xx, 380)), paint: luma(80), thick: 2.5pt)
  }
  sp-panel(P, 95, 660, 800, 870, xmin: 0, xmax: 1.0, ymin: 0, ymax: 30, xt: (0, 0.2, 0.4, 0.6, 0.8), xl: ("0", "0.2", "0.4", "0.6", "0.8"), yt: (0, 10, 20, 30), yl: ("0", "10", "20", "30"), xlab: "时间 (s)", ylab: "频率 (kHz)", title: "c)", gray: true, streak: 20)
  for j in range(0, 8) {
    let xx = 180 + j * 42
    ln(P, ((xx, 840), (xx, 720)), paint: luma(70), thick: 3pt)
  }
  sp-panel(P, 95, 960, 800, 1180, xmin: 0, xmax: 1.9, ymin: 0, ymax: 10, xt: (0, 0.4, 0.8, 1.2, 1.6), xl: ("0", "0.4", "0.8", "1.2", "1.6"), yt: (0, 2, 4, 6, 8), yl: ("0", "2", "4", "6", "8"), xlab: "时间 (ms)", ylab: "频率 (kHz)", title: "d)", gray: true, streak: 20)
  curve(P, ((120, 1120), (250, 1080), (420, 1050), (600, 1070), (760, 1090)), n: 10, paint: luma(55), thick: 4pt)
  // 右侧统计文本
  tx(P, 850, 1000, "DF: 78 Hz DT: 12.8 ms T-inc: 0.9 ms FFT 256 Lo:−40dB Hi:−6dB", size: 6.5pt, anchor: "west")
  tx(P, 850, 1030, "DF: 98 Hz DT: 10.2 ms T-inc: 4.4 ms FFT 256 Lo:−27 dB Hi:−7dB", size: 6.5pt, anchor: "west")
})
