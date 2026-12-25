// 图 4.22 退化系数与腐蚀损失的关系（粘结强度与抗拉强度退化三阶段）
#set page(width: 11cm, height: 8.2cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.6pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(11, 8.2)
  let m = mapper(1.25, 1.0, 9.15, 6.75, (0, 10), (0, 1.2))
  axes(1.25, 1.0, 9.15, 6.75, xr: (0, 10), yr: (0, 1.2), xt: (0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10), yt: (0, 0.2, 0.4, 0.6, 0.8, 1.0, 1.2),
       xf: v => str(calc.round(v, digits: 0)), yf: v => str(calc.round(v, digits: 1)),
       xl: [腐蚀损失（%）], yl: [退化系数], fs: 7.4pt, yl-pos: (0.48, 4.4))

  // 粘结强度退化（黑色虚线 + 空心三角数据点）
  let bond = ((0, 1.0), (1, 1.0), (2, 0.995), (3, 0.985), (4, 0.965), (5, 0.94), (6, 0.9), (7, 0.86), (8, 0.8), (9, 0.75))
  curry(m, bond, col: ink, th: 1.0pt, dash: "dashed")
  let bpts = ((3.0, 0.99), (3.2, 0.99), (3.45, 0.99), (4.9, 0.95), (5.02, 0.93), (5.25, 0.94), (6.45, 0.89), (7.1, 0.88), (7.5, 0.86), (7.9, 0.85), (8.1, 0.82), (8.2, 0.79), (8.4, 0.77), (9.1, 0.68))
  marks(m, bpts, col: ink, kind: "tri", r: 0.085, filled: false)
  // 抗拉强度线性退化（红色实线）
  curry(m, ((0, 1.0), (9.1, 0.68)), col: red, th: 1.2pt)
  // 标注
  lbl(4.4, 1.14, [粘结强度], size: 7.4pt)
  arrow((4.25, 1.12), (2.0, 1.02), th: 0.55pt)
  content((1.1, 0.2), text(size: 7.4pt, fill: red)[抗拉强度])
  content((0.75, -0.08), text(size: 7.4pt, fill: red)[（线性退化）])
  // 原图中文字位于坐标内偏左：用固定位置覆盖
  // 三阶段标注（① 混凝土压碎；② 过渡阶段；③ 钢绞线断裂）
  let ybar = 0.48
  line(m(0, ybar), m(9.1, ybar), stroke: 0.7pt + ink)
  arrow((m(8.8, ybar).at(0), m(8.8, ybar).at(1)), (m(9.1, ybar).at(0), m(9.1, ybar).at(1)), th: 0.7pt)
  arrow((m(0.2, ybar).at(0), m(0.2, ybar).at(1)), (m(0, ybar).at(0), m(0, ybar).at(1)), th: 0.7pt)
  // 分阶段刻度竖线
  line(m(4.4, 0.4), m(4.4, 0.58), stroke: 0.7pt + ink)
  line(m(6.47, 0.4), m(6.47, 0.58), stroke: 0.7pt + ink)
  // 文字（中文）
  lbl(m(2.2, 0.66).at(0), m(2.2, 0.66).at(1), [混凝土压碎], size: 7pt)
  lbl(m(5.42, 0.66).at(0), m(5.42, 0.66).at(1), [过渡阶段], size: 7pt)
  lbl(m(7.75, 0.66).at(0), m(7.75, 0.66).at(1), [钢绞线断裂], size: 7pt)
  // 红字 4.4%、6.47%
  lbl(m(4.4, 0.3).at(0), m(4.4, 0.3).at(1), [4.4%], size: 7pt, fill: red)
  lbl(m(6.47, 0.3).at(0), m(6.47, 0.3).at(1), [6.47%], size: 7pt, fill: red)
  // 圈号 1、2、3
  circle(m(2.2, 0.28), radius: 0.2, fill: white, stroke: 0.8pt + ink)
  lbl(m(2.2, 0.28).at(0), m(2.2, 0.28).at(1), [1], size: 8pt)
  circle(m(5.42, 0.28), radius: 0.2, fill: white, stroke: 0.8pt + ink)
  lbl(m(5.42, 0.28).at(0), m(5.42, 0.28).at(1), [2], size: 8pt)
  circle(m(7.75, 0.28), radius: 0.2, fill: white, stroke: 0.8pt + ink)
  lbl(m(7.75, 0.28).at(0), m(7.75, 0.28).at(1), [3], size: 8pt)
})
