// 图 4.4 中心拉拔试件构造示意（混凝土立方体 + 中心钢绞线 + 自由/加载端）
#set page(width: 12.5cm, height: 3.0cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.2pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(12.5, 3.0)
  // 混凝土立方体（斜二测）
  let A = (3.4, 0.75)
  let B = (8.6, 0.75)
  let C = (8.6, 2.15)
  let D = (3.4, 2.15)
  let dx = 0.75
  let dy = 0.45
  poly((A, B, C, D), fill: luma(240), col: ink, th: 0.8pt, close: true)
  poly((D, C, (C.at(0) + dx, C.at(1) + dy), (D.at(0) + dx, D.at(1) + dy)), fill: luma(250), col: ink, th: 0.8pt, close: true)
  poly((B, C, (C.at(0) + dx, C.at(1) + dy), (B.at(0) + dx, B.at(1) + dy)), fill: luma(225), col: ink, th: 0.8pt, close: true)
  // 中心预留孔道与钢绞线
  circle((6.0, 1.45), radius: 0.42, fill: luma(205), stroke: 0.6pt + ink)
  circle((6.0, 1.45), radius: 0.28, fill: luma(150), stroke: 0.5pt + ink)
  // 7 丝断面
  for (ax, ay) in ((0, 0), (0.13, 0), (-0.13, 0), (0.07, 0.12), (-0.07, 0.12), (0.07, -0.12), (-0.07, -0.12)) {
    dot(6.0 + ax, 1.45 + ay, r: 0.045, fill: luma(70))
  }
  // 钢绞线伸出（左自由端、右加载端）
  line((0.55, 1.45), (5.6, 1.45), stroke: 1.1pt + ink)
  line((6.4, 1.45), (11.9, 1.45), stroke: 1.1pt + ink)
  // 左侧位移计/夹持
  rect((0.35, 1.15), (0.85, 1.75), fill: luma(205), stroke: 0.6pt + ink)
  // 右侧加载端夹持
  rect((11.85, 1.2), (12.35, 1.7), fill: luma(205), stroke: 0.6pt + ink)
  arrow((12.75, 1.45), (12.4, 1.45), th: 0.85pt)
  lbl(12.6, 1.85, [$P$], size: 9pt, style: "italic")
  // 标注
  lbl(6.0, 2.95, [150], size: 6.4pt)
  line((A.at(0), 0.35), (B.at(0), 0.35), stroke: 0.45pt + ink)
  lbl(6.0, 0.15, [150], size: 6.4pt)
  lbl(1.4, 2.1, [自由端], size: 6.8pt)
  lbl(10.9, 2.4, [加载端], size: 6.8pt)
  // 引线
  line((6.0, 1.87), (6.6, 2.65), stroke: 0.4pt + ink)
  lbl(6.7, 2.68, [钢绞线], anchor: "west", size: 6.6pt)
})
