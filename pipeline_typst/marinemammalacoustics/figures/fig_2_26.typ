// 图 2.26：单个 20 in³ 气枪模拟声信号（无/有海面反射）
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 554
#let H = 427
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 两幅波形：(a) 无海面反射 (b) 有海面反射
  sp-panel(P, 75, 35, 520, 185, xmin: 0, xmax: 100, ymin: -1.2, ymax: 1.2, xt: (0, 20, 40, 60, 80, 100), xl: ("0", "20", "40", "60", "80", "100"), yt: (-1, 0, 1), yl: ("−1", "0", "1"), xlab: "时间 (ms)", ylab: "压力 (bar·m)", gray: false, title: "(a) 无海面反射")
  sp-panel(P, 75, 245, 520, 395, xmin: 0, xmax: 100, ymin: -1.2, ymax: 1.2, xt: (0, 20, 40, 60, 80, 100), xl: ("0", "20", "40", "60", "80", "100"), yt: (-1, 0, 1), yl: ("−1", "0", "1"), xlab: "时间 (ms)", ylab: "压力 (bar·m)", gray: false, title: "(b) 有海面反射")
  // 模拟波形（冲击 + 气泡脉冲）
  let wf = ((80, 110), (95, 52), (103, 175), (115, 120), (130, 140), (150, 112), (170, 118), (180, 150), (195, 122), (230, 112), (300, 118), (380, 115), (510, 115))
  curve(P, wf, n: 6, paint: ink, thick: 1.1pt)
  let wf2 = ((80, 320), (95, 262), (103, 385), (115, 330), (130, 350), (150, 322), (170, 345), (176, 380), (190, 350), (195, 305), (230, 322), (300, 318), (380, 322), (510, 325))
  curve(P, wf2, n: 6, paint: ink, thick: 1.1pt)
})
