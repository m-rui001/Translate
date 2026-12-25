// =====================================================================
// p27_f2 —— UNWTO / U.S. DHS / Statistics Austria 的出行团体规模分布
// 原图：pipeline_typst/tourismict/figures/p27_f2.png（1091×353 px）
// 三幅并排直方图（频数 0–4000，组距 500），柱高按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 1091×353，宽 16 cm
#let u = 16 / 1091
#set page(width: 16cm, height: 353 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#202020")
#let bar-col = rgb("#2576b5")

// 三个面板：(标题, 绘图区 x0, x1, 第一柱左缘 x, 柱间距, 柱宽, 标题中心 x, 纵轴标题 x, 数据)
#let panels = (
  ("UNWTO", 90, 256, 98, 16.0, 14.0, 173, 22, (2075, 2730, 2636, 2090, 1264, 655, 265, 109, 16)),
  ("U.S. DHS", 432, 681, 444, 28.9, 26.0, 556, 364, (2168, 2324, 2917, 2668, 1544, 733, 250, 16)),
  ("Statistics Austria", 774, 1058, 789, 32.5, 31.0, 916, 706, (1903, 3151, 2465, 2465, 1669, 858, 250, 16)),
)

#let ybase = 297.0
#let ytop = 38.0

#context canvas({
  draw.rect(P(0, 0), P(1091, 353), fill: white, stroke: none)

  for (title, x0, x1, bx, bp, bw, tx, ylx, data) in panels {
    // 标题
    draw.content(P(tx, 17), anchor: "center", text(size: 11pt, weight: "bold", fill: ink, title))
    // 绘图区边框
    draw.rect(P(x0, ytop), P(x1, ybase), fill: none, stroke: 0.8pt + rgb("#333333"))
    // 纵轴刻度 0–4000（步长 500）
    let v = 0
    while v <= 4000 {
      let yy = ybase - v * (ybase - ytop) / 4000.0
      draw.line(P(x0, yy), P(x0 - 4, yy), stroke: 0.7pt + rgb("#333333"))
      draw.content(P(x0 - 6, yy), anchor: "east", text(size: 5.6pt, fill: ink, str(v)))
      v += 500
    }
    // 纵轴标题 frequency（旋转）
    draw.content(P(ylx, (ytop + ybase) / 2), anchor: "center",
      text(size: 7.2pt, fill: ink, rotate(-90deg, reflow: true)[frequency]))
    // 柱
    for (i, val) in data.enumerate() {
      let h = val * (ybase - ytop) / 4000.0
      let xx = bx + i * bp
      draw.rect(P(xx, ybase - h), P(xx + bw, ybase), fill: bar-col, stroke: none)
    }
    // 横轴标题 group size
    draw.content(P((x0 + x1) / 2, 322), anchor: "center", text(size: 7.2pt, fill: ink, "group size"))
  }
})
