// 图 5.8：按 IUCN 区域统计的鳍脚类声学特征论文数量
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 853
#let H = 485
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 柱状图：IUCN 区域 1–18
  sp-panel(P, 90, 55, 800, 420, xmin: 0, xmax: 19, ymin: 0, ymax: 350, xt: (1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18), xl: ("1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18"), yt: (0, 50, 100, 150, 200, 250, 300, 350), yl: ("0", "50", "100", "150", "200", "250", "300", "350"), xlab: "IUCN 区域", ylab: "研究数量", gray: false)
  let vals = (200, 335, 202, 50, 150, 75, 35, 35, 45, 45, 0, 0, 0, 25, 150, 25, 45, 148)
  for (i, v) in vals.enumerate() {
    if v > 0 {
      let x0 = 90 + (i + 0.72) / 19 * 710
      let x1 = x0 + 0.56 / 19 * 710
      let yy = 420 - v / 350 * 365
      box(P, x0, yy, x1, 420, fill: rgb("#2b7bba"), stroke: none)
    }
  }
})
