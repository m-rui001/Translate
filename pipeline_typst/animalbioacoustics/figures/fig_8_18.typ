// 图 8.18 基于声学特征（FC、Fmin、TC、Tk、Dur、S1）的物种识别二叉决策树
#set page(width: 13cm, height: 9.48cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.2pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 960
#let H = 700
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let boxfill = luma(215)

// 节点框：cx,cy 中心；text 第一行物种缩写，第二行计数
#let node(cx, cy, sp, cnt, w: 132, h: 54) = {
  draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), fill: boxfill, stroke: 1.0pt + ink)
  draw.content(P(cx, cy - 12), anchor: "center", text(size: 13pt, fill: ink)[#sp])
  draw.content(P(cx, cy + 12), anchor: "center", text(size: 13pt, fill: ink)[#cnt])
}
// 连接线（折线）+ 条件文字
#let edge(x0, y0, x1, y1, cond, side) = {
  let my = (y0 + y1) / 2
  draw.line(P(x0, y0), P(x0, my), stroke: 0.8pt + ink)
  draw.line(P(x0, my), P(x1, my), stroke: 0.8pt + ink)
  draw.line(P(x1, my), P(x1, y1), stroke: 0.8pt + ink)
  if cond != "" {
    let tx = (x0 + x1) / 2
    draw.content(P(tx, my - (if side == "l" { 8 } else { 8 })), anchor: "center", text(size: 11pt, fill: ink)[#cond])
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 根节点
  node(480, 42, "Myca", "851/1369")
  // 一级
  node(190, 152, "Mylu", "377/726")
  node(690, 152, "Myca", "125/643")
  edge(450, 70, 220, 125, "FC<44.0", "l")
  edge(510, 70, 660, 125, "FC>44.2", "r")
  // 二级
  node(96, 254, "Epfu", "0/323")
  node(296, 254, "Mylu", "54/403")
  edge(170, 180, 116, 227, "Fmin<34.0", "l")
  edge(210, 180, 276, 227, "Fmin>34.0", "r")
  node(580, 254, "Myca", "61/566")
  node(820, 254, "Myyu", "13/77")
  edge(670, 180, 600, 227, "TC<4.1", "l")
  edge(710, 180, 800, 227, "TC>4.1", "r")
  // 三级
  node(186, 356, "Mylu", "1/333")
  node(366, 356, "Myvo", "41/70")
  edge(280, 282, 206, 329, "FC<39.1", "l")
  edge(312, 282, 346, 329, "FC>39.1", "r")
  node(512, 356, "Myvo", "5/17")
  node(686, 356, "Myca", "49/549")
  edge(566, 282, 532, 329, "Fmin<44.3", "l")
  edge(594, 282, 666, 329, "Fmin>44.3", "r")
  // 四级
  node(292, 456, "Myvo", "10/21")
  node(440, 456, "Myci", "25/49")
  edge(352, 384, 312, 429, "FK<46.2", "l")
  edge(380, 384, 420, 429, "FK>46.2", "r")
  node(594, 456, "Myca", "16/381")
  node(736, 456, "Myca", "33/168")
  edge(674, 384, 614, 429, "Fmin<50.7", "l")
  edge(698, 384, 716, 429, "Fmin>50.7", "r")
  // 五级
  node(466, 572, "Myci", "8/30")
  node(466, 664, "Myvo", "5/19")
  edge(440, 484, 466, 545, "FC<42.3", "l")
  edge(466, 599, 466, 637, "FC>42.3", "l")
  node(674, 548, "Myca", "27/72")
  node(806, 548, "Myca", "6/96")
  edge(880, 484, 694, 521, "S1<542.6", "l")
  edge(900, 484, 790, 521, "S1>542.6", "r")
  // 六级（最下）
  node(674, 630, "Myca", "8/44")
  node(806, 630, "Myca", "2/91")
  edge(674, 575, 674, 603, "Tk<1.4", "l")
  edge(806, 575, 806, 603, "Dur<3.5", "r")
  node(674, 686, "Myyu", "9/28")
  node(806, 686, "Myyu", "1/5")
  edge(674, 657, 674, 668, "Tk>1.4", "l")
  edge(806, 657, 806, 668, "Dur>3.5", "r")
})
