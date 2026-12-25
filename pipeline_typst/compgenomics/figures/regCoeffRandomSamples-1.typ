// 随机样本数对回归系数估计的影响：1/2/10/200 个样本的散点与拟合线，及 β0、β1 的抽样分布。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let rnd(i, k) = calc.abs(calc.fract(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453))
// 3 列 × 2 行 布局：上排 4 个散点面板（第 4 个占下一行左），下排两个直方图
// 面板位置（原图 960 像素坐标）：上排 (40..225), (258..443), (476..661)；下排左直方 (40..325), 右直方 (476..761)
#let draw-panel(xa, ya, xb, yb, title, npts, seed) = {
  draw.rect(P(xa, ya), P(xb, yb), fill: white, stroke: 1.8pt + black)
  draw.content(P((xa + xb) / 2, ya - 22), text(size: 7.8pt)[#title], anchor: "center")
  // 坐标轴刻度：x 0,50,100,150,200；y 0,50,100,150
  let pxv(v) = xa + v / 210 * (xb - xa)
  let pyv(v) = yb - v / 160 * (yb - ya)
  for v in (0, 50, 100, 150, 200) {
    draw.line(P(pxv(v), yb), P(pxv(v), yb + 8), stroke: 1.5pt + black)
    draw.content(P(pxv(v), yb + 26), text(size: 6.0pt)[#v], anchor: "center")
  }
  for v in (0, 50, 100, 150) {
    draw.line(P(xa, pyv(v)), P(xa - 8, pyv(v)), stroke: 1.5pt + black)
    draw.content(P(xa - 22, pyv(v)), text(size: 6.0pt)[#v], anchor: "center")
  }
  // 固定设计点为 x=10..190 均匀
  let xs = range(200).map(i => 10 + 180 * rnd(i, 5))
  // 拟合线：y = 30 + 0.45 x
  for i in range(npts) {
    let x = 10 + 180 * rnd(i + seed * 13, 7)
    let y = 30 + 0.45 * x + (rnd(i + seed * 7, 9) - 0.5) * 55
    y = calc.max(2, calc.min(155, y))
    draw.circle(P(pxv(x), pyv(y)), radius: 3.6 * u, fill: rgb("#4a6fe3").transparentize(45%), stroke: none)
  }
  draw.line(P(pxv(5), pyv(32)), P(pxv(205), pyv(122)), stroke: 4.2pt + rgb("#e03030"))
}
#let draw-hist(xa, ya, xb, yb, title, bars, xlab) = {
  draw.line(P(xa, ya), P(xa, yb), stroke: 1.8pt + black)
  draw.line(P(xa, yb), P(xb, yb), stroke: 1.8pt + black)
  draw.content(P((xa + xb) / 2, ya - 26), text(size: 7.8pt)[#title], anchor: "center")
  draw.content(P((xa + xb) / 2, yb + 70), text(size: 7.1pt)[#xlab], anchor: "center")
  let maxv = 3.0
  let n = bars.len()
  let slot = (xb - xa) / n
  for (i, h) in bars.enumerate() {
    let yh = yb - h / maxv * (yb - ya)
    draw.rect(P(xa + i * slot + 1, yh), P(xa + (i + 1) * slot - 1, yb), fill: rgb("#4a6fe3"), stroke: rgb("#ffffff"))
  }
  // 红色竖线均值
  let mean-x = xa + 0.58 * (xb - xa)
  draw.line(P(mean-x, ya), P(mean-x, yb), stroke: 2.2pt + rgb("#e03030"))
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  // 第 1 行：1 sample, 10 samples, 200 samples
  draw-panel(45, 40, 250, 250, "1 个样本", 1, 1)
  draw-panel(378, 40, 583, 250, "10 个样本", 10, 2)
  draw-panel(700, 40, 905, 250, "200 个样本", 200, 3)
  // 第 2 行左：2 samples
  draw-panel(45, 370, 250, 580, "2 个样本", 2, 4)
  // 第 2 行中/右：β0 与 β1 直方图
  draw-hist(378, 390, 583, 580, "β0", (0.2, 0.5, 1.2, 2.4, 2.55, 2.1, 1.4, 0.8, 0.4, 0.3), "均值 β0≈16.45")
  draw-hist(700, 390, 905, 580, "β1", (0.3, 0.8, 1.8, 2.5, 2.3, 1.7, 1.0, 0.5, 0.3, 0.2), "均值 β1≈0.50")
  // 底部均值/标准差说明
  draw.content(P(480, 690), text(size: 7.8pt)[均值 β0 = 16.45，标准差 = 6.53], anchor: "center")
  draw.content(P(480, 730), text(size: 7.8pt)[均值 β1 = 0.50，标准差 = 0.06], anchor: "center")
})
