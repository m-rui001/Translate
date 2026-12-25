// 图：蛭石（2:1 膨胀性黏土矿物）的晶体结构
// 原图：figures/p188_1.jpg（576×473 px）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_clay_lib.typ": *
#let W = 11
#let PW = 576
#let PH = 473
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 6.2pt, lang: "en")
#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  draw.content(P(250, 18), text(size: 11pt, weight: "bold")[蛭石（2:1有限膨胀黏土）], anchor: "center")
  // 上组 T-O-T
  tetra-sheet(P, u, 140, 58, 235, 48, n: 5, green-frac: 0.1)
  octa-sheet(P, u, 136, 112, 235, 46, n: 4)
  tetra-sheet(P, u, 140, 164, 235, 48, n: 5, green-frac: 0.1)
  // 层间：水分子 + Mg/Ca
  for k in range(0, 4) { water(P, u, 185 + k * 55, 238, s: 0.95) }
  for k in range(0, 2) { icos-circle(P, u, 230 + k * 90, 262, c-purple, r: 6.5) }
  // 下组 T-O-T
  tetra-sheet(P, u, 140, 285, 235, 48, n: 5, green-frac: 0.1)
  octa-sheet(P, u, 136, 339, 235, 46, n: 4)
  tetra-sheet(P, u, 140, 391, 235, 48, n: 5, green-frac: 0.1)
  // 左侧标签
  draw.content(P(24, 76), text(size: 6.2pt, style: "italic")[氧], anchor: "west")
  draw.line(P(92, 78), P(160, 82), stroke: 0.8pt + ink)
  draw.content(P(22, 112), text(size: 6.2pt, style: "italic")[硅], anchor: "west")
  draw.line(P(86, 114), P(160, 122), stroke: 0.8pt + ink)
  draw.content(P(40, 156), text(size: 6.2pt, style: "italic")[铝], anchor: "west")
  draw.line(P(104, 158), P(160, 162), stroke: 0.8pt + ink)
  draw.content(P(46, 196), text(size: 6.2pt, style: "italic")[镁], anchor: "west")
  draw.line(P(112, 198), P(165, 198), stroke: 0.8pt + ink)
  draw.content(P(62, 224), text(size: 6.2pt, style: "italic")[铁], anchor: "west")
  draw.line(P(104, 226), P(160, 224), stroke: 0.8pt + ink)
  draw.content(P(20, 242), text(size: 6.2pt, style: "italic")[羟基（OH）], anchor: "west")
  draw.line(P(112, 244), P(150, 238), stroke: 0.8pt + ink)
  draw.content(P(20, 300), text(size: 6.2pt, style: "italic")[水（H₂O）], anchor: "west")
  draw.line(P(96, 296), P(150, 268), stroke: 0.8pt + ink)
  draw.content(P(4, 356), text(size: 6.2pt, style: "italic")[镁和 #linebreak() 钙], anchor: "west")
  draw.line(P(96, 360), P(160, 320), stroke: 0.8pt + ink)
  // 右侧说明
  draw.content(P(360, 88), text(size: 6.2pt, style: "italic")[Si–O 四面体片#linebreak()（部分 Al/Fe 置换 Si）], anchor: "west")
  draw.content(P(456, 143), text(size: 7pt, style: "italic")[Al 和 OH 八面体片], anchor: "west")
  draw.content(P(360, 196), text(size: 6.2pt, style: "italic")[Si–O 四面体片#linebreak()（部分 Al/Fe 置换 Si）], anchor: "west")
  draw.content(P(405, 246), text(size: 7pt, style: "italic")[层间水#linebreak()和Mg#super[2+] / Ca#super[2+]], anchor: "west")
  draw.content(P(360, 304), text(size: 6.2pt, style: "italic")[Si–O 四面体片#linebreak()（部分 Al/Fe 置换 Si）], anchor: "west")
  draw.content(P(456, 360), text(size: 7pt, style: "italic")[Al 和 OH 八面体片], anchor: "west")
  draw.content(P(360, 414), text(size: 6.2pt, style: "italic")[Si–O 四面体片#linebreak()（部分 Al/Fe 置换 Si）], anchor: "west")
})
