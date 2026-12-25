// 图 3.22：东北太平洋蓝鲸 A、B 单元与 D 叫声频谱图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 952
#let H = 821
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 两幅频谱图 (a) A/B 单元 (b) D 叫声
  sp-panel(P, 95, 42, 900, 380, xmin: 0, xmax: 60, ymin: 0, ymax: 0.5, xt: (0, 15, 30, 45, 60), xl: ("0", "15", "30", "45", "60"), yt: (0, 0.1, 0.2, 0.3, 0.4, 0.5), yl: ("0", "0.1", "0.2", "0.3", "0.4", "0.5"), xlab: "时间 (s)", ylab: "频率 (kHz)", title: "(a) A 与 B 单元", streak: 28)
  // A 单元（30 s 附近）与 B 单元（45 s 附近）
  curve(P, ((240, 340), (300, 250), (350, 180), (420, 160), (460, 170)), n: 8, paint: luma(55), thick: 7pt)
  curve(P, ((600, 350), (660, 310), (720, 270), (760, 280), (780, 320)), n: 8, paint: luma(55), thick: 7pt)
  box(P, 230, 120, 470, 200, fill: none, stroke: red, sw: 0.7pt)
  tx(P, 350, 105, "A 单元", size: 9pt, fill: red)
  box(P, 590, 130, 790, 210, fill: none, stroke: red, sw: 0.7pt)
  tx(P, 690, 115, "B 单元", size: 9pt, fill: red)
  sp-panel(P, 95, 470, 900, 760, xmin: 0, xmax: 60, ymin: 0, ymax: 0.5, xt: (0, 15, 30, 45, 60), xl: ("0", "15", "30", "45", "60"), yt: (0, 0.1, 0.2, 0.3, 0.4, 0.5), yl: ("0", "0.1", "0.2", "0.3", "0.4", "0.5"), xlab: "时间 (s)", ylab: "频率 (kHz)", title: "(b) D 型叫声", streak: 28)
  for j in range(0, 4) {
    let xb = 160 + j * 180
    curve(P, ((xb, 720), (xb + 25, 660), (xb + 50, 640), (xb + 80, 700), (xb + 110, 730)), n: 8, paint: luma(55), thick: 7pt)
  }
})
