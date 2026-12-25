// =====================================================================
// 图 7.56 —— 方法调用序列的有向图／树（节点为红色方法名与出现次数）
// 原图：figures/7.56.png（749×438 px）
// 红色文字节点、青色有向边；节点名称与计数逐字保留（近似布局）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.5
#let u = W / 749
#set page(width: W*1cm, height: 438 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let RD = rgb("#C02020")
#let CY = rgb("#20A0A8")

#let nodes = (
  (100, 35, "追加", "353547"),
  (330, 35, "toString", "193340"),
  (600, 35, "<init>", "667"),
  (80, 140, "<init>-append", "193327"),
  (285, 140, "toString-<init>", "275"),
  (480, 140, "<init>-toString", "202"),
  (680, 140, "append-toString", "178"),
  (355, 245, "<init>-append-toString", "5178"),
  (150, 370, "<init>-length-append-toString", "158"),
  (610, 370, "<init>-append-length-toString", "158"),
)
#let edges = ((0,3),(0,4),(1,4),(1,5),(2,5),(2,6),(3,7),(4,7),(5,7),(6,7),(7,8),(7,9))

#context canvas({
  draw.rect(P(0, 0), P(749, 438), fill: white, stroke: none)
  for (a, b) in edges {
    let na = nodes.at(a); let nb = nodes.at(b)
    let xa = na.at(0); let ya = na.at(1) + 46; let xb = nb.at(0); let yb = nb.at(1) - 16
    draw.line(P(xa, ya), P(xb, yb), stroke: 0.8pt + CY)
    let ang = calc.atan2(-(yb - ya), xb - xa)
    draw.line(P(xb, yb), P(xb - 7 * calc.cos(ang - 0.4rad), yb + 7 * calc.sin(ang - 0.4rad)), stroke: 0.8pt + CY)
    draw.line(P(xb, yb), P(xb - 7 * calc.cos(ang + 0.4rad), yb + 7 * calc.sin(ang + 0.4rad)), stroke: 0.8pt + CY)
  }
  for (x, y, name, cnt) in nodes {
    draw.content(P(x, y), text(size: 8.5pt, fill: RD)[#name], anchor: "center")
    draw.content(P(x, y + 30), text(size: 8.5pt, fill: RD)[#cnt], anchor: "center")
  }
})
