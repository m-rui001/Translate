// 图 10.2 阶梯形变截面管道：7 段矩形管依次增宽（1 DUCT 至 7 DUCT）
#set page(width: 14cm, height: 1.74cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.2pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1120
#let H = 139
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(60)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 各段左右边界、上下边界（由原图量取）
  let bx = (3, 159, 318, 477, 636, 797, 955, 1116)
  let yt = (35, 28, 22, 16, 11, 7, 3)
  let yb = (100, 108, 114, 119, 124, 128, 132)
  for i in range(7) {
    let x0 = bx.at(i)
    let x1 = bx.at(i + 1)
    // 每段矩形轮廓（仅画上、下、左、右边界）
    draw.line(P(x0, yt.at(i)), P(x1, yt.at(i)), stroke: 0.9pt + ink)
    draw.line(P(x0, yb.at(i)), P(x1, yb.at(i)), stroke: 0.9pt + ink)
    draw.line(P(x0, yt.at(i)), P(x0, yb.at(i)), stroke: 0.9pt + ink)
    if i == 6 { draw.line(P(x1, yt.at(i)), P(x1, yb.at(i)), stroke: 0.9pt + ink) }
    // 段号标签
    draw.content(P((x0 + x1) / 2, (yt.at(i) + yb.at(i)) / 2 + 2), anchor: "center", text(size: 8.6pt, fill: ink)[#(i + 1) 段])
  }
})
