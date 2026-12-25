// 图 15.01：入度、出度与度的中心性示意
// 原图 936×822：上方为英文说明段落（保留原图文字），下方为左/中/右三幅有向网络示意。
#set page(width: 14.0cm, height: 14.0cm * 822 / 936, margin: 0pt, fill: white)
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 936.0
#let H = 822.0
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)
#let teal = rgb("#3c7f8c")
#let yellow = rgb("#f5cf4f")

// 网络节点：青绿色普通节点 / 黄色高亮节点
#let vtx(x, y, hl: false, r: 16) = {
  draw.circle((x * u, -y * u), radius: r * u, fill: if hl { yellow } else { teal }, stroke: 1.1pt + rgb("#1c1c1c"))
}
// 边（普通连线或带箭头有向边）
#let edge(p1, p2, r: 16, arrow: false, lw: 0.8pt) = {
  let (x1, y1) = p1
  let (x2, y2) = p2
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let s = (x1 + dx / l * r, y1 + dy / l * r)
  let e = (x2 - dx / l * r, y2 - dy / l * r)
  draw.line((s.at(0) * u, -s.at(1) * u), (e.at(0) * u, -e.at(1) * u),
    stroke: lw + rgb("#1c1c1c"), mark: if arrow { (end: "stealth", fill: rgb("#1c1c1c"), scale: 0.55) } else { none })
}

#let cite(s) = text(fill: rgb("#1a3fb0"), weight: "semibold", "[" + s + "]")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 三幅网络示意 =================
  // 左：入度（In-degree）——黄色节点只接收入边
  {
    let c = (137, 633)
    let n1 = (35, 574)
    let n2 = (95, 620)
    let n3 = (137, 517)
    let n4 = (73, 722)
    let n5 = (200, 720)
    let n6 = (249, 517)
    let n7 = (280, 632)
    let n8 = (290, 735)
    for (a, b) in ((n1, n2), (n1, n3), (n1, n4), (n2, n3), (n2, n5), (n2, c), (n3, n4), (n3, c), (n3, n5), (n4, c), (n4, n5), (n5, c), (c, n6), (c, n7), (n6, n7), (n6, n8), (n7, n8)) {
      edge(a, b, r: 0)
    }
    for a in (n1, n2, n3, n4, n5) { edge(a, c, arrow: true) }
    for p in (n1, n2, n3, n4, n5, n6, n7, n8) { vtx(..p) }
    vtx(..c, hl: true)
  }
  // 中：接近中心性（Closeness）——黄色节点与所有节点直接相连
  {
    let c = (460, 633)
    let ring = ((400, 545), (500, 520), (365, 600), (555, 610), (370, 685), (540, 668), (410, 725), (520, 725))
    for p in ring {
      edge(c, p, r: 16)
      vtx(..p)
    }
    // 外圈部分连边
    for (a, b) in (((0, 1)), ((0, 2)), ((1, 3)), ((2, 0)), ((2, 4)), ((3, 5)), ((4, 6)), ((5, 7)), ((6, 7))) {
      edge(ring.at(a), ring.at(b), r: 16)
    }
    vtx(..c, hl: true)
  }
  // 右：偏心率（Eccentricity）——结构链式，最远节点高亮
  {
    let L = ((760, 490), (760, 545), (760, 600), (760, 652))
    let R = ((850, 490), (850, 545), (850, 600), (850, 652))
    let conv = (805, 695)
    for i in range(4) {
      edge(L.at(i), R.at(i), r: 16)
      if i < 3 { edge(L.at(i), L.at(i + 1), r: 16); edge(R.at(i), R.at(i + 1), r: 16) }
      if i < 3 { edge(L.at(i), R.at(i + 1), r: 16); edge(R.at(i), L.at(i + 1), r: 16) }
    }
    edge(L.at(3), conv, r: 16)
    edge(R.at(3), conv, r: 16)
    edge(conv, (805, 742), r: 15)
    for p in L { vtx(..p) }
    for p in R { vtx(..p) }
    vtx(..conv)
    vtx(805, 742, hl: true, r: 15)
  }
  // 图下标签
  draw.content((137 * u, -800 * u), anchor: "center", text(size: 10.5pt, weight: "bold", fill: rgb("#1c1c1c"))[入度])
  draw.content((460 * u, -800 * u), anchor: "center", text(size: 10.5pt, weight: "bold", fill: rgb("#1c1c1c"))[出度])
  draw.content((805 * u, -800 * u), anchor: "center", text(size: 10.5pt, weight: "bold", fill: rgb("#1c1c1c"))[度])
})

// ================= 上方中文说明文字 =================
#place(top + left, dx: 4 * u * 1cm, dy: 2 * u * 1cm, block(width: 380pt)[
  #set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.0pt, lang: "zh")
  #set par(justify: true, leading: 0.72em, first-line-indent: 0pt, spacing: 0.6em)
  个体在网络中的位置可用入度、出度和度中心性来描述。#strong[入度]中心性是进入一个顶点的连边数量；#strong[出度]中心性是从一个顶点发出的连边数量；#strong[度]中心性是入度与出度之和，即一个顶点的连边总数。入度、出度和度中心性可作为理解网络中特定节点相对影响的第一步 #cite("8, 16")。这些中心性指标是个人社会关系数量的指示而非直接度量，因此需要谨慎解释，并结合具体情境。\

  #strong[接近]中心性描述个体与网络中其他所有个体接近的程度，即从一个顶点到网络中其余顶点的平均最短距离。接近中心性可用于识别网络中高度连通、能快速到达其他节点的行动者。在教育领域，它可用于理解行动者在网络中的位置（例如谁是领导者或最重要的行动者）#cite("8, 27")，也可用于理解行动者之间的互动以及网络内部的信息流动。
])
