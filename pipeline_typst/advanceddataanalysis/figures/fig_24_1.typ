// 图 24.1：用模拟协方差/方差网格并作图的 R 代码（顶部含残留下标 θ）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上为原点，y 向下），便于逐点核对原图
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 13cm, height: 5.32cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let u = 13cm / 873
#let P(x, y) = (x * u, -y * u)   // 像素坐标 → 画布坐标
#let ink = rgb("#000000")
#let gray = rgb("#7f7f7f")
#let blue = rgb("#0000ff")
#let red = rgb("#ff0000")
#let white = rgb("#ffffff")

#context canvas({
  // 满幅白色底板，固定包围盒
  draw.rect(P(0, 0), P(873, 357), fill: white, stroke: none)
  draw.content(P(300, 20), anchor: "center", text(size: 11pt, fill: ink)[θ])
  draw.content(P(10, 142), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[par(mfrow = c(2, 2))])
  draw.content(P(10, 164), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[theta.grid \<- seq(from = -1, to = 1, length.out = 300)])
  draw.content(P(10, 186), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[cov.grid \<- sapply(theta.grid, sim.cov, sigma2 = 1, n = length(sp), s = 10)])
  draw.content(P(10, 208), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[plot(theta.grid, cov.grid, xlab = expression(theta), ylab = "Covariance")])
  draw.content(P(10, 230), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[abline(0, 1, col = "grey", lwd = 3)])
  draw.content(P(10, 252), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[var.grid \<- sapply(theta.grid, sim.var, sigma2 = 1, n = length(sp), s = 10)])
  draw.content(P(10, 274), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[plot(theta.grid, var.grid, xlab = expression(theta), ylab = "Variance")])
  draw.content(P(10, 296), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[curve((1 + x^2), col = "grey", lwd = 3, add = TRUE)])
  draw.content(P(10, 318), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[plot(theta.grid, cov.grid/var.grid, xlab = expression(theta), ylab = "Ratio of cova])
  draw.content(P(10, 340), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[curve(x/(1 + x^2), col = "grey", lwd = 3, add = TRUE)])
  draw.content(P(10, 362), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[par(mfrow = c(1, 1))])
})
