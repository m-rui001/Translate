// 图 4.22：粗齿海豚阶梯状哨叫频谱图示例
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 562
#let H = 1205
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 长时频谱图：时间 0–17 s，频率 2–22 kHz，阶梯状哨叫
  sp-panel(P, 90, 45, 530, 1100, xmin: 0, xmax: 18, ymin: 2, ymax: 22, xt: (0, 2, 4, 6, 8, 10, 12, 14, 16, 18), xl: ("0", "2", "4", "6", "8", "10", "12", "14", "16", "18"), yt: (2, 6, 10, 14, 18, 22), yl: ("2", "6", "10", "14", "18", "22"), xlab: "时间 (s)", ylab: "频率 (kHz)", streak: 70)
  // 阶梯状哨叫：一组步进式上升/下降音
  for (t0, f, dur) in ((0.8, 5, 1.0), (2.2, 5, 1.1), (3.6, 6, 1.4), (5.4, 6, 1.0), (6.8, 8, 1.2), (8.4, 6, 1.2), (10.2, 10, 1.0), (11.8, 8, 1.2), (13.4, 7, 1.1), (15.0, 9, 1.2), (16.4, 11, 1.0)) {
    let x0 = 90 + t0 / 18 * 440
    let x1 = x0 + dur / 18 * 440
    let yy = 1100 - (f - 2) / 20 * 1055
    curve(P, ((x0, yy), (x0 + (x1 - x0) * 0.4, yy - 20), (x1 - (x1 - x0) * 0.25, yy - 15), (x1, yy - 90)), n: 8, paint: luma(45), thick: 5pt)
    curve(P, ((x0 + 5, yy - 8), (x0 + (x1 - x0) * 0.5, yy - 28), (x1 - (x1 - x0) * 0.2, yy - 20), (x1 - 5, yy - 78)), n: 8, paint: luma(120), thick: 2pt)
  }
})
