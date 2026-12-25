// 图 6.6：巨獭 scream 中非线性现象频谱图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1030
#let H = 791
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 频谱图：时间 0–1.7 s，频率 0–10 kHz，含谐波与边带
  sp-panel(P, 95, 45, 980, 720, xmin: 0, xmax: 1.7, ymin: 0, ymax: 10, xt: (0.2, 0.4, 0.6, 0.8, 1.0, 1.2, 1.4, 1.6), xl: ("0.2", "0.4", "0.6", "0.8", "1", "1.2", "1.4", "1.6"), yt: (0, 2, 4, 6, 8, 10), yl: ("0", "2", "4", "6", "8", "10"), xlab: "时间 (s)", ylab: "频率 (kHz)", gray: true, streak: 45)
  // 前段（0.1–0.8 s）：谐波下降，混沌出现
  for h in range(0, 4) {
    let f0 = 1.8 + h * 0.95
    curve(P, ((140, 700 - f0 / 10 * 675), (220, 680 - (f0 + 0.4) / 10 * 675), (320, 690 - (f0 - 0.3) / 10 * 675), (430, 660 - (f0 - 0.5) / 10 * 675), (520, 700 - (f0 - 0.8) / 10 * 675)), n: 10, paint: luma(45), thick: 4pt)
  }
  // 0.8 s 以后：宽带边带（密集横线）
  for j in range(0, 15) {
    let yy = 690 - j * 38
    curve(P, ((560, yy), (650, yy - 4), (760, yy + 3), (960, yy - 2)), n: 8, paint: luma(75 + calc.rem(j, 2) * 30), thick: 1.6pt)
  }
  // 垂直瞬态线
  ln(P, ((555, 120), (555, 690)), paint: luma(60), thick: 1.2pt, dash: "dashed")
})
