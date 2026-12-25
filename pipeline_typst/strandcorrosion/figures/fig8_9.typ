// 图 8.9 加速锈蚀过程示意：直流电源、腐蚀槽、5% NaCl 溶液、阴极钢板与预应力钢绞线
#set page(width: 15cm, height: 4.2cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.2pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 4.2)

  // 梁体
  rect((0.9, 1.62), (14.1, 2.68), fill: rgb("#dbe6ec"), stroke: 0.75pt + ink)
  // 混凝土骨料示意
  for i in range(46) {
    let xx = 1.1 + calc.rem(i * 7, 41) * 0.31
    let yy = 1.78 + calc.floor(i * 5 / 41) * 0.17 + 0.03 * calc.sin(i * 1.7)
    circle((xx, yy), radius: 0.035, fill: luma(155), stroke: none)
  }
  // 两端锚具
  rect((0.68, 1.92), (0.92, 2.42), fill: luma(170), stroke: 0.55pt + ink)
  rect((14.08, 1.92), (14.32, 2.42), fill: luma(170), stroke: 0.55pt + ink)
  // 预应力钢绞线（贯穿梁体）
  line((0.35, 2.18), (14.65, 2.18), stroke: 2.8pt + luma(95))
  line((0.35, 2.18), (14.65, 2.18), stroke: 1.9pt + rgb("#e3b23c"))

  // 腐蚀槽（挂在梁底中部）及 5% NaCl 溶液
  rect((6.7, 0.62), (10.9, 1.72), fill: luma(170), stroke: 0.65pt + ink)
  rect((6.95, 0.80), (10.65, 1.58), fill: rgb("#bfe3c4"), stroke: 0.45pt + ink)
  // 液面波纹
  line((6.98, 1.52), (7.55, 1.56), (8.15, 1.5), (8.75, 1.56), (9.35, 1.5), (9.95, 1.56), (10.62, 1.52), stroke: 0.45pt + rgb("#3d8b57"))

  // 阴极钢板：自电源引线，浸入溶液
  rect((7.28, 0.74), (7.40, 2.48), fill: rgb("#7b5ea7"), stroke: 0.45pt + ink)

  // 直流电源
  rect((6.35, 3.02), (8.75, 3.92), fill: luma(235), stroke: 0.75pt + ink)
  rect((6.55, 3.12), (8.55, 3.82), fill: luma(250), stroke: 0.45pt + luma(120))
  lbl(7.55, 3.47, [直流电源], size: 8pt)
  // 端子 + / −
  lbl(6.20, 3.50, [−], size: 10pt)
  lbl(8.92, 3.50, [+], size: 10pt)
  circle((6.27, 3.50), radius: 0.075, fill: white, stroke: 0.55pt + ink)
  circle((8.84, 3.50), radius: 0.075, fill: white, stroke: 0.55pt + ink)
  // 导线：负极 → 阴极钢板；正极 → 钢绞线右端
  line((6.27, 3.50), (5.55, 3.50), (5.55, 2.86), (7.34, 2.86), (7.34, 2.50), stroke: 0.85pt + luma(50))
  line((8.84, 3.50), (13.85, 3.50), (13.85, 2.42), stroke: 0.85pt + rgb("#c9682c"))

  // 标签与引线
  content((3.0, 2.98), anchor: "center", text(size: 7.4pt, [预应力钢绞线]))
  arrow((3.0, 2.86), (3.0, 2.28), th: 0.55pt)
  content((4.65, 1.02), anchor: "center", text(size: 7.4pt, [阴极钢板]))
  arrow((5.55, 1.07), (7.22, 1.30), th: 0.55pt)
  content((12.15, 1.42), anchor: "center", text(size: 7.4pt, [5% NaCl 溶液]))
  arrow((11.0, 1.37), (10.05, 1.30), th: 0.55pt)
  content((12.25, 0.78), anchor: "center", text(size: 7.4pt, [腐蚀槽]))
  arrow((10.92, 0.86), (10.48, 0.98), th: 0.55pt)
})
