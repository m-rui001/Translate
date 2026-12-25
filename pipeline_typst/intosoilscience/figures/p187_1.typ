// 图：伊利石（2:1 非膨胀性黏土矿物）的晶体结构
// 原图：figures/p187_1.jpg（652×429 px）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_clay_lib.typ": *
#let W = 11
#let PW = 652
#let PH = 429
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 6.4pt, lang: "en")
#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  draw.content(P(326, 18), text(size: 11pt, weight: "bold", fill: black)[伊利石（2:1 非膨胀黏土）], anchor: "center")
  // 上半组 T-O-T
  tetra-sheet(P, u, 145, 55, 250, 50, n: 5, green-frac: 0.2)
  octa-sheet(P, u, 140, 112, 250, 46, n: 4)
  tetra-sheet(P, u, 145, 166, 250, 52, n: 5, green-frac: 0.2)
  // 层间 K⁺
  for k in range(0, 4) { icos-circle(P, u, 160 + k * 70, 245, c-yellow, r: 6.5) }
  // 下半组 T-O-T
  tetra-sheet(P, u, 145, 276, 250, 50, n: 5, green-frac: 0.2)
  octa-sheet(P, u, 140, 333, 250, 46, n: 4)
  tetra-sheet(P, u, 145, 386, 250, 40, n: 5, green-frac: 0.2)
  // 左侧图例与箭头
  draw.content(P(32, 80), text(size: 6.4pt, style: "italic")[氧], anchor: "west")
  draw.line(P(105, 80), P(180, 80), stroke: 0.8pt + ink)
  draw.line(P(180, 80), P(170, 91), stroke: 0.8pt + ink)
  draw.line(P(180, 80), P(170, 101), stroke: 0.8pt + ink)
  draw.content(P(25, 103), text(size: 6.4pt, style: "italic")[硅（有时为 #linebreak() 铝）], anchor: "west")
  draw.line(P(110, 100), P(200, 105), stroke: 0.8pt + ink)
  draw.line(P(200, 105), P(191, 131), stroke: 0.8pt + ink)
  draw.line(P(200, 105), P(189, 143), stroke: 0.8pt + ink)
  draw.content(P(45, 140), text(size: 6.4pt, style: "italic")[铝], anchor: "west")
  draw.line(P(115, 145), P(205, 148), stroke: 0.8pt + ink)
  draw.content(P(30, 178), text(size: 6.4pt, style: "italic")[羟基（OH）], anchor: "west")
  draw.line(P(105, 178), P(168, 178), stroke: 0.8pt + ink)
  draw.line(P(168, 178), P(158, 235), stroke: 0.8pt + ink)
  draw.content(P(60, 235), text(size: 6.4pt, style: "italic")[钾], anchor: "west")
  draw.line(P(120, 235), P(180, 240), stroke: 0.8pt + ink)
  draw.line(P(180, 240), P(169, 310), stroke: 0.8pt + ink)
  // 右侧说明
  draw.content(P(466, 105), text(size: 7pt, style: "italic")[Si–O 四面体片#linebreak()（部分 Al 置换 Si）], anchor: "west")
  draw.content(P(560, 157), text(size: 7pt, style: "italic")[Al 和 OH 八面体片], anchor: "west")
  draw.content(P(466, 200), text(size: 7pt, style: "italic")[Si–O 四面体片#linebreak()（部分 Al 置换 Si）], anchor: "west")
  draw.content(P(520, 251), text(size: 7pt, style: "italic")[夹层K#super[+]], anchor: "west")
  draw.content(P(466, 297), text(size: 7pt, style: "italic")[Si–O 四面体片#linebreak()（部分 Al 置换 Si）], anchor: "west")
  draw.content(P(560, 347), text(size: 7pt, style: "italic")[Al 和 OH 八面体片], anchor: "west")
  draw.content(P(466, 398), text(size: 7pt, style: "italic")[Si–O 四面体片#linebreak()（部分 Al 置换 Si）], anchor: "west")
})
