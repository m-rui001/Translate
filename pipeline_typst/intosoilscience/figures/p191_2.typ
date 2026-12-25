// 图：高岭石（1:1 非膨胀性黏土矿物）的晶体结构
// 原图：figures/p191_2.jpg（608×432 px）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_clay_lib.typ": *
#let W = 11
#let PW = 608
#let PH = 432
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 6.4pt, lang: "en")
#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  draw.content(P(250, 18), text(size: 11pt, weight: "bold")[高岭石族（1:1 黏土）], anchor: "center")
  // 第一层 1:1（T-O）
  tetra-sheet(P, u, 120, 58, 240, 58, n: 5)
  octa-sheet(P, u, 115, 124, 240, 56, n: 4)
  // 第二层 1:1（T-O）
  tetra-sheet(P, u, 120, 248, 240, 58, n: 5)
  octa-sheet(P, u, 115, 314, 240, 60, n: 4)
  // 左侧标签
  draw.content(P(28, 74), text(size: 6.4pt, style: "italic")[氧], anchor: "west")
  draw.line(P(100, 76), P(155, 80), stroke: 0.8pt + ink)
  draw.content(P(25, 112), text(size: 6.4pt, style: "italic")[硅], anchor: "west")
  draw.line(P(96, 114), P(160, 122), stroke: 0.8pt + ink)
  draw.content(P(45, 170), text(size: 6.4pt, style: "italic")[铝], anchor: "west")
  draw.line(P(112, 172), P(165, 172), stroke: 0.8pt + ink)
  draw.content(P(28, 228), text(size: 6.4pt, style: "italic")[羟基（OH）], anchor: "west")
  draw.line(P(112, 226), P(160, 210), stroke: 0.8pt + ink)
  // 右侧说明
  draw.content(P(390, 96), text(size: 7pt, style: "italic")[Si–O 四面体片#linebreak()（部分 Al 置换 Si）], anchor: "west")
  draw.content(P(490, 160), text(size: 7pt, style: "italic")[Al 和 OH 八面体片], anchor: "west")
  draw.content(P(420, 200), text(size: 6.4pt, style: "italic")[无层间，仅有氢键], anchor: "west")
  draw.content(P(390, 286), text(size: 7pt, style: "italic")[Si–O 四面体片#linebreak()（部分 Al 置换 Si）], anchor: "west")
  draw.content(P(490, 350), text(size: 7pt, style: "italic")[Al 和 OH 八面体片], anchor: "west")
})
