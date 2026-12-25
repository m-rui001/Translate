// 图 4.9：不同喙鲸物种 click 比较
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1131
#let H = 451
#let u = 0.01079
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 一排小波形+频谱标签（数个物种）
  let names = ("柯氏喙鲸", "布氏喙鲸", "热尔韦", "索氏喙鲸", "特氏喙鲸", "带齿喙鲸")
  for (k, nm) in names.enumerate() {
    let x0 = 50 + k * 178
    box(P, x0, 40, x0 + 165, 400, fill: white, stroke: luma(100), sw: 0.6pt)
    tx(P, x0 + 82, 60, nm, size: 7pt)
    sp-panel(P, x0 + 10, 85, x0 + 155, 185, xmin: 0, xmax: 1, ymin: -1, ymax: 1, xt: (), yt: (), xlab: none, ylab: none, gray: false, fs: 5pt)
    ln(P, ((x0 + 20, 135), (x0 + 40, 95), (x0 + 55, 170), (x0 + 70, 120), (x0 + 145, 135)), paint: ink, thick: 0.9pt)
    sp-panel(P, x0 + 10, 220, x0 + 155, 340, xmin: 0, xmax: 200, ymin: 0, ymax: 60, xt: (0, 200), xl: ("0", "200"), yt: (0, 60), yl: ("0", "60"), xlab: "kHz", ylab: none, title: none, gray: false, fs: 5pt)
    curve(P, ((x0 + 15, 310), (x0 + 45, 260), (x0 + 70, 245), (x0 + 95, 280), (x0 + 140, 330)), n: 8, paint: ink, thick: 0.9pt)
  }
})
