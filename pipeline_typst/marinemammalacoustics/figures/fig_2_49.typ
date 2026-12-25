// 图 2.49：电火花源（Dura-Spark UHD 400+400）与 2400 J 源波形
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 559
#let H = 836
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 上部：电火花源装置示意；下部：源波形
  box(P, 60, 30, 500, 330, fill: rgb("#e8eaec"), stroke: luma(100), sw: 0.7pt)
  // 外框与两层电极阵列
  box(P, 110, 70, 450, 290, fill: white, stroke: luma(80), sw: 0.8pt)
  box(P, 140, 90, 420, 175, fill: luma(235), stroke: luma(120), sw: 0.6pt)
  box(P, 140, 195, 420, 275, fill: luma(235), stroke: luma(120), sw: 0.6pt)
  for k in range(0, 14) {
    let xx = 155 + k * 19
    ln(P, ((xx, 105), (xx, 160)), paint: ink, thick: 1pt)
    ln(P, ((xx, 210), (xx, 260)), paint: ink, thick: 1pt)
  }
  tx(P, 280, 52, "Applied Acoustics Dura-Spark UHD 400 + 400", size: 8pt)
  tx(P, 280, 320, "两层各 400 个尖劈", size: 7pt)
  sp-panel(P, 75, 430, 520, 700, xmin: 0, xmax: 10, ymin: -1, ymax: 1, xt: (0, 2, 4, 6, 8, 10), xl: ("0", "2", "4", "6", "8", "10"), yt: (-1, 0, 1), yl: ("−1", "0", "1"), xlab: "时间 (ms)", ylab: "声压（相对）", gray: false, title: "2400 J 时的声源波形")
  let wf = ((80, 560), (95, 560), (100, 480), (106, 660), (114, 530), (124, 605), (138, 560), (160, 580), (200, 555), (280, 565), (400, 558), (515, 560))
  curve(P, wf, n: 5, paint: ink, thick: 1.1pt)
})
