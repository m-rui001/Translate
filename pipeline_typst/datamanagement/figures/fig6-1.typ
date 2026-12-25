// 原图 fig6-1.png：美国总统任内人均 GDP（千美元）与不平等（双纵轴折线图）
#set page(width: 15cm, height: 15 * 792 / 1386 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.2pt, fill: black)
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1386
#let H = 792
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)

#let names = ("杜鲁门", "艾森豪威尔", "肯尼迪", "约翰逊", "尼克松", "福特", "卡特", "里根", "老布什", "克林顿", "小布什", "奥巴马")
#let gdp = (15.0, 17.5, 18.7, 22.8, 25.2, 26.5, 29.6, 32.8, 37.4, 42.2, 49.7, 51.4)
#let ineq = (0.383, 0.364, 0.364, 0.362, 0.342, 0.341, 0.344, 0.360, 0.392, 0.423, 0.446, 0.459)

#let X0 = 118.0; #let X1 = 1254.0
#let Y0 = 42.0; #let Y1 = 612.0
#let xpos(i) = X0 + (i + 0.5) * (X1 - X0) / 12
#let yg(v) = Y1 - (v - 10) / 45 * (Y1 - Y0)
#let yi(v) = Y1 - (v - 0.32) / 0.16 * (Y1 - Y0)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标框
  draw.line(P(X0, Y0), P(X1, Y0), P(X1, Y1), P(X0, Y1), close: true, stroke: 0.8pt + black)

  // 左纵轴刻度 10–55
  for v in range(10, 56, step: 5) {
    draw.line(P(X0 - 8, yg(v)), P(X0, yg(v)), stroke: 0.6pt + black)
    draw.content(P(X0 - 12, yg(v)), text(size: 8.2pt, fill: black, str(v)), anchor: "east")
  }
  // 右纵轴刻度 .32–.48
  for (v, lab) in ((0.32, "0.32"), (0.34, "0.34"), (0.36, "0.36"), (0.38, "0.38"), (0.40, "0.40"), (0.42, "0.42"), (0.44, "0.44"), (0.46, "0.46"), (0.48, "0.48")) {
    draw.line(P(X1, yi(v)), P(X1 + 8, yi(v)), stroke: 0.6pt + black)
    draw.content(P(X1 + 12, yi(v)), text(size: 8.2pt, fill: black, lab), anchor: "west")
  }
  // x 轴标签（旋转）
  for (i, n) in names.enumerate() {
    let x = xpos(i)
    draw.line(P(x, Y1), P(x, Y1 + 8), stroke: 0.6pt + black)
    draw.content(P(x, Y1 + 24), text(size: 8pt, fill: black, rotate(-48deg, reflow: true, n)), anchor: "center")
  }
  // 轴标题
  draw.content(P(42, 325), text(size: 9.5pt, fill: black, rotate(-90deg, reflow: true)[人均 GDP（千美元）]), anchor: "center")
  draw.content(P(1332, 325), text(size: 9.5pt, fill: black, rotate(-90deg, reflow: true)[不平等]), anchor: "center")

  // 不平等折线（灰色虚线 + 方块）
  let pts2 = range(0, 12).map(i => P(xpos(i), yi(ineq.at(i))))
  draw.line(..pts2, stroke: (paint: luma(120), thickness: 1.1pt, dash: (4pt, 3pt)))
  for i in range(0, 12) {
    let (x, y) = (xpos(i), yi(ineq.at(i)))
    draw.line(P(x - 4, y - 4), P(x + 4, y - 4), P(x + 4, y + 4), P(x - 4, y + 4), close: true, fill: luma(120), stroke: none)
  }
  // 人均 GDP 折线（黑色实线 + 圆点）
  let pts1 = range(0, 12).map(i => P(xpos(i), yg(gdp.at(i))))
  draw.line(..pts1, stroke: 1.3pt + black)
  for i in range(0, 12) {
    draw.circle(P(xpos(i), yg(gdp.at(i))), radius: 4.2 * u, fill: black, stroke: none)
  }

  // 图例
  draw.line(P(185, 78), P(235, 78), stroke: 1.3pt + black)
  draw.circle(P(210, 78), radius: 4.2 * u, fill: black, stroke: none)
  draw.content(P(246, 78), text(size: 8.4pt, fill: black, "人均 GDP"), anchor: "west")
  draw.line(P(185, 118), P(235, 118), stroke: (paint: luma(120), thickness: 1.1pt, dash: (4pt, 3pt)))
  draw.line(P(206, 114), P(214, 114), P(214, 122), P(206, 122), close: true, fill: luma(120), stroke: none)
  draw.content(P(246, 118), text(size: 8.4pt, fill: black, "不平等"), anchor: "west")
})
