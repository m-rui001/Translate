// 图 4.8：用 npreg 做核回归并绘图的 R 代码（含上一幅图残留的“x”）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上为原点，y 向下），便于逐点核对原图
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 13cm, height: 5.47cm, margin: 0pt)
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
  draw.rect(P(0, 0), P(873, 367), fill: white, stroke: none)
  draw.content(P(431, 12), anchor: "center", text(size: 10pt, fill: ink)[x])
  draw.content(P(10, 121), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[x.ord = order(x)])
  draw.content(P(10, 143), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[par(mfcol = c(2, 1))])
  draw.content(P(10, 165), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[plot(x, yr, xlab = "x", ylab = expression(r(x) + epsilon))])
  draw.content(P(10, 187), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[rhat \<- npreg(bws = rbws\$best.bw, txdat = x, tydat = yr)])
  draw.content(P(10, 209), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[lines(x[x.ord], fitted(rhat)[x.ord], lwd = 4)])
  draw.content(P(10, 231), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[curve(true.r(x), col = "grey", add = TRUE, lwd = 2)])
  draw.content(P(10, 253), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[plot(x, ys, xlab = "x", ylab = expression(s(x) + eta))])
  draw.content(P(10, 275), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[shat \<- npreg(bws = sbws\$best.bw, txdat = x, tydat = ys)])
  draw.content(P(10, 297), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[lines(x[x.ord], fitted(shat)[x.ord], lwd = 4)])
  draw.content(P(10, 319), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[curve(true.s(x), col = "grey", add = TRUE, lwd = 2)])
  draw.content(P(10, 341), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[par(mfcol = c(1, 1))])
})
