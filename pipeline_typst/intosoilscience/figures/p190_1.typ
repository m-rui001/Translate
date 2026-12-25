// 图：蒙脱石（2:1 膨胀性黏土矿物）的晶体结构
// 原图：figures/p190_1.jpg（464×457 px）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_clay_lib.typ": *
#let W = 10.5
#let PW = 464
#let PH = 457
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 6.2pt, lang: "en")
#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  draw.content(P(200, 18), text(size: 10.5pt, weight: "bold")[蒙皂石（2:1膨胀黏土）], anchor: "center")
  // 上组 T-O-T
  tetra-sheet(P, u, 120, 52, 190, 46, n: 5, green-frac: 0.15)
  octa-sheet(P, u, 116, 102, 190, 44, n: 4)
  tetra-sheet(P, u, 120, 150, 190, 46, n: 5, green-frac: 0.15)
  // 层间水与阳离子（较厚层间域）
  for k in range(0, 4) { water(P, u, 150 + k * 48, 222, s: 0.9) }
  for k in range(0, 2) { icos-circle(P, u, 190 + k * 70, 250, c-purple, r: 6.5) }
  // 下组 T-O-T
  tetra-sheet(P, u, 120, 278, 190, 46, n: 5, green-frac: 0.15)
  octa-sheet(P, u, 116, 328, 190, 44, n: 4)
  tetra-sheet(P, u, 120, 376, 190, 46, n: 5, green-frac: 0.15)
  // 左侧标签
  draw.content(P(18, 68), text(size: 6.2pt, style: "italic")[氧], anchor: "west")
  draw.line(P(78, 70), P(135, 74), stroke: 0.8pt + ink)
  draw.content(P(16, 100), text(size: 6.2pt, style: "italic")[硅], anchor: "west")
  draw.line(P(74, 102), P(135, 110), stroke: 0.8pt + ink)
  draw.content(P(34, 140), text(size: 6.2pt, style: "italic")[铝], anchor: "west")
  draw.line(P(94, 142), P(135, 146), stroke: 0.8pt + ink)
  draw.content(P(40, 180), text(size: 6.2pt, style: "italic")[镁], anchor: "west")
  draw.line(P(100, 182), P(140, 182), stroke: 0.8pt + ink)
  draw.content(P(56, 206), text(size: 6.2pt, style: "italic")[铁], anchor: "west")
  draw.line(P(90, 208), P(140, 206), stroke: 0.8pt + ink)
  draw.content(P(14, 228), text(size: 6.2pt, style: "italic")[羟基（OH）], anchor: "west")
  draw.line(P(96, 230), P(130, 222), stroke: 0.8pt + ink)
  draw.content(P(14, 288), text(size: 6.2pt, style: "italic")[水（H₂O）], anchor: "west")
  draw.line(P(86, 286), P(125, 252), stroke: 0.8pt + ink)
  draw.content(P(2, 344), text(size: 6.2pt, style: "italic")[镁和 #linebreak() 钙], anchor: "west")
  draw.line(P(84, 348), P(140, 312), stroke: 0.8pt + ink)
  // 右侧说明
  draw.content(P(312, 78), text(size: 6.0pt, style: "italic")[Si–O 四面体片#linebreak()（部分 Al 置换 Si）], anchor: "west")
  draw.content(P(326, 130), text(size: 6.0pt, style: "italic")[Al和OH #linebreak()八面体片], anchor: "west")
  draw.content(P(312, 182), text(size: 6.0pt, style: "italic")[Si–O 四面体片#linebreak()（部分 Al 置换 Si）], anchor: "west")
  draw.content(P(330, 230), text(size: 6.0pt, style: "italic")[层间水、#linebreak() Ca#super[2+] 和 Na#super[+]], anchor: "west")
  draw.content(P(312, 288), text(size: 6.0pt, style: "italic")[Si–O 四面体片#linebreak()（部分 Al 置换 Si）], anchor: "west")
  draw.content(P(326, 340), text(size: 6.0pt, style: "italic")[Al和OH #linebreak()八面体片], anchor: "west")
  draw.content(P(312, 392), text(size: 6.0pt, style: "italic")[Si–O 四面体片#linebreak()（部分 Al 置换 Si）], anchor: "west")
})
