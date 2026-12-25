// 图 2.44：冲击打桩峰值声压级与平均声暴露级（按桩径与水深）
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 719
#let H = 989
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 上下散点图：横轴桩径 0.2–5.9 m；点大小与桩径成正比，颜色对应水深
  let cols = (rgb("#d62728"), rgb("#e377c2"), rgb("#7fc7e8"), rgb("#2ca02c"), rgb("#9467bd"), rgb("#8c564b"))
  let depths = (0, 1, 5, 10, 30, 50)
  // 上面板 SPL
  sp-panel(P, 95, 45, 650, 465, xmin: 0.2, xmax: 5.9, ymin: 150, ymax: 230, xt: (1, 2, 3, 4, 5), xl: ("1", "2", "3", "4", "5"), yt: (150, 170, 190, 210, 230), yl: ("150", "170", "190", "210", "230"), xlab: "桩径 (m)", ylab: "峰值声压级 (dB re 1 μPa)", gray: false, title: "峰值声压级")
  sp-panel(P, 95, 535, 650, 900, xmin: 0.2, xmax: 5.9, ymin: 150, ymax: 210, xt: (1, 2, 3, 4, 5), xl: ("1", "2", "3", "4", "5"), yt: (150, 170, 190, 210), yl: ("150", "170", "190", "210"), xlab: "桩径 (m)", ylab: "平均声暴露级 (dB re 1 μPa²s)", gray: false, title: "平均声暴露级")
  for i in range(0, 46) {
    let d = 0.3 + 5.2 * (calc.rem(i * 37, 100) / 100)
    let ci = calc.rem(i, 6)
    let xp = 95 + (d - 0.2) / 5.7 * 555
    let yp = 465 - (170 + 18 * calc.log(d + 1, base: 10) + 7 * calc.sin(i * 1.3)) / 80 * 420
    let r = 5 + d * 4
    circ(P, xp, yp, r, fill: cols.at(ci).transparentize(25%), stroke: cols.at(ci), sw: 0.6pt)
    let yq = 900 - (155 + 16 * calc.log(d + 1, base: 10) + 5 * calc.cos(i * 1.7)) / 60 * 365
    circ(P, xp, yq, r, fill: cols.at(ci).transparentize(25%), stroke: cols.at(ci), sw: 0.6pt)
  }
  // 图例：水深颜色
  let leg = ("≤1 m", ">1–5 m", ">5–10 m", ">10–30 m", ">30–50 m", ">50 m")
  for (i, lab) in leg.enumerate() {
    let yy = 60 + i * 28
    circ(P, 672, yy, 7, fill: cols.at(i).transparentize(25%), stroke: cols.at(i), sw: 0.7pt)
    tx(P, 686, yy, lab, size: 7.5pt, anchor: "west")
  }
  tx(P, 640, 240, "深度", size: 8pt)
  // 圆圈大小说明
  tx(P, 620, 860, "圆直径 ∝ 桩径", size: 7pt)
})
