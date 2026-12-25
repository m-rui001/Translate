// =====================================================================
// 图 10.2 —— 半衰期为 22.2 年的 Pb-210 的放射性衰变（专栏 10.1）
// 原图：figures/fig10.2.jpg（1345×702 px，书内中文版）
// 浅蓝外框 + 白色绘图区；橙色柱状图：0, 22.2, 44.4, 88.8, 177.6,
// 355.2, 710.4, 1420.8 年对应相对活性 100, 50, 25, 12.5, 6.25, ...
// 底部含原图中文说明行。
// 全部用 CeTZ 手绘，坐标取原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let px-w = 1345
#let px-h = 702
#let u = W / px-w
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let pot = rgb("#2e5a9a")
#let c-orange = rgb("#e07b39")
#let c-ink = rgb("#333333")

#context canvas({
  // 浅蓝满幅底色 + 左侧蓝色竖条
  draw.rect(P(0, 0), P(px-w, px-h), fill: rgb("#eef1f8"), stroke: none)
  draw.rect(P(0, 0), P(24, px-h), fill: rgb("#1f4e9c"), stroke: none)

  // 白色绘图区
  draw.rect(P(172, 32), P(1170, 620), fill: white, stroke: none)

  // 网格线与 y 轴刻度 0–100（步长 20）
  let ybase = 550
  let ytop = 50
  for i in range(6) {
    let v = i * 20
    let yy = ybase - v / 100 * (ybase - ytop)
    draw.line(P(262, yy), P(1170, yy), stroke: (paint: rgb("#d0d0d0"), thickness: 0.8pt))
    draw.content(P(250, yy), anchor: "east", text(size: 10pt, fill: c-ink)[#v])
  }
  // y 轴标题（原图左侧小字竖排，略被裁切）
  draw.content(P(150, 300), anchor: "center",
    text(size: 6pt, fill: c-ink, rotate(-90deg, reflow: true)[Pb-210 相对活性]))

  // 柱状图（半衰期每 22.2 年减半）
  let bars = (
    (0, 100), (22.2, 50), (44.4, 25), (88.8, 12.5),
    (177.6, 6.25), (355.2, 3.1), (710.4, 1.6), (1420.8, 0.8),
  )
  let centers = (315, 432, 548, 665, 782, 899, 1016, 1133)
  for i in range(8) {
    let h = bars.at(i).at(1)
    let yy = ybase - h / 100 * (ybase - ytop)
    let cx = centers.at(i)
    draw.rect(P(cx - 16, yy), P(cx + 16, ybase), fill: c-orange, stroke: none)
    draw.content(P(cx, ybase + 24), anchor: "center", text(size: 10pt, fill: c-ink)[#bars.at(i).at(0)])
  }
  // x 轴标题“年”
  draw.content(P(710, 604), anchor: "center", text(size: 11pt, fill: c-ink)[年])

  // 底部原图说明行
  draw.content(P(515, 665), anchor: "center",
    text(size: 11pt, fill: rgb("#2c3e70"))[图10.2→框10.1：半衰期为22.2年的Pb-210的放射性衰变])
})
