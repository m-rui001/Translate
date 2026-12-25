// 图 3.10：须鲸叫声峰值频率、时长与源级对体型的回归关系
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 857
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 2 列 × 3 行散点/回归图：左列 Song，右列 Non-song
  let titles = (("峰值频率 (kHz)", "(a)"), ("持续时间 (s)", "(c)"), ("声源级 (dB)", "(e)"), ("峰值频率 (kHz)", "(b)"), ("持续时间 (s)", "(d)"), ("声源级 (dB)", "(f)"))
  for k in range(0, 6) {
    let col = calc.rem(k, 2)
    let row = calc.floor(k / 2)
    let x0 = 80 + col * 520
    let y0 = 45 + row * 255
    let x1 = x0 + 430
    let y1 = y0 + 190
    sp-panel(P, x0, y0, x1, y1, xmin: 0, xmax: 30, ymin: 0, ymax: 10, xt: (0, 10, 20, 30), xl: ("0", "10", "20", "30"), yt: (), yl: (), xlab: if row == 2 { "体长 (m)" } else { none }, ylab: titles.at(k).at(0), gray: false)
    tx(P, x0 + 8, y0 - 10, titles.at(k).at(1), size: 8pt, anchor: "west", weight: "bold")
    // 散点与回归线（示意不同体型/频段趋势）
    for i in range(0, 26) {
      let bx = 5 + 22 * (calc.rem(i * 17, 100) / 100)
      let yy = if row == 0 { 9.0 - 0.22 * bx + 1.9 * calc.sin(i * 1.1) } else if row == 1 { 2 + 0.35 * bx + 2.2 * calc.sin(i * 0.7) } else { 130 + 0.8 * bx + 12 * calc.sin(i * 1.4) }
      let ynorm = if row == 0 { yy / 10 } else if row == 1 { yy / 15 } else { (yy - 100) / 80 }
      let xx = x0 + bx / 30 * 430
      let yp = y1 - ynorm * 190
      circ(P, xx, yp, 3.2, fill: if calc.rem(i, 2) == 0 { blu } else { red }, stroke: none)
    }
    if row == 0 { curve(P, ((x0 + 40, y1 - 0.85 * 190), (x1 - 30, y1 - 0.25 * 190)), paint: ink, thick: 1pt, dash: "dashed") }
    else if row == 1 { curve(P, ((x0 + 40, y1 - 0.28 * 190), (x1 - 30, y1 - 0.90 * 190)), paint: ink, thick: 1pt) }
    else { curve(P, ((x0 + 40, y1 - 0.32 * 190), (x1 - 30, y1 - 0.70 * 190)), paint: ink, thick: 1pt) }
  }
  tx(P, 300, 30, "鸣唱", size: 10pt, weight: "bold")
  tx(P, 820, 30, "非鸣唱", size: 10pt, weight: "bold")
  // 物种图例（右下）
  let sp = (("蓝鲸", blu), ("长须鲸", red), ("座头鲸", grn), ("小须鲸", gold), ("弓头鲸", rgb("#8a4aa0")))
  for (i, (lab, col)) in sp.enumerate() {
    circ(P, 760 + (calc.rem(i, 2)) * 160, 760 + calc.floor(i / 2) * 22, 4, fill: col, stroke: none)
    tx(P, 770 + (calc.rem(i, 2)) * 160, 760 + calc.floor(i / 2) * 22, lab, size: 7pt, anchor: "west")
  }
})
