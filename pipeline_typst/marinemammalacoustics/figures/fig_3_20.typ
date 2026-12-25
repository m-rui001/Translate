// 图 3.20：塞鲸歌曲 A、B、C、D 单元频谱图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 926
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 上图：连续记录总览；下图：新类型 A–D 单元
  sp-panel(P, 95, 40, 1080, 440, xmin: 0, xmax: 250, ymin: 0, ymax: 0.5, xt: (0, 50, 100, 150, 200, 250), xl: ("0", "50", "100", "150", "200", "250"), yt: (0, 0.1, 0.2, 0.3, 0.4, 0.5), yl: ("0", "0.1", "0.2", "0.3", "0.4", "0.5"), xlab: "时间 (s)", ylab: "频率 (kHz)", title: "概述", streak: 36)
  for (row, f) in ((0, 0.14), (1, 0.20), (2, 0.28), (3, 0.36)) {
    let yy = 440 - f / 0.5 * 400
    for j in range(0, 22) {
      let xx = 105 + j * 44
      curve(P, ((xx, yy + 10), (xx + 18, yy - 14), (xx + 36, yy + 8)), n: 5, paint: luma(55), thick: 3pt)
    }
  }
  sp-panel(P, 95, 520, 1080, 820, xmin: 0, xmax: 60, ymin: 0, ymax: 0.5, xt: (0, 15, 30, 45, 60), xl: ("0", "15", "30", "45", "60"), yt: (0, 0.2, 0.4), yl: ("0", "0.2", "0.4"), xlab: "时间 (s)", ylab: "频率 (kHz)", title: "新鸣唱类型（单元 A–D）", streak: 28)
  let units = (("A", 5, 0.28), ("B", 20, 0.32), ("C", 33, 0.24), ("D", 46, 0.30))
  for (lab, t0, f) in units {
    let xx = 95 + t0 / 60 * 985
    let yy = 820 - f / 0.5 * 300
    curve(P, ((xx, yy + 30), (xx + 32, yy - 10), (xx + 64, yy + 25)), n: 6, paint: luma(50), thick: 6pt)
    box(P, xx + 8, yy - 54, xx + 58, yy - 28, fill: white, stroke: red, sw: 0.7pt)
    tx(P, xx + 33, yy - 41, lab, size: 9pt, fill: red, weight: "bold")
  }
})
