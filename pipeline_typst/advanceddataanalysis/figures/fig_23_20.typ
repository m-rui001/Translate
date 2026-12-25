// 图 23.20：生成带变点代理序列并比较 ACF 的 R 代码（原图截图含上一幅图残留的“Lag”轴标）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上为原点，y 向下），便于逐点核对原图
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 13cm, height: 5.66cm, margin: 0pt)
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
  draw.rect(P(0, 0), P(873, 380), fill: white, stroke: none)
  draw.content(P(258, 20), anchor: "center", text(size: 9pt, fill: ink)[Lag])
  draw.content(P(10, 108), anchor: "west", text(size: 6.1pt, fill: ink, font: "DejaVu Sans Mono")[par(mfrow = c(2, 2))])
  draw.content(P(10, 126.4), anchor: "west", text(size: 6.1pt, fill: ink, font: "DejaVu Sans Mono")[before\_crash \<- (epr\$year \< 2009)])
  draw.content(P(10, 144.8), anchor: "west", text(size: 6.1pt, fill: ink, font: "DejaVu Sans Mono")[after\_crash \<- (epr\$year \>= 2009)])
  draw.content(P(10, 163.20000000000002), anchor: "west", text(size: 6.1pt, fill: ink, font: "DejaVu Sans Mono")[epr\_before \<- epr\$epr\[before\_crash\]])
  draw.content(P(10, 181.60000000000002), anchor: "west", text(size: 6.1pt, fill: ink, font: "DejaVu Sans Mono")[epr\_after \<- epr\$epr\[after\_crash\]])
  draw.content(P(10, 200.00000000000003), anchor: "west", text(size: 6.1pt, fill: ink, font: "DejaVu Sans Mono")[pre \<- rnorm(sum(before\_crash), mean(epr\_before), sd(epr\_before))])
  draw.content(P(10, 218.40000000000003), anchor: "west", text(size: 6.1pt, fill: ink, font: "DejaVu Sans Mono")[post \<- rnorm(sum(after\_crash), mean(epr\_after), sd(epr\_after))])
  draw.content(P(10, 236.80000000000004), anchor: "west", text(size: 6.1pt, fill: ink, font: "DejaVu Sans Mono")[change \<- data.frame(year = epr\$year, epr = c(pre, post))])
  draw.content(P(10, 255.20000000000005), anchor: "west", text(size: 6.1pt, fill: ink, font: "DejaVu Sans Mono")[plot(change, ylab = \"\", type = \"l\")])
  draw.content(P(10, 273.6), anchor: "west", text(size: 6.1pt, fill: ink, font: "DejaVu Sans Mono")[acf(change\$epr, lag.max = 50, main = \"ACF of surrogate series\")])
  draw.content(P(10, 292.0), anchor: "west", text(size: 6.1pt, fill: ink, font: "DejaVu Sans Mono")[acf(epr\$epr, lag.max = 50, main = \"ACF of actual data\")])
  draw.content(P(10, 310.4), anchor: "west", text(size: 6.1pt, fill: ink, font: "DejaVu Sans Mono")[par(mfrow = c(1, 1))])
})
