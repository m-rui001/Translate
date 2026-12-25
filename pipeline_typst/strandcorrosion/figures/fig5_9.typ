// 图 5.9 腐蚀压力计算值与拟合曲线比较（腐蚀压力随腐蚀损失先升后骤降）
#set page(width: 11cm, height: 8.04cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(11, 8.04)
  let m = mapper(1.2, 1.0, 9.0, 6.55, (0, 10), (0, 35))
  axes(1.2, 1.0, 9.0, 6.55, xr: (0, 10), yr: (0, 35), xt: (0, 2, 4, 6, 8, 10), yt: (0, 5, 10, 15, 20, 25, 30, 35),
       xl: [腐蚀损失（%）], yl: [腐蚀压力（MPa）], fs: 7.2pt, yl-pos: (0.5, 4.3))
  // 黑色实线（计算值）：快速升到 27 MPa 峰值后骤降
  let pts = ()
  for i in range(51) {
    let x = i * 0.1
    let y = if x < 0.1 { 0 } else if x < 0.5 { 27 * calc.pow(calc.sin((x - 0.1) / 0.4 * calc.pi / 2), 1.4) } else if x < 1.1 { 27 - 2.0 * (x - 0.5) } else if x < 1.16 { 25 + 3 * (x - 1.1) } else if x < 1.3 { 26 - 200 * (x - 1.16) } else if x < 2 { 2.8 + 1.2 * calc.exp(-(x - 1.3) * 2) } else { 1.5 + 1.0 * calc.exp(-(x - 2) * 0.7) }
    pts.push((x, calc.max(0, y)))
  }
  curry(m, pts, col: ink, th: 1.2pt)
  // 黑色虚线拟合值
  let fit = ((0, 0), (0.5, 15), (1.0, 24), (1.15, 25.5), (1.3, 7), (1.6, 4.5), (2.2, 3.2), (3.5, 2.2), (5.5, 1.6), (7.5, 1.1), (9.5, 0.8))
  curry(m, fit, col: ink, th: 1.0pt, dash: "dashed")
  // 完全开裂红竖线 + 红点
  line(m(1.16, 0), m(1.16, 26), stroke: 1.4pt + red)
  circle(m(1.16, 24.5), radius: 0.08, fill: red, stroke: none)
  // 文字标注
  content((m(2.0, 29).at(0), m(2.0, 29).at(1)), text(size: 8pt, fill: red)[完全开裂])
  arrow((m(2.1, 28.6).at(0), m(2.1, 28.6).at(1)), (m(1.25, 26).at(0), m(1.25, 26).at(1)), col: red, th: 0.65pt)
  content((m(3.05, 9.4).at(0), m(3.05, 9.4).at(1)), text(size: 8pt)[计算值])
  arrow((m(3.9, 9.1).at(0), m(3.9, 9.1).at(1)), (m(2.4, 3.4).at(0), m(2.4, 3.4).at(1)), col: ink, th: 0.65pt)
  content((m(6.1, 5.6).at(0), m(6.1, 5.6).at(1)), text(size: 8pt)[拟合值])
  arrow((m(6.6, 5.3).at(0), m(6.6, 5.3).at(1)), (m(6.4, 1.5).at(0), m(6.4, 1.5).at(1)), col: ink, th: 0.65pt)
})
