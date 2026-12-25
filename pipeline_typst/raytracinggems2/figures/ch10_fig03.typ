// ============================================================
// 图 10-3：光线锥穿越介质界面的折射/全内反射
// 上方灰锥为入射光线锥，黄色部分为全内反射的内部光线，红色为
// 折射进入下方较薄介质的体积，绿箭头为法线。坐标 849×446 像素。
// 坐标沿用原图像素（1pt = 1px）。
// ============================================================
#set page(width: 849pt, height: 446pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let blue-bg = rgb(150, 200, 236)
#let graycone = rgb(190, 190, 190)
#let yellowcone = rgb(250, 245, 150)
#let redcone = rgb(225, 110, 110)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 446), fill: white, stroke: none)

  // 下方较薄介质
  draw.rect(P(62, 195), P(804, 395), fill: blue-bg, stroke: none)
  draw.line(P(62, 195), P(804, 195), stroke: 3pt + black)

  // 入射灰锥（自界面上顶点 (440,195) 向左上展开）
  draw.line(..(P(440, 195), P(222, 78), P(238, 98), P(258, 116), P(282, 132), P(312, 150)),
    close: true, fill: graycone, stroke: 1.3pt + black)
  for q in ((240, 100), (262, 122), (286, 140)) {
    draw.line(P(440, 195), P(q.at(0), q.at(1)), stroke: 0.9pt + black)
  }
  // 全内反射黄锥（向右上）
  draw.line(..(P(440, 195), P(592, 44), P(700, 44), P(808, 26), P(808, 78), P(700, 86), P(600, 104)),
    close: true, fill: yellowcone, stroke: 1.3pt + black)
  for q in ((600, 60), (660, 42), (730, 40), (800, 30)) {
    draw.line(P(440, 195), P(q.at(0), q.at(1)), stroke: 0.8pt + black)
  }
  // 折射红锥（进入蓝色介质）
  draw.line(..(P(440, 195), P(716, 195), P(756, 360), P(492, 360)),
    close: true, fill: redcone, stroke: 1.3pt + black)
  // 红色区域内光线
  for q in ((520, 360), (575, 360), (635, 360), (700, 360), (745, 350)) {
    draw.line(P(440, 195), P(q.at(0), q.at(1)), stroke: 0.9pt + red)
  }
  // 法线（绿色向上箭头）
  draw.line(P(440, 195), P(440, 58), stroke: 2.5pt + rgb(150, 180, 30), mark: (end: "stealth", scale: 0.75, fill: rgb(150, 180, 30)))

  // 底部绿色分隔线
  draw.line(P(14, 428), P(836, 428), stroke: 4pt + rgb(0, 71, 49))
})
