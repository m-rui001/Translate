// 图 5.29：罗斯海豹 siren 叫声频谱图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 610
#let H = 596
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 单个大频谱图：0–3.2 s，0–6 kHz，多条下降谐波
  sp-panel(P, 90, 55, 570, 500, xmin: 0, xmax: 3.2, ymin: 0, ymax: 6, xt: (0.5, 1, 1.5, 2, 2.5, 3), xl: ("0.5", "1", "1.5", "2", "2.5", "3"), yt: (0, 1, 2, 3, 4, 5, 6), yl: ("0", "1", "2", "3", "4", "5", "6"), xlab: "时间 (s)", ylab: "频率 (kHz)", streak: 45)
  // 谐波下降弧线
  for h in range(0, 6) {
    let f0 = 0.7 + h * 0.55
    curve(P, ((95, 470 - f0 / 6 * 440), (180, 440 - (f0 + 0.7) / 6 * 440), (300, 430 - (f0 + 0.3) / 6 * 440), (430, 450 - f0 / 6 * 440), (560, 420 - (f0 + 0.5) / 6 * 440)), n: 10, paint: luma(50), thick: 3.2pt)
  }
  // 背景纹理
  for j in range(0, 30) {
    let xx = 100 + j * 15
    ln(P, ((xx, 120), (xx, 200)), paint: luma(210), thick: 0.5pt)
  }
})
