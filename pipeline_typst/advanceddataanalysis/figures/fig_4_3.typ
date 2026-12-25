// 图 4.3：定义示例曲线 r(x)=sin x cos 20x 与 s(x)=log(1+x) 并绘图的 R 代码（含上一幅图残留的“x”）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上为原点，y 向下），便于逐点核对原图
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 13cm, height: 5.14cm, margin: 0pt)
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
  draw.rect(P(0, 0), P(873, 345), fill: white, stroke: none)
  draw.content(P(431, 12), anchor: "center", text(size: 10pt, fill: ink)[x])
  draw.content(P(10, 121), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[par(mfcol = c(2, 1))])
  draw.content(P(10, 143), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[true.r \<- function(x) {])
  draw.content(P(10, 165), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[    sin(x) \* cos(20 \* x)])
  draw.content(P(10, 187), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[}])
  draw.content(P(10, 209), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[true.s \<- function(x) {])
  draw.content(P(10, 231), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[    log(x + 1)])
  draw.content(P(10, 253), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[}])
  draw.content(P(10, 275), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[curve(true.r(x), from = 0, to = 3, xlab = "x", ylab = expression(r(x)))])
  draw.content(P(10, 297), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[curve(true.s(x), from = 0, to = 3, xlab = "x", ylab = expression(s(x)))])
  draw.content(P(10, 319), anchor: "west", text(size: 8.2pt, fill: ink, font: "DejaVu Sans Mono")[par(mfcol = c(1, 1))])
})
