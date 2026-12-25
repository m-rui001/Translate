// 图 2.58：主动低频声呐 CW 与 FM 单频发射序列示意频谱图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 822
#let H = 693
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 时间-频率示意图：CW 窄带与 FM 下扫交替
  sp-panel(P, 90, 45, 770, 600, xmin: 0, xmax: 60, ymin: 0, ymax: 2.5, xt: (0, 10, 20, 30, 40, 50, 60), xl: ("0", "10", "20", "30", "40", "50", "60"), yt: (0, 0.5, 1, 1.5, 2, 2.5), yl: ("0", "0.5", "1.0", "1.5", "2.0", "2.5"), xlab: "时间 (min)", ylab: "频率 (kHz)", title: "类 LFAS/MFAS 主动声呐发射")
  // CW 脉冲（水平短带）
  for (t0, f, dur) in ((3, 1.0, 3), (9, 1.5, 3), (15, 1.0, 3), (21, 2.0, 3), (27, 1.0, 3), (33, 1.5, 3), (39, 1.0, 3), (45, 2.0, 3), (51, 1.0, 3)) {
    let x0 = 90 + t0 / 60 * 680
    let x1 = x0 + dur / 60 * 680
    let yy = 600 - f / 2.5 * 555
    ln(P, ((x0, yy), (x1, yy)), paint: ink, thick: 7pt)
  }
  // FM 下扫
  for t0 in (6, 18, 30, 42, 54) {
    let x0 = 90 + t0 / 60 * 680
    let x1 = x0 + 4 / 60 * 680
    curve(P, ((x0, 600 - 2.0 / 2.5 * 555), (x1, 600 - 0.8 / 2.5 * 555)), n: 4, paint: ink, thick: 5pt)
  }
})
