// 图 15.04：学生在讨论论坛中的对话（左：带引用的对话树；右：由对话构建的网络）
#set page(width: 14.0cm, height: 14.0cm * 376 / 933, margin: 0pt, fill: white)
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 933.0
#let H = 376.0
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#let col = (
  A: rgb("#8089d8"), B: rgb("#e87fa9"), C: rgb("#ef8686"), D: rgb("#bf82d6"),
  E: rgb("#f2cc5c"), F: rgb("#7fd5b6"),
)

// 对话节点小圆 + 发言人字母
#let av(x, y, ch, r: 9) = {
  draw.circle((x * u, -y * u), radius: r * u, fill: col.at(ch), stroke: none)
  draw.content((x * u, -y * u), anchor: "center", text(size: 5.6pt, fill: white, weight: "bold", font: "Arial", ch))
}

// 发言文本框（左对齐、自动换行）
#let bubble(x, y, w, h, ch, body) = {
  draw.rect((x * u, -y * u), ((x + w) * u, -(y + h) * u), fill: col.at(ch).lighten(45%), stroke: none)
  draw.content(((x + 4) * u, -(y + h / 2) * u), anchor: "west",
    block(width: (w - 8) * u * 1cm)[
      #set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.0pt, fill: rgb("#222222"))
      #set par(justify: false, leading: 0.55em, first-line-indent: 0pt)
      #body
    ])
}

// 对话树连线（带小箭头）
#let tlink(p1, p2, bend: 0) = {
  let (x1, y1) = p1
  let (x2, y2) = p2
  // 折线：先竖后横，箭头指向子节点
  draw.line((x1 * u, -y1 * u), (x1 * u, -y2 * u), stroke: 0.9pt + rgb("#9a9a9a"))
  draw.line((x1 * u, -y2 * u), (x2 * u, -y2 * u), stroke: 0.9pt + rgb("#9a9a9a"),
    mark: (end: "stealth", fill: rgb("#9a9a9a"), scale: 0.45))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：对话树 =================
  // 主干竖线
  draw.line((10 * u, -8 * u), (10 * u, -300 * u), stroke: 0.9pt + rgb("#9a9a9a"))
  av(10, 14, "A")
  bubble(26, 2, 480, 30, "A", [我更倾向于思考如何通过减缓疾病进展来抗击疫情，例如保持社交距离、注意卫生，并及早发现疑似病例。])
  tlink((10, 26), (40, 52))
  av(40, 60, "B")
  bubble(56, 46, 480, 28, "B", [我同意，这可以减缓疾病进展，但它能完全阻止传播或终结大流行吗？])
  tlink((40, 71), (50, 88))
  av(50, 96, "C")
  bubble(66, 84, 470, 26, "C", [你是说拉平曲线吧，但那意味着大流行会持续更久！我是这样想的？])
  tlink((50, 107), (72, 120))
  av(72, 128, "D")
  bubble(88, 116, 480, 38, "D", [这在很多方面有帮助：拉平曲线、改善医疗服务、争取时间让一些药物起效，也许还能研制出疫苗。])
  tlink((72, 143), (96, 158))
  av(96, 166, "E")
  bubble(110, 155, 330, 30, "E", [但这也意味着更长时间的干扰和经济负担。])
  tlink((96, 182), (108, 192))
  av(108, 200, "F")
  bubble(122, 190, 340, 24, "F", [无论来自疾病还是防控措施，经济干扰都在所难免。])
  tlink((72, 145), (93, 224))
  av(93, 230, "B")
  bubble(108, 216, 480, 32, "B", [你认为他们能在一年内研制出有效疫苗吗？有很多疾病我们至今没有疫苗，例如 HIV。])
  tlink((10, 24), (30, 258))
  av(30, 262, "C")
  bubble(45, 250, 470, 26, "C", [你说的“早期发现”是什么意思？它发生时本来就显而易见。])
  tlink((30, 273), (58, 288))
  av(58, 294, "A")
  bubble(73, 282, 320, 24, "A", [我读到大规模检测有助于发现未知病例。])
  tlink((58, 305), (72, 320))
  av(72, 326, "D", r: 7)
  bubble(85, 316, 400, 22, "D", [我同意，现在采取果断、主动的措施才是关键，我们拭目以待。])

  // ================= 右：由对话构建的网络 =================
  let nb = (791, 36)
  let nc = (901, 36)
  let nd = (799, 128)
  let na = (904, 128)
  let ne = (698, 218)
  let nf = (611, 298)
  let R = 25.0
  let nedge(p1, p2, bend: 0) = {
    let (x1, y1) = p1
    let (x2, y2) = p2
    let dx = x2 - x1
    let dy = y2 - y1
    let l = calc.sqrt(dx * dx + dy * dy)
    let mx = (x1 + x2) / 2 - dy / l * bend
    let my = (y1 + y2) / 2 + dx / l * bend
    let d1x = mx - x1
    let d1y = my - y1
    let l1 = calc.sqrt(d1x * d1x + d1y * d1y)
    let d2x = mx - x2
    let d2y = my - y2
    let l2 = calc.sqrt(d2x * d2x + d2y * d2y)
    let s = (x1 + d1x / l1 * R, y1 + d1y / l1 * R)
    let e = (x2 + d2x / l2 * R, y2 + d2y / l2 * R)
    draw.bezier((s.at(0) * u, -s.at(1) * u), (e.at(0) * u, -e.at(1) * u), (mx * u, -my * u),
      stroke: 1.4pt + rgb("#111111"), mark: (end: "stealth", fill: rgb("#111111"), scale: 0.62))
  }
  nedge(nb, nc, bend: -16)
  nedge(nb, nd)
  nedge(nb, na, bend: 10)
  nedge(nd, nc, bend: 12)
  nedge(nd, na)
  nedge(na, nc, bend: 14)
  nedge(nc, na, bend: -14)
  nedge(nf, ne)
  nedge(ne, nd)
  for (p, ch) in ((nb, "B"), (nc, "C"), (nd, "D"), (na, "A"), (ne, "E"), (nf, "F")) {
    draw.circle((p.at(0) * u, -p.at(1) * u), radius: R * u, fill: col.at(ch), stroke: none)
    draw.content((p.at(0) * u, -p.at(1) * u), anchor: "center", text(size: 12pt, fill: rgb("#111111"), font: "Arial", ch))
  }
})
