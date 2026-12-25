// 图 15.02：接近、中介与偏心率中心性示意
// 原图 937×1030：上方为三段英文说明文字（保留原图文字），下方为三幅网络示意。
#set page(width: 14.0cm, height: 14.0cm * 1030 / 937, margin: 0pt, fill: white)
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 937.0
#let H = 1030.0
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)
#let teal = rgb("#3c7f8c")
#let yellow = rgb("#f5cf4f")

#let vtx(x, y, hl: false, r: 15) = {
  draw.circle((x * u, -y * u), radius: r * u, fill: if hl { yellow } else { teal }, stroke: 1.0pt + rgb("#1c1c1c"))
}
#let edge(p1, p2, r: 15, lw: 0.8pt, arrow: false) = {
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

  // ===== 左：Betweenness（黄色节点位于两个子群之间的最短路径上） =====
  {
    let c = (215, 836)
    let n1 = (72, 806)
    let n2 = (152, 770)
    let n3 = (122, 845)
    let n4 = (113, 917)
    let n5 = (191, 914)
    let n6 = (263, 770)
    let n7 = (311, 833)
    let n8 = (296, 919)
    for (a, b) in ((n1, n2), (n1, n3), (n1, n4), (n2, n3), (n2, n5), (n2, c), (n3, n4), (n3, c), (n3, n5), (n4, c), (n4, n5), (n5, c), (c, n6), (c, n7), (n6, n7), (n6, n8), (n7, n8)) {
      edge(a, b, r: 0)
    }
    for p in (n1, n2, n3, n4, n5, n6, n7, n8) { vtx(..p) }
    vtx(..c, hl: true)
  }
  // ===== 中：Closeness（黄色节点与其余各节点直接相连） =====
  {
    let c = (540, 836)
    let ring = ((508, 743), (588, 719), (457, 797), (621, 806), (460, 851), (621, 854), (496, 905), (576, 905))
    for p in ring { edge(c, p, r: 15); vtx(..p) }
    for (a, b) in ((0, 2), (1, 3), (2, 4), (3, 5), (4, 6), (5, 7), (0, 1), (6, 7), (2, 3)) {
      edge(ring.at(a), ring.at(b), r: 15)
    }
    vtx(..c, hl: true)
  }
  // ===== 右：Eccentricity（最远节点高亮） =====
  {
    let L = ((785, 716), (785, 773), (785, 830), (785, 887))
    let R = ((866, 716), (866, 773), (866, 830), (866, 887))
    let conv = (826, 941)
    for i in range(4) {
      edge(L.at(i), R.at(i), r: 15)
      if i < 3 { edge(L.at(i), L.at(i + 1), r: 15); edge(R.at(i), R.at(i + 1), r: 15) }
      if i < 3 { edge(L.at(i), R.at(i + 1), r: 15); edge(R.at(i), L.at(i + 1), r: 15) }
    }
    edge(L.at(3), conv, r: 15)
    edge(R.at(3), conv, r: 15)
    edge(conv, (827, 979), r: 14)
    for p in L { vtx(..p) }
    for p in R { vtx(..p) }
    vtx(..conv)
    vtx(827, 979, hl: true, r: 14)
  }
  // 图下标签
  draw.content((215 * u, -1012 * u), anchor: "center", text(size: 10.5pt, weight: "bold", fill: rgb("#1c1c1c"))[中介中心性])
  draw.content((540 * u, -1012 * u), anchor: "center", text(size: 10.5pt, weight: "bold", fill: rgb("#1c1c1c"))[接近中心性])
  draw.content((827 * u, -1012 * u), anchor: "center", text(size: 10.5pt, weight: "bold", fill: rgb("#1c1c1c"))[偏心率])
})

// ================= 上方中文说明文字 =================
#place(top + left, dx: 4 * u * 1cm, dy: 2 * u * 1cm, block(width: 385pt)[
  #set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.0pt, lang: "zh")
  #set par(justify: true, leading: 0.68em, first-line-indent: 0pt, spacing: 0.5em)
  #strong[接近]中心性描述个体与网络中所有其他个体接近的程度，即从一个顶点到其余顶点的平均最短距离。接近中心性可用于识别网络中高度连通且能快速到达其他节点的行动者。在教育领域，它可用于理解行动者在网络中的位置（如谁是领导者或最重要的行动者）#cite("8, 27")，也可用于理解行动者间的互动与网络中的信息流动。\
  #strong[中介]中心性衡量一个顶点位于另外两个顶点之间最短路径上的频率。在教育领域，它反映行动者如何在彼此交流中起中介作用 #cite("8, 27")。借助它可以理解谁是互动中的领导者，即能够协调互动、连接原本不连通群体（群间连接）、影响信息流动（信息中介）并有效管理信息以解决问题的人 #cite("28, 29, 36")。\
  #strong[偏心率]有助于识别未参与互动的顶点，计算为一个顶点到网络中最远其他顶点的距离。在教育领域，它可用于了解哪些学生面临辍学风险，或哪些学生未参与活动 #cite("11, 34, 36")。
])
