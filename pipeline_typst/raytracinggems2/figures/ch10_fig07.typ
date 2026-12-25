// ============================================================
// 图 10-7：光线锥近似（红/绿）与大量光线近似的真实结果对比
// 灰色入射锥、绿色法线、蓝色介质中的红色折射带与绿色近似区域。
// 坐标沿用原图 849×373 像素。
// ============================================================
#set page(width: 849pt, height: 373pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let blue-bg = rgb(150, 200, 236)
#let redcone = rgb(225, 110, 110)
#let green-ink = rgb(130, 185, 60)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 373), fill: white, stroke: none)

  // 下方介质
  draw.rect(P(62, 180), P(804, 330), fill: blue-bg, stroke: none)
  draw.line(P(62, 180), P(804, 180), stroke: 3pt + black)

  // 入射灰锥
  draw.line(..(P(425, 180), P(286, 86), P(300, 104), P(320, 120), P(344, 136)),
    close: true, fill: rgb(200, 200, 200), stroke: 1.3pt + black)
  for q in ((300, 104), (320, 122), (345, 138)) {
    draw.line(P(425, 180), P(q.at(0), q.at(1)), stroke: 0.9pt + black)
  }
  // 红色折射带
  draw.line(..(P(392, 180), P(548, 180), P(608, 330), P(492, 330)),
    close: true, fill: redcone, stroke: 1.2pt + black)
  // 真实结果（大量光线）叠加的橙色/绿色带（绿色半透明区域）
  draw.line(..(P(404, 178), P(556, 182), P(590, 330), P(505, 330)),
    close: true, fill: rgb(150, 210, 90).transparentize(45%), stroke: none)
  // 带内光线
  for q in ((520, 330), (548, 330), (576, 330), (600, 320)) {
    draw.line(P(425, 180), P(q.at(0), q.at(1)), stroke: 0.8pt + black)
  }
  // 法线箭头
  draw.line(P(425, 180), P(425, 58), stroke: 2.5pt + rgb(150, 180, 30), mark: (end: "stealth", scale: 0.75, fill: rgb(150, 180, 30)))

  draw.line(P(14, 356), P(836, 356), stroke: 4pt + rgb(0, 71, 49))
})
