// =====================================================================
// 图 22.2 —— 电力行业放松管制前后结构对比（Before / After deregulation）
// 原图：fig_22_22_2.png（876×526 px）
// 左：垂直一体化公司（Production→Transmission→Distribution→Supply to Consumers）；
// 右：竞争与拆分（发电竞争、输电/配电受监管垄断、批发市场、零售竞争）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 876
#let H0 = 526
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#let txt(x, y, s, size: 9pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

// 带标题+说明的方框
#let node(x0, y0, x1, y1, title, note, tsize: 12pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: black, thickness: 1.2pt))
  let cx = (x0 + x1) / 2
  if note == none {
    txt(cx, (y0 + y1) / 2, title, size: 12pt)
  } else {
    txt(cx, y0 + 24, title, size: 12pt)
    txt(cx, y0 + 47, note, size: 7.5pt)
  }
}

// 垂直箭头
#let down-arw(x, ya, yb) = {
  draw.line(P(x, ya), P(x, yb), stroke: (paint: black, thickness: 1.1pt))
  draw.line(P(x - 4, yb - 8), P(x, yb), P(x + 4, yb - 8), close: true, fill: black, stroke: none)
}
// 水平箭头（向左）
#let left-arw(ya, xa, xb) = {
  draw.line(P(xa, ya), P(xb, ya), stroke: (paint: black, thickness: 1.1pt))
  draw.line(P(xb + 8, ya - 4), P(xb, ya), P(xb + 8, ya + 4), close: true, fill: black, stroke: none)
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // ============ 左面板：放松管制前 ============
  txt(110, 22, "放松管制前", size: 12.5pt, anchor: "west")
  txt(14, 66, "一家垂直一体化公司", size: 9pt, anchor: "west")

  // 外包框
  draw.rect(P(28, 103), P(252, 508), fill: none, stroke: (paint: rgb("#7F7F7F"), thickness: 2pt))

  // 四个纵向环节框
  let lx0 = 48
  let lx1 = 227
  draw.rect(P(lx0, 118), P(lx1, 183), fill: white, stroke: (paint: black, thickness: 1.3pt))
  txt(137, 153, "生产", size: 12pt)
  draw.rect(P(lx0, 193), P(lx1, 283), fill: white, stroke: (paint: black, thickness: 1.3pt))
  txt(137, 241, "输电", size: 12pt)
  draw.rect(P(lx0, 295), P(lx1, 380), fill: white, stroke: (paint: black, thickness: 1.3pt))
  txt(137, 341, "配电", size: 12pt)
  draw.rect(P(lx0, 392), P(lx1, 478), fill: white, stroke: (paint: black, thickness: 1.3pt))
  txt(137, 420, "向……供电", size: 12pt)
  txt(137, 449, "消费者", size: 12pt)
  // 连接箭头
  down-arw(137, 183, 193)
  down-arw(137, 283, 295)
  down-arw(137, 380, 392)

  // ============ 右面板：放松管制后 ============
  txt(524, 22, "放松管制后", size: 12.5pt, anchor: "west")
  txt(482, 66, "竞争与拆分", size: 9pt, anchor: "west")

  // 两条虚线分隔（发电/输电、配电/零售）
  draw.line(P(312, 160), P(866, 160), stroke: (paint: rgb("#7F7F7F"), thickness: 1pt, dash: "dashed"))
  draw.line(P(312, 340), P(866, 340), stroke: (paint: rgb("#7F7F7F"), thickness: 1pt, dash: "dashed"))

  // 左侧纵向环节框
  let rx0 = 340
  let rx1 = 608
  draw.rect(P(rx0, 115), P(rx1, 188), fill: white, stroke: (paint: black, thickness: 1.2pt))
  txt(474, 134, "生产", size: 10.5pt)
  txt(474, 160, "……之间的竞争", size: 6.9pt)
  txt(474, 176, "发电公司", size: 6.9pt)

  draw.rect(P(rx0, 212), P(rx1, 285), fill: white, stroke: (paint: black, thickness: 1.2pt))
  txt(474, 232, "输电", size: 10.5pt)
  txt(474, 255, "受监管的中立垄断企业：", size: 6.9pt)
  txt(474, 271, "输电网络公司", size: 6.9pt)

  draw.rect(P(rx0, 310), P(rx1, 393), fill: white, stroke: (paint: black, thickness: 1.2pt))
  txt(474, 330, "配电", size: 10.5pt)
  txt(474, 353, "受（半）监管的中立垄断企业：", size: 6.4pt)
  txt(474, 369, "配电网络公司", size: 6.4pt)

  draw.rect(P(rx0, 415), P(rx1, 487), fill: white, stroke: (paint: black, thickness: 1.2pt))
  txt(474, 435, "向消费者供电", size: 10.5pt)
  txt(474, 459, "零售公司之间的竞争", size: 6.9pt)
  txt(474, 475, "公司（或“零售商”）", size: 6.9pt)

  // 纵向箭头
  down-arw(474, 188, 212)
  down-arw(474, 285, 310)
  down-arw(474, 393, 415)

  // 批发市场大框（加宽并缩小字号，使标题与说明完整落在框内）
  draw.rect(P(616, 212), P(862, 368), fill: white, stroke: (paint: black, thickness: 1.3pt))
  txt(739, 268, "批发市场", size: 11pt)
  txt(739, 300, "大宗电力交易的经济空间", size: 6.2pt)
  txt(739, 314, "交易", size: 6.2pt)

  // 发电 → 批发市场：右侧引出后向下
  draw.line(P(608, 150), P(739, 150), P(739, 212), stroke: (paint: black, thickness: 1.1pt))
  draw.line(P(735, 204), P(739, 212), P(743, 204), close: true, fill: black, stroke: none)

  // 批发市场 → 零售：底部向下再向左
  draw.line(P(739, 368), P(739, 445), stroke: (paint: black, thickness: 1.1pt))
  left-arw(445, 739, 608)
})
