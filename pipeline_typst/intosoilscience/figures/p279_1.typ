// 图：钠离子（Na⁺）的水合层：中心 Na⁺ 与六个极性水分子
// 原图：figures/p279_1.jpg（252×255 px）
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 8
#let PW = 252
#let PH = 255
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 9pt, lang: "zh", region: "cn")
#let ball(c, r, base, hi, edge) = {
  draw.circle(P(..c), radius: r * u, fill: base, stroke: 0.5pt + edge)
  draw.circle(P(c.at(0) - r * 0.3, c.at(1) - r * 0.32), radius: r * 0.5 * u, fill: hi.transparentize(40%), stroke: none)
}
#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let c = (128, 128)
  // 六个水分子：红 O + 两个白 H（按原图大致朝向）
  let waters = (
    ((126, 49), ((113, 29), (142, 34))),
    ((192, 65), ((191, 42), (211, 77))),
    ((46, 92), ((27, 86), (44, 116))),
    ((209, 167), ((190, 160), (216, 148))),
    ((56, 177), ((37, 165), (55, 200))),
    ((128, 208), ((111, 191), (145, 195))),
  )
  for (o, hs) in waters {
    draw.line(P(..o), P(..hs.at(0)), stroke: 3.6pt + rgb(190, 190, 190))
    draw.line(P(..o), P(..hs.at(1)), stroke: 3.6pt + rgb(190, 190, 190))
    for h in hs { ball(h, 10, rgb(230, 230, 230), white, rgb(160, 160, 160)) }
    ball(o, 20, rgb(196, 30, 30), rgb(255, 180, 180), rgb(120, 0, 0))
  }
  ball(c, 33, rgb(150, 150, 150), rgb(235, 235, 235), rgb(80, 80, 80))
  draw.content(P(128, 128), text(size: 17pt, fill: rgb(30, 30, 30))[钠#super[+]], anchor: "center")
  // 电荷标注：每个水分子 δ− 朝向 Na⁺，δ+ 朝外靠近 H
  for (o, hs) in waters {
    let dx = o.at(0) - 128
    let dy = o.at(1) - 128
    let len = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / len
    let uy = dy / len
    draw.content(P(o.at(0) - ux * 16, o.at(1) - uy * 16), text(size: 8.5pt, fill: rgb(60, 60, 60))[δ−], anchor: "center")
    for h in hs {
      draw.content(P(h.at(0) + ux * 14, h.at(1) + uy * 14), text(size: 8.5pt, fill: rgb(60, 60, 60))[δ+], anchor: "center")
    }
  }
})
