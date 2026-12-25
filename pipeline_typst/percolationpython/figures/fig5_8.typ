// 图 5.8：从等边三角形开始的 Sierpiński 垫片的三代迭代示意图
// 从左到右依次为第 0、1、2、3 代（黑色保留三角形，白色为被挖去的倒三角）。
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14.5cm, height: 3.11cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let W = 1403
#let H = 301
#let u = 14.5 / W
#let P(x, y) = (x * u, -y * u)

// 4 个三角形的底边范围（apex y = 13, base y = 288, 高 275）
#let bases = ((13, 327), (367, 681), (721, 1036), (1075, 1390))
#let ytop = 13
#let ybot = 288

// 以给定底边高度 ybase 递归绘制
#let sub(x0, ybase, size, level) = {
  let x1 = x0 + size
  let xm = x0 + size / 2
  let h = (ybot - ytop) * (size / (bases.at(0).at(1) - bases.at(0).at(0)))
  if level == 0 {
    draw.line(P(x0, ybase), P(xm, ybase - h), P(x1, ybase), close: true, fill: black, stroke: none)
  } else {
    let half = size / 2
    sub(x0, ybase, half, level - 1)
    sub(x0 + half, ybase, half, level - 1)
    sub(x0 + half / 2, ybase - h / 2, half, level - 1)
  }
}

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for (k, (x0, x1)) in bases.enumerate() {
    sub(x0, ybot, x1 - x0, k)
  }
})
