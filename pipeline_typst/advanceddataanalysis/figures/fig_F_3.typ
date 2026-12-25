// 图 F.3：绘制基函数 h_j 与指数倾斜密度的 R 代码（含上一图残留的“x”）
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
  draw.content(P(10, 122), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[par(mfrow = c(2, 1))])
  draw.content(P(10, 144), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[curve(h1(pnorm(x)), xlab = "x", ylab = expression(h[j](F(x))), from = -5, to = 5,])
  draw.content(P(10, 166), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[    ylim = c(-3, 3))])
  draw.content(P(10, 188), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[curve(h2(pnorm(x)), add = TRUE, lty = "dashed")])
  draw.content(P(10, 210), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[curve(h3(pnorm(x)), add = TRUE, lty = "dotted")])
  draw.content(P(10, 232), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[legend(legend = c(expression(h[1]), expression(h[2]), expression(h[3])), lty = c("s])
  draw.content(P(10, 254), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[    "dashed", "dotted"), x = "bottomright")])
  draw.content(P(10, 276), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[curve(dnorm(x) \* exp(h1(pnorm(x)) + h2(pnorm(x)) - h3(pnorm(x)))/z, xlab = "x", yla])
  draw.content(P(10, 298), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[    theta)), from = -5, to = 5)])
  draw.content(P(10, 320), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[curve(dnorm(x), add = TRUE, col = "grey")])
  draw.content(P(10, 342), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[par(mfrow = c(1, 1))])
})
