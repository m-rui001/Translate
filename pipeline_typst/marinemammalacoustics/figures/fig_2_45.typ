// 图 2.45：运行风机声压级测量趋势（三种归一化）
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 590
#let H = 1400
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 三个上下散点图 (a)(b)(c)
  let panels = ((yt: 40, tag: "(a) 风速与 1 MW 归一化", ylab: "声压级 (dB re 1 μPa)", ymin: 90, ymax: 140), (yt: 490, tag: "(b) 100 m 距离与 1 MW 归一化", ylab: "声压级 (dB re 1 μPa)", ymin: 90, ymax: 140), (yt: 940, tag: "(c) 100 m 距离归一化", ylab: "声压级 (dB re 1 μPa)", ymin: 80, ymax: 130))
  for (ci, pn) in panels.enumerate() {
    let yt = pn.yt
    let yb = yt + 360
    sp-panel(P, 75, yt, 550, yb, xmin: 0, xmax: 15, ymin: pn.ymin, ymax: pn.ymax, xt: (0, 5, 10, 15), xl: ("0", "5", "10", "15"), yt: (pn.ymin, pn.ymin + 10, pn.ymin + 20, pn.ymin + 30, pn.ymin + 40), yl: (str(pn.ymin), str(pn.ymin + 10), str(pn.ymin + 20), str(pn.ymin + 30), str(pn.ymin + 40)), xlab: "风速 (m/s)", ylab: pn.ylab, gray: false, title: pn.tag)
    for i in range(0, 80) {
      let w = 3 + 11 * (calc.rem(i * 41, 100) / 100)
      let yv = pn.ymin + 8 + 1.3 * w + 4 * calc.sin(i * 0.7) + 2 * calc.sin(i * 0.23)
      let xx = 75 + w / 15 * 475
      let yy = yb - (yv - pn.ymin) / (pn.ymax - pn.ymin) * 360
      circ(P, xx, yy, 4, fill: blu.transparentize(45%), stroke: none)
    }
    curve(P, ((75 + 3 / 15 * 475, yb - (pn.ymin + 12 - pn.ymin) / (pn.ymax - pn.ymin) * 360), (75 + 8 / 15 * 475, yb - (pn.ymin + 19 - pn.ymin) / (pn.ymax - pn.ymin) * 360), (75 + 12 / 15 * 475, yb - (pn.ymin + 24 - pn.ymin) / (pn.ymax - pn.ymin) * 360), (75 + 14 / 15 * 475, yb - (pn.ymin + 26 - pn.ymin) / (pn.ymax - pn.ymin) * 360)), n: 4, paint: ink, thick: 1.5pt)
  }
})
