// 图 6.11 霍耶效应与钢绞线腐蚀引起的膨胀压力示意图
#set page(width: 13cm, height: 3.26cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.0pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(13, 3.26)

  // 混凝土基体（上下两块）
  rect((0.5, 2.0), (12.5, 3.05), fill: luma(242), stroke: 0.55pt + ink)
  rect((0.5, 0.2), (12.5, 1.25), fill: luma(242), stroke: 0.55pt + ink)
  for i in range(30) {
    dot(0.7 + i * 0.4, 2.55 + 0.1 * calc.sin(i), r: 0.025, fill: luma(110))
    dot(0.8 + i * 0.4, 0.7 + 0.1 * calc.cos(i), r: 0.025, fill: luma(110))
  }
  // 中间钢绞线（斜肋纹）
  rect((0.5, 1.35), (12.5, 1.9), fill: luma(225), stroke: 0.55pt + ink)
  for i in range(40) {
    line((0.65 + i * 0.3, 1.35), (0.85 + i * 0.3, 1.9), stroke: 0.5pt + luma(130))
  }
  // 霍耶效应：端部楔形与径向压力 P
  for x in (2.0, 4.5, 7.0, 9.5) {
    arrow((x, 1.35), (x, 0.95), col: red, th: 0.75pt)
    arrow((x, 1.9), (x, 2.3), col: red, th: 0.75pt)
  }
  lbl(6.5, 2.62, [混凝土约束], size: 6.6pt)
  // 粘结应力（切向）
  for x in (1.2, 3.3, 5.5, 7.8, 10.0, 11.8) {
    arrow((x, 1.9), (x + 0.55, 1.9), th: 0.65pt)
  }
  lbl(4.6, 2.22, [$τ$], size: 7.6pt, style: "italic")
  // 膨胀压力箭头（竖向）与标注
  arrow((6.5, 0.65), (6.5, 1.2), col: blue, th: 0.85pt)
  lbl(6.65, 0.72, [$P_c$], size: 7.6pt, style: "italic", fill: blue)
  // 端部示意（右侧小图：Hoyer effect）
  rect((10.9, 0.35), (12.6, 1.1), fill: white, stroke: 0.5pt + ink)
  line((11.05, 0.72), (12.45, 0.72), stroke: 1.2pt + ink)
  arrow((11.5, 0.72), (11.5, 1.0), th: 0.6pt)
  arrow((12.1, 0.72), (12.1, 0.4), th: 0.6pt)
  lbl(11.75, 1.28, [霍耶效应], size: 5.8pt)
  lbl(6.5, -0.15, [黏结应力与锈胀压力], size: 6.6pt)
})
