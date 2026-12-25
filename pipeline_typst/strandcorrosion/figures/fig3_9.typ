// 图 3.9 锈蚀产物充填率与裂缝宽度关系（Group S / Group RS 散点、多项式与线性拟合）
#set page(width: 10.5cm, height: 8.2cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(10.5, 8.2)
  let m = mapper(1.25, 1.0, 7.25, 6.25, (0, 1.2), (0, 1.0))
  axes(1.25, 1.0, 7.25, 6.25, xr: (0, 1.2), yr: (0, 1.0), xt: (0, 0.2, 0.4, 0.6, 0.8, 1.0, 1.2), yt: (0, 0.2, 0.4, 0.6, 0.8, 1.0),
       xf: v => str(calc.round(v, digits: 1)), yf: v => str(calc.round(v, digits: 1)),
       xl: [裂缝宽度 /mm], yl: [锈胀填充率], fs: 7.2pt, yl-pos: (0.42, 4.15))
  // 散点：Group S 红色菱形、Group RS 绿色三角
  let S = ((0.08, 0.12), (0.13, 0.34), (0.19, 0.5), (0.22, 0.62), (0.25, 0.31), (0.3, 0.65), (0.35, 0.72), (0.38, 0.45), (0.4, 0.32), (0.42, 0.6),
           (0.44, 0.5), (0.47, 0.78), (0.5, 0.5), (0.55, 0.64), (0.58, 0.86), (0.6, 0.72), (0.63, 0.78), (0.68, 0.88), (0.72, 0.8), (0.78, 0.76),
           (0.84, 0.9), (0.9, 0.85), (0.93, 0.89))
  for p in S { diam(m(p.at(0), p.at(1)).at(0), m(p.at(0), p.at(1)).at(1), s: 0.06, fill: white, stroke: 1.0pt + red) }
  let RS = ((0.06, 0.18), (0.07, 0.31), (0.11, 0.21), (0.17, 0.29), (0.19, 0.58), (0.24, 0.3), (0.27, 0.33), (0.29, 0.6), (0.3, 0.65), (0.34, 0.52),
            (0.36, 0.74), (0.38, 0.71), (0.4, 0.67), (0.42, 0.68), (0.46, 0.85), (0.47, 0.66), (0.5, 0.86), (0.53, 0.8), (0.57, 0.78), (0.62, 0.93),
            (0.68, 0.8), (0.7, 0.88), (0.72, 0.9), (0.76, 0.92), (0.78, 0.88))
  for p in RS { tri(m(p.at(0), p.at(1)).at(0), m(p.at(0), p.at(1)).at(1), s: 0.07, fill: white, stroke: 1.1pt + green) }
  // 拟合曲线：Group S polynomial（红实线）、Group RS polynomial（绿虚线）、Group RS linear（紫点划）、Group S linear（蓝点线）
  let polyS = ((0.04, 0.16), (0.1, 0.27), (0.18, 0.42), (0.28, 0.6), (0.4, 0.72), (0.55, 0.82), (0.72, 0.87), (0.92, 0.89))
  curry(m, polyS, col: red, th: 1.0pt)
  let polyRS = ((0.04, 0.2), (0.12, 0.36), (0.2, 0.52), (0.3, 0.66), (0.42, 0.79), (0.55, 0.86), (0.7, 0.89), (0.9, 0.875))
  curry(m, polyRS, col: green, th: 1.0pt, dash: "dashed")
  curry(m, ((0.04, 0.25), (0.72, 0.88)), col: purple, th: 0.9pt, dash: "dotted")
  curry(m, ((0.04, 0.17), (0.72, 0.865)), col: teal, th: 0.9pt, dash: "dotted")
  // 指示箭头与 R² 标注
  arrow(m(0.8, 0.87), m(0.4, 0.37), col: purple, th: 0.65pt)
  lbl(m(0.62, 0.56).at(0), m(0.62, 0.56).at(1), [R² = 0.7038], anchor: "west", size: 7.2pt)
  arrow(m(0.78, 0.86), m(0.42, 0.36), col: green, th: 0.65pt)
  lbl(m(0.63, 0.4).at(0), m(0.63, 0.4).at(1), [R² = 0.7236], anchor: "west", size: 7.2pt)
  arrow(m(0.45, 0.7), m(0.28, 0.26), col: red, th: 0.65pt)
  lbl(m(0.56, 0.31).at(0), m(0.56, 0.31).at(1), [R² = 0.775], anchor: "west", size: 7.2pt)
  arrow(m(0.5, 0.66), m(0.27, 0.2), col: teal, th: 0.65pt)
  lbl(m(0.43, 0.12).at(0), m(0.43, 0.12).at(1), [R² = 0.5842], anchor: "west", size: 7.2pt)
  // 图例（右侧）
  let lx = 8.9
  let ly = 3.9
  diam(lx + 0.12, ly, s: 0.07, fill: white, stroke: 1.0pt + red)
  lbl(lx + 0.28, ly, [S 组], anchor: "west", size: 7pt)
  tri(lx + 0.12, ly - 0.38, s: 0.07, fill: white, stroke: 1.1pt + green)
  lbl(lx + 0.28, ly - 0.38, [RS 组], anchor: "west", size: 7pt)
  line((lx + 0.02, ly - 0.74), (lx + 0.26, ly - 0.74), stroke: 1.0pt + red)
  lbl(lx + 0.28, ly - 0.74, [S 组（多项式）], anchor: "west", size: 6.8pt)
  line((lx + 0.02, ly - 1.08), (lx + 0.26, ly - 1.08), stroke: (paint: green, thickness: 1.0pt, dash: "dashed"))
  lbl(lx + 0.28, ly - 1.08, [RS 组（多项式）], anchor: "west", size: 6.8pt)
  line((lx + 0.02, ly - 1.42), (lx + 0.26, ly - 1.42), stroke: (paint: purple, thickness: 0.9pt, dash: "dotted"))
  lbl(lx + 0.28, ly - 1.42, [RS 组（线性）], anchor: "west", size: 6.8pt)
  line((lx + 0.02, ly - 1.76), (lx + 0.26, ly - 1.76), stroke: (paint: teal, thickness: 0.9pt, dash: "dotted"))
  lbl(lx + 0.28, ly - 1.76, [S 组（线性）], anchor: "west", size: 6.8pt)
})
