// 图：绿泥石（2:1:1 非膨胀性黏土矿物，层间为水镁石八面体片）的晶体结构
// 原图：figures/p193_1.jpg（481×456 px）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_clay_lib.typ": *
#let W = 10.5
#let PW = 481
#let PH = 456
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 6.2pt, lang: "en")
#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  draw.content(P(200, 18), text(size: 10.5pt, weight: "bold")[绿泥石（2:1:1 黏土）], anchor: "center")
  // 上组 T-O-T
  tetra-sheet(P, u, 120, 52, 200, 44, n: 5, green-frac: 0.15)
  octa-sheet(P, u, 116, 100, 200, 42, n: 4)
  tetra-sheet(P, u, 120, 146, 200, 44, n: 5, green-frac: 0.15)
  // 层间：独立的八面体片（水镁石，无四面体片）
  octa-sheet(P, u, 114, 212, 204, 44, n: 4, bright: false)
  // 下组 T-O-T
  tetra-sheet(P, u, 120, 278, 200, 44, n: 5, green-frac: 0.15)
  octa-sheet(P, u, 116, 326, 200, 42, n: 4)
  tetra-sheet(P, u, 120, 372, 200, 44, n: 5, green-frac: 0.15)
  // 左侧标签
  draw.content(P(18, 68), text(size: 6.2pt, style: "italic")[氧], anchor: "west")
  draw.line(P(78, 70), P(135, 74), stroke: 0.8pt + ink)
  draw.content(P(16, 100), text(size: 6.2pt, style: "italic")[硅], anchor: "west")
  draw.line(P(74, 102), P(135, 110), stroke: 0.8pt + ink)
  draw.content(P(34, 140), text(size: 6.2pt, style: "italic")[铝/铁], anchor: "west")
  draw.line(P(104, 142), P(140, 146), stroke: 0.8pt + ink)
  draw.content(P(14, 170), text(size: 6.2pt, style: "italic")[羟基（OH）], anchor: "west")
  draw.line(P(96, 172), P(130, 168), stroke: 0.8pt + ink)
  draw.content(P(20, 220), text(size: 6.2pt, style: "italic")[镁，#linebreak() 少量铁], anchor: "west")
  draw.line(P(100, 226), P(140, 224), stroke: 0.8pt + ink)
  draw.content(P(14, 270), text(size: 6.2pt, style: "italic")[羟基], anchor: "west")
  draw.line(P(76, 272), P(130, 262), stroke: 0.8pt + ink)
  // 右侧说明
  draw.content(P(315, 78), text(size: 5.9pt, style: "italic")[Si–O 四面体片#linebreak()（部分 Al 置换 Si）], anchor: "west")
  draw.content(P(330, 122), text(size: 5.9pt, style: "italic")[Al和OH #linebreak()八面体片], anchor: "west")
  draw.content(P(315, 170), text(size: 5.9pt, style: "italic")[Si–O 四面体片#linebreak()（部分 Al 置换 Si）], anchor: "west")
  draw.content(P(320, 220), text(size: 5.9pt, style: "italic")[夹层#linebreak()八面体片材], anchor: "west")
  draw.content(P(315, 280), text(size: 5.9pt, style: "italic")[Si–O 四面体片#linebreak()（部分 Al 置换 Si）], anchor: "west")
  draw.content(P(330, 328), text(size: 5.9pt, style: "italic")[Al和OH #linebreak()八面体片], anchor: "west")
  draw.content(P(315, 376), text(size: 5.9pt, style: "italic")[Si–O 四面体片#linebreak()（部分 Al 置换 Si）], anchor: "west")
  // 底部斜体脚注
  draw.content(P(238, 436), text(size: 6pt, style: "italic")[非膨胀性黏土——使低温变质岩呈现绿色；#linebreak()通常与高纬度地区富含铁、镁的母岩有关], anchor: "center")
})
