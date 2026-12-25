// 图 9.9：约束传播/搜索树（根为 Σ_j c_1j = 1，子节点含 c_11、c_13、c_1n 及更下层约束）
#set page(width: 13cm, height: 9.15cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1213.0
#let PH = 854.0
#let u = 13cm / PW
#let P(x, y) = (x * u, -y * u)

#let box(x, y, w, h, lab) = {
  draw.rect(P(x - w / 2, y - h / 2), P(x + w / 2, y + h / 2), stroke: 1.2pt, fill: white)
  draw.content(P(x, y), anchor: "center", text(size: 15pt, lab))
}

// 变量节点：solid 为实线方框，dotted 为虚线方框，none 为纯圆
#let cnode(x, y, lab, style: "none") = {
  if style == "solid" {
    draw.rect(P(x - 74, y - 74), P(x + 74, y + 74), stroke: 1.5pt, fill: none)
  } else if style == "dotted" {
    draw.rect(P(x - 74, y - 74), P(x + 74, y + 74), stroke: (paint: black, thickness: 1.4pt, dash: "dotted"), fill: none)
  }
  draw.circle(P(x, y), radius: 65 * u, fill: white, stroke: 1.2pt)
  draw.content(P(x, y), anchor: "center", text(size: 13pt, lab))
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 根
  let rx = 665
  box(rx, 75, 270, 125, [$sum_j c_(1 j) = 1$])

  // 第一层
  let c11 = (190, 275)
  let c13 = (rx, 275)
  let c1n = (1105, 275)
  draw.line(P(rx, 138), P(..c11), stroke: 1.2pt)
  draw.line(P(rx, 138), P(..c13), stroke: 1.2pt)
  draw.line(P(rx, 138), P(..c1n), stroke: 1.2pt)
  cnode(..c11, [$c_(11)$], style: "solid")
  cnode(..c13, [$c_(13)$], style: "dotted")
  cnode(..c1n, [$c_(1 n)$])

  // 第二层约束框
  let b1 = (190, 520)
  let b2 = (rx, 520)
  draw.line(P(190, 340), P(..b1), stroke: 1.2pt)
  draw.line(P(rx, 340), P(..b2), stroke: 1.2pt)
  box(..b1, 270, 125, [$sum_j c_(i 2) = 1$])
  box(..b2, 270, 125, [$sum_i c_(i 2) = 1$])

  // 第三层
  let c12 = (75, 745)
  let c22 = (305, 745)
  let c32 = (540, 745)
  let cn2 = (775, 745)
  draw.line(P(190, 585), P(..c12), stroke: 1.2pt)
  draw.line(P(190, 585), P(..c22), stroke: 1.2pt)
  draw.line(P(rx, 585), P(..c32), stroke: 1.2pt)
  draw.line(P(rx, 585), P(..cn2), stroke: 1.2pt)
  cnode(..c12, [$c_(12)$])
  cnode(..c22, [$c_(22)$], style: "dotted")
  cnode(..c32, [$c_(32)$], style: "solid")
  cnode(..cn2, [$c_(n 2)$])
})
