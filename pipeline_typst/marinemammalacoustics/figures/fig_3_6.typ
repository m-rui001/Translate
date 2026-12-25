// 图 3.6：长须鲸 20 Hz 叫声存在小时比例随日变化
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 554
#let H = 690
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 分组柱状图：四个监测点，四个光照时段
  sp-panel(P, 75, 45, 520, 590, xmin: 0, xmax: 4, ymin: 0, ymax: 0.8, xt: (0.5, 1.5, 2.5, 3.5), xl: ("Casey", "Dumont d'Urville", "Prydz", "S.K.P."), yt: (0, 0.2, 0.4, 0.6, 0.8), yl: ("0.0", "0.2", "0.4", "0.6", "0.8"), xlab: "站点", ylab: "日均声学出现小时比例", gray: false)
  let cols = (rgb("#3b78a8"), rgb("#edc61c"), rgb("#3bb273"), rgb("#4b2e6b"))
  let data = ((0.42, 0.27, 0.35, 0.32), (0.27, 0.30, 0.19, 0.23), (0.68, 0.63, 0.47, 0.62), (0.40, 0.31, 0.29, 0.36))
  let errs = ((0.06, 0.03, 0.04, 0.03), (0.03, 0.03, 0.02, 0.02), (0.04, 0.03, 0.04, 0.04), (0.02, 0.02, 0.02, 0.02))
  for (i, row) in data.enumerate() {
    for (j, val) in row.enumerate() {
      let cx = 75 + (i + 0.5) / 4 * 445
      let x0 = cx - 46 + j * 24
      let yy = 590 - val / 0.8 * 545
      box(P, x0, yy, x0 + 21, 590, fill: cols.at(j), stroke: none)
      ln(P, ((x0 + 10, yy), (x0 + 10, yy - errs.at(i).at(j) / 0.8 * 545)), paint: ink, thick: 0.7pt)
      ln(P, ((x0 + 5, yy - errs.at(i).at(j) / 0.8 * 545), (x0 + 15, yy - errs.at(i).at(j) / 0.8 * 545)), paint: ink, thick: 0.7pt)
    }
  }
  // 图例
  tx(P, 400, 65, "光照条件", size: 8pt, anchor: "west")
  for (i, lab) in ("黎明", "白天", "黄昏", "夜间").enumerate() {
    box(P, 400, 80 + i * 22, 414, 94 + i * 22, fill: cols.at(i), stroke: none)
    tx(P, 420, 87 + i * 22, lab, size: 7.5pt, anchor: "west")
  }
})
