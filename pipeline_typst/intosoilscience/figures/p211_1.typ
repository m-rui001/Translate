// 图：一些常见土壤物质的典型阳离子交换量（CEC）
// 原图：figures/p211_1.jpg（993×527 px）
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 15
#let PW = 993
#let PH = 527
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 9pt, lang: "en")
// 条形图几何（原图实测）
#let X0 = 255
#let X1 = 945
#let VMAX = 450
#let xof(v) = X0 + v / VMAX * (X1 - X0)
#let rows = (
  ("土壤腐殖质", 400, 40),
  ("蛭石", 250, 100),
  ("蒙皂石", 209, 125),
  ("绿泥石", 48, 187),
  ("伊利石", 48, 235),
  ("高岭石", 15, 282),
  ("砂", 2, 330),
)
#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  // 竖向网格与刻度
  for k in range(0, 10) {
    let x = xof(k * 50)
    draw.line(P(x, 12), P(x, 365), stroke: 0.6pt + rgb(200, 200, 200))
    draw.content(P(x, 385), text(size: 8.5pt)[#(k * 50)], anchor: "center")
  }
  draw.line(P(X0, 365), P(X1, 365), stroke: 0.8pt + rgb(120, 120, 120))
  // 水平条形（紫→红渐变）
  for (lab, val, yc) in rows {
    let bh = 26
    draw.rect(
      P(X0, yc - bh / 2), P(xof(val), yc + bh / 2),
      fill: gradient.linear(rgb(109, 40, 170), rgb(230, 25, 25), angle: 0deg),
      stroke: none,
    )
    draw.content(P(X0 - 12, yc), text(size: 9pt, fill: rgb(60, 60, 60))[#lab], anchor: "east")
  }
  // 左侧黏粒矿物大括号
  draw.line(P(205, 100), P(190, 100), P(175, 120), P(175, 175), P(160, 195), P(175, 215), P(175, 270), P(190, 290), P(205, 290), stroke: 1pt + rgb(80, 80, 80))
  draw.content(P(102, 190), text(size: 9pt, fill: rgb(50, 50, 50))[黏土矿物], anchor: "center")
  // 轴标题
  draw.content(P((X0 + X1) / 2, 420), text(size: 9pt, fill: rgb(50, 50, 50))[CEC (cmolc/kg)], anchor: "center")
})
