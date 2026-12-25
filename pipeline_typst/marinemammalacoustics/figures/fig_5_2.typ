// 图 5.2：威德尔海豹 trill 频谱图：单频到调幅边带到脉冲的渐变
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 177
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 长条频谱图：0–45 s，0–2 kHz
  sp-panel(P, 80, 30, 1080, 150, xmin: 0, xmax: 45, ymin: 0, ymax: 2, xt: (0, 5, 10, 15, 20, 25, 30, 35, 40, 45), xl: ("0", "5", "10", "15", "20", "25", "30", "35", "40", "45"), yt: (0, 1, 2), yl: ("0", "1", "2"), xlab: "时间 (s)", ylab: "频率 (kHz)", streak: 60)
  // 单频 → 边带 → 脉冲
  curve(P, ((90, 70), (300, 66), (430, 70), (500, 70)), n: 10, paint: luma(50), thick: 4pt)
  for j in range(0, 12) {
    let xx = 520 + j * 12
    ln(P, ((xx, 84), (xx, 56)), paint: luma(60), thick: 1.6pt)
  }
  for j in range(0, 30) {
    let xx = 670 + j * 13.5
    ln(P, ((xx, 110), (xx, 70)), paint: luma(50), thick: 2.4pt)
  }
})
