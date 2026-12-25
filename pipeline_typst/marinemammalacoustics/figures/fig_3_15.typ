// 图 3.15：侏儒露脊鲸下扫双联声频谱图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 562
#let H = 480
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 单个频谱图：下扫双联声
  sp-panel(P, 90, 45, 535, 400, xmin: 0, xmax: 12, ymin: 0, ymax: 0.5, xt: (0, 2, 4, 6, 8, 10, 12), xl: ("0", "2", "4", "6", "8", "10", "12"), yt: (0, 0.1, 0.2, 0.3, 0.4, 0.5), yl: ("0", "0.1", "0.2", "0.3", "0.4", "0.5"), xlab: "时间 (s)", ylab: "频率 (kHz)", gray: false, streak: 20)
  // 双联下扫：两段几乎相同的下降音
  for (t0, amp) in ((2.0, 1), (8.5, 0.9)) {
    curve(P, ((90 + t0 / 12 * 445, 380 - 0.38 / 0.5 * 355), (90 + (t0 + 0.8) / 12 * 445, 380 - 0.34 / 0.5 * 355), (90 + (t0 + 1.6) / 12 * 445, 380 - 0.18 / 0.5 * 355)), n: 8, paint: luma(50), thick: 8pt * amp)
    curve(P, ((90 + (t0 + 0.15) / 12 * 445, 380 - 0.30 / 0.5 * 355), (90 + (t0 + 1.1) / 12 * 445, 380 - 0.24 / 0.5 * 355), (90 + (t0 + 1.8) / 12 * 445, 380 - 0.12 / 0.5 * 355)), n: 8, paint: luma(100), thick: 4pt)
  }
})
