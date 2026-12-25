// 图 3.17：西澳外海侏儒型小须鲸 boing 录音示例
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 485
#let H = 797
#let u = 0.01196
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 上下两幅频谱图
  sp-panel(P, 80, 40, 460, 360, xmin: 0, xmax: 10, ymin: 0, ymax: 8, xt: (0, 2, 4, 6, 8, 10), xl: ("0", "2", "4", "6", "8", "10"), yt: (0, 2, 4, 6, 8), yl: ("0", "2", "4", "6", "8"), xlab: "时间 (s)", ylab: "频率 (kHz)", title: "(a)", streak: 18)
  sp-panel(P, 80, 420, 460, 750, xmin: 0, xmax: 10, ymin: 0, ymax: 8, xt: (0, 2, 4, 6, 8, 10), xl: ("0", "2", "4", "6", "8", "10"), yt: (0, 2, 4, 6, 8), yl: ("0", "2", "4", "6", "8"), xlab: "时间 (s)", ylab: "频率 (kHz)", title: "(b)", streak: 18)
  // boing：先升后降的弧线 + 谐波
  curve(P, ((100, 320), (170, 180), (230, 120), (280, 140), (340, 250), (440, 330)), n: 10, paint: luma(50), thick: 6pt)
  curve(P, ((120, 300), (190, 150), (240, 90), (290, 110), (350, 220), (430, 300)), n: 10, paint: luma(100), thick: 3pt)
  curve(P, ((110, 710), (160, 640), (210, 590), (250, 600), (300, 660), (420, 720)), n: 10, paint: luma(50), thick: 5pt)
})
