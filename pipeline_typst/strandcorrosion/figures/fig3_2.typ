// 图 3.2 加速锈蚀试验装置示意（直流电源、电解槽、钢绞线阳极与铜板阴极）
#set page(width: 15cm, height: 3.93cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.6pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 3.93)

  // 电解槽（斜二测长方体）
  let A = (2.2, 0.65)
  let B = (8.7, 0.65)
  let D = (1.4, 1.55)
  let C = (7.9, 1.55)
  let dy = 1.55
  // 后/侧壁
  poly((D, C, (C.at(0), C.at(1) + dy), (D.at(0), D.at(1) + dy)), fill: luma(240), col: ink, th: 0.7pt)
  // 前壁玻璃槽
  poly((A, B, (B.at(0), B.at(1) + dy), (A.at(0), A.at(1) + dy)), fill: none, col: ink, th: 0.8pt)
  // 槽底
  poly((A, B, C, D), fill: luma(248), col: ink, th: 0.6pt)
  // 液面（5% NaCl 溶液）
  poly(((A.at(0) + 0.15, 0.92), (B.at(0) - 0.2, 0.92), (C.at(0) - 0.1, 1.75), (D.at(0) + 0.15, 1.75)), fill: rgb("#d7ebf5"), col: rgb("#7aa9c4"), th: 0.5pt)
  line((2.0, 1.04), (3.1, 1.04), stroke: 0.5pt + rgb("#5b8fa8"))
  line((4.2, 1.04), (5.8, 1.04), stroke: 0.5pt + rgb("#5b8fa8"))
  line((6.6, 1.08), (7.6, 1.08), stroke: 0.5pt + rgb("#5b8fa8"))
  lbl(5.6, 1.62, [5% NaCl 溶液], size: 7pt, fill: rgb("#2d5d78"))

  // 铜板阴极（槽内左侧竖板）
  poly(((2.75, 1.05), (3.15, 1.05), (3.15, 2.55), (2.75, 2.55)), fill: rgb("#b06a3c"), col: ink, th: 0.6pt)
  // 钢绞线（槽中水平穿过混凝土试件）
  line((1.0, 1.28), (9.6, 1.28), stroke: 1.2pt + ink, dash: "dashed")
  // 混凝土试件
  poly(((4.05, 1.0), (8.05, 1.0), (7.8, 1.52), (3.8, 1.52)), fill: luma(225), col: ink, th: 0.6pt)
  for i in range(9) {
    dot(4.25 + i * 0.4, 1.26 + 0.02 * calc.sin(i * 2), r: 0.025, fill: luma(80))
  }

  // 直流电源与导线
  rect((2.1, 2.95), (4.35, 3.65), fill: luma(238), col: ink, th: 0.8pt)
  lbl(3.22, 3.3, [直流电源], size: 6.6pt)
  circle((2.55, 3.12), radius: 0.1, fill: red, stroke: none)
  circle((3.9, 3.12), radius: 0.1, fill: ink, stroke: none)
  lbl(2.42, 3.12, [+], size: 6pt, fill: white)
  lbl(3.78, 3.12, [−], size: 7pt, fill: white)
  // 正极接钢绞线
  line((2.55, 3.02), (2.55, 2.65), (1.55, 2.65), (1.55, 1.28), (1.0, 1.28), stroke: 0.75pt + red)
  // 负极接铜板
  line((3.9, 3.02), (3.9, 2.75), (2.95, 2.75), (2.95, 2.55), stroke: 0.75pt + ink)
  // 温度计/电极引出
  line((3.2, 2.3), (3.2, 3.3), stroke: 0.5pt + ink)
  // 标注
  line((3.0, 2.45), (1.4, 2.95), stroke: 0.4pt + ink)
  lbl(0.85, 3.02, [铜板（阴极）], size: 6.2pt)
  line((6.4, 1.45), (6.9, 2.5), stroke: 0.4pt + ink)
  lbl(7.0, 2.55, [混凝土梁], anchor: "west", size: 6.2pt)
  line((9.55, 1.28), (10.2, 2.3), stroke: 0.4pt + ink)
  lbl(10.25, 2.35, [钢绞线（阳极）], anchor: "west", size: 6.2pt)
  line((8.2, 0.75), (8.7, 0.3), stroke: 0.4pt + ink)
  lbl(8.75, 0.28, [亚克力箱], anchor: "west", size: 6.2pt)
  // 电流方向箭头
  arrow((3.05, 1.75), (3.05, 1.45), col: red, th: 0.7pt)
})
