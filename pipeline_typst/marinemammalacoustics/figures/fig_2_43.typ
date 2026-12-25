// 图 2.43：冲击打桩水下声压时间序列（两次时间尺度）
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1131
#let H = 453
#let u = 0.01079
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 上图：锤击（每 1.8 s 一次）；下图：17 分钟记录中声压上升
  sp-panel(P, 100, 35, 1080, 185, xmin: 0, xmax: 30, ymin: -1, ymax: 1, xt: (0, 5, 10, 15, 20, 25, 30), xl: ("0", "5", "10", "15", "20", "25", "30"), yt: (-1, 0, 1), yl: ("0", "0.5", "1"), xlab: "时间 (s)", ylab: "声压（相对）", gray: false, title: "每 1.8 s 锤击一次")
  let spikes = ()
  for k in range(0, 16) {
    let x = 105 + k * 64
    spikes = spikes + ((x, 110), (x + 2, 60), (x + 4, 150), (x + 8, 105), (x + 20, 112))
  }
  ln(P, spikes, paint: ink, thick: 0.8pt)
  sp-panel(P, 100, 255, 1080, 405, xmin: 0, xmax: 17, ymin: 0, ymax: 100, xt: (0, 4, 8, 12, 16), xl: ("0", "4", "8", "12", "16"), yt: (0, 50, 100), yl: ("0", "50", "100"), xlab: "时间 (min)", ylab: "声压（相对）", gray: false, title: "17 分钟打桩记录声压")
  curve(P, ((105, 390), (250, 370), (420, 350), (600, 330), (780, 300), (950, 260), (1075, 230)), n: 8, paint: ink, thick: 1.2pt)
  for k in range(0, 20) {
    let x = 110 + k * 48
    ln(P, ((x, 385 - k * 7), (x, 398 - k * 7)), paint: luma(150), thick: 0.6pt)
  }
})
