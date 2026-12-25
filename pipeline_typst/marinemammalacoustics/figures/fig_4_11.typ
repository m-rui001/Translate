// 图 4.11：齿鲸 click 峰值频率、带宽、时长与源级散点图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 791
#let H = 449
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 4 个散点面板 2×2
  let labs = (("峰值频率 (kHz)", "(a)"), ("−10 dB 带宽 (kHz)", "(b)"), ("持续时间 (μs)", "(c)"), ("声源级 (dB)", "(d)"))
  for k in range(0, 4) {
    let col = calc.rem(k, 2)
    let row = calc.floor(k / 2)
    let x0 = 85 + col * 380
    let y0 = 45 + row * 200
    sp-panel(P, x0, y0, x0 + 310, y0 + 140, xmin: 0, xmax: 100, ymin: 0, ymax: 10, xt: (), yt: (), xlab: "体长 (m)", ylab: labs.at(k).at(0), gray: false, fs: 6pt)
    tx(P, x0 + 5, y0 - 8, labs.at(k).at(1), size: 7pt, anchor: "west", weight: "bold")
    for i in range(0, 24) {
      let bx = 10 + 85 * (calc.rem(i * 19, 100) / 100)
      let yy = 1 + 7 * (calc.rem(i * 31, 100) / 100)
      circ(P, x0 + bx / 100 * 310, y0 + 140 - yy / 10 * 140, 3, fill: if calc.rem(i, 2) == 0 { blu } else { red }, stroke: none)
    }
  }
})
