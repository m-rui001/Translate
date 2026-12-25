// 图 F.4：直方图与概率积分变换的 R 代码（含上一图残留的“rF”）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上为原点，y 向下），便于逐点核对原图
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 13cm, height: 4.81cm, margin: 0pt)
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
  draw.rect(P(0, 0), P(873, 323), fill: white, stroke: none)
  draw.content(P(431, 12), anchor: "center", text(size: 10pt, fill: ink)[rF])
  draw.content(P(10, 122), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[par(mfrow = c(2, 1))])
  draw.content(P(10, 144), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[plot(hist(r, plot = FALSE), freq = FALSE, main = "")])
  draw.content(P(10, 166), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[rug(r)])
  draw.content(P(10, 188), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[curve(dnorm(x), add = TRUE, col = "grey")])
  draw.content(P(10, 210), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[rF \<- pnorm(r, mean = mean(r), sd = sd(r))])
  draw.content(P(10, 232), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[plot(hist(rF, plot = FALSE), freq = FALSE, main = "")])
  draw.content(P(10, 254), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[rug(rF)])
  draw.content(P(10, 276), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[abline(h = 1, col = "grey")])
  draw.content(P(10, 298), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[par(mfrow = c(1, 1))])
})
