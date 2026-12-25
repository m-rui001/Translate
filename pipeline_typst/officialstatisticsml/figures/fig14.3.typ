// 图 14.3　数据价值链（Research Data Centres → High-quality Research Data → Scientific Papers → Data impact）
// 每个环节为深色标题 + 图标 + 说明文字；右侧为 Data Value Chain 箭头；
// 底部黑色条说明 “Data impact is hard to measure…”。
#set page(width: 15cm, height: 15cm * 569 / 1234, margin: 0pt)
#set text(font: ("Calibri", "Noto Sans SC"), size: 6pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1234
#let H = 569
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#let stage(x1, title, desc) = {
  let w = 200
  // 深色标题块
  draw.rect(P(x1, 35), P(x1 + w, 85), fill: luma(35), stroke: none)
  draw.content(P(x1 + w / 2, 60), text(size: 7.6pt, weight: "bold", fill: white, title))
  // 图标区
  draw.rect(P(x1, 85), P(x1 + w, 220), fill: rgb("#ececec"), stroke: none)
  // 说明区
  draw.rect(P(x1, 220), P(x1 + w, 500), fill: rgb("#ececec"), stroke: none)
  draw.content(P(x1 + w / 2, 245), anchor: "north", block(width: 185 * u * 1cm)[
    #set par(leading: 0.55em, justify: true)
    #text(size: 6.6pt, fill: luma(20), desc)
  ])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  stage(10, [Research Data \ Centres], [In social sciences, publicly funded research data centres (RDCs) have proliferated in recent years])
  stage(225, [High-quality \ Research Data], [RDCs provide high-quality granular data from administrative source low-cost or free of charge])
  stage(440, [Scientific Papers], [Empirical research papers use data to derive insights])
  stage(655, [Data impact], [Knowledge from empirical research enables public debate and data-driven decision making])

  // 图标：云 + 放大镜（RDC）
  draw.circle(P(75, 145), radius: 24 * u, fill: none, stroke: 1.4pt + luma(20))
  draw.circle(P(100, 130), radius: 18 * u, fill: rgb("#ececec"), stroke: 1.4pt + luma(20))
  draw.circle(P(125, 148), radius: 22 * u, fill: rgb("#ececec"), stroke: 1.4pt + luma(20))
  draw.line(P(100, 136), P(100, 136), stroke: none)
  draw.circle(P(160, 160), radius: 12 * u, fill: none, stroke: 1.8pt + luma(20))
  draw.line(P(169, 169), P(182, 182), stroke: 2.0pt + luma(20))

  // 图标：数据库圆柱
  draw.rect(P(300, 105), P(345, 170), fill: none, stroke: 1.6pt + luma(20))
  draw.circle(P(322, 105), radius: 22 * u, fill: none, stroke: 1.6pt + luma(20))
  draw.circle(P(322, 170), radius: 22 * u, fill: none, stroke: 1.6pt + luma(20))
  for k in range(2) { draw.line(P(300, 126 + k * 16), P(345, 126 + k * 16), stroke: 1.2pt + luma(20)) }

  // 图标：文档折线
  draw.rect(P(520, 105), P(565, 175), fill: white, stroke: 1.6pt + luma(20))
  draw.line(P(528, 150), P(536, 135), P(545, 145), P(555, 120), stroke: 1.4pt + luma(20))
  for k in range(2) { draw.line(P(528, 160 + k * 8), P(556, 160 + k * 8), stroke: 1.0pt + luma(60)) }

  // 图标：人物 + 灯泡
  for (dx, dy) in ((0, 0), (45, 0), (22, 30)) {
    draw.circle(P(745 + dx, 132 + dy), radius: 11 * u, fill: none, stroke: 1.4pt + luma(20))
    draw.line(P(745 + dx - 12, 160 + dy), P(745 + dx + 12, 160 + dy), stroke: 1.4pt + luma(20))
  }
  draw.circle(P(770, 152), radius: 14 * u, fill: rgb("#ececec"), stroke: 1.4pt + luma(20))
  for a in range(8) {
    let ang = a * 45deg
    draw.line(P(770 + 18 * calc.cos(ang), 152 + 18 * calc.sin(ang)), P(770 + 25 * calc.cos(ang), 152 + 25 * calc.sin(ang)), stroke: 1.2pt + luma(20))
  }

  // 右侧 Data Value Chain 空心箭头
  let ax = 880
  draw.line(P(ax, 60), P(ax + 60, 60), P(ax + 60, 20), P(ax + 130, 100), P(ax + 60, 180), P(ax + 60, 140), P(ax, 140), close: true, fill: white, stroke: 1.6pt + luma(20))
  draw.content(P(ax + 30, 100), text(size: 7.2pt, weight: "bold", fill: luma(15))[Data \ Value \ Chain])

  // 底部说明条
  draw.rect(P(10, 515), P(860, 552), fill: luma(35), stroke: none)
  draw.content(P(435, 533), text(size: 7.0pt, fill: white)[Data impact is hard to measure, as data usage cannot be easily traced])
  // 弯曲箭头从底部指向 Data impact 区
  draw.line(P(430, 515), P(620, 515), P(700, 490), P(745, 490), stroke: 2.0pt + luma(30), mark: (end: "stealth"))
})
