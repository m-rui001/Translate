// 图 9.13 归一化黏结应力与锈蚀损失：试验散点与分段拟合曲线
#set page(width: 12.0cm, height: 8.8cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.2pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(12.0, 8.8)
  let m = mapper(1.15, 0.95, 10.6, 5.9, (0, 100), (0, 1.4))
  axes(1.15, 0.95, 10.6, 5.9, xr: (0, 100), yr: (0, 1.4), xt: (0, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100), yt: (0, 0.2, 0.4, 0.6, 0.8, 1.0, 1.2, 1.4),
       xf: v => str(calc.round(v, digits: 0)), yf: v => str(calc.round(v, digits: 1)),
       xl: [腐蚀损失 $ρ$（%）], yl: [归一化黏结应力], fs: 6.8pt, yl-pos: (0.45, 3.3))
  // 散点（菱形）
  let pts = ((1.2, 1.32), (2.5, 1.2), (0.5, 1.0), (5.9, 0.92), (8.5, 0.8), (19.5, 0.6), (27.0, 0.36), (46.0, 0.24), (61.7, 0.2))
  for (x, y) in pts {
    let (px, py) = m(x, y)
    poly(((px - 0.08, py), (px, py + 0.08), (px + 0.08, py), (px, py - 0.08)), fill: blue, col: blue, th: 0.4pt, close: true)
    content((px + 0.14, py + 0.1), anchor: "west", text(size: 5.8pt, fill: blue, str(y)))
  }
  // 拟合曲线：η ≤ 6% 时 R=1.0；η > 6% 时 R=2.03 e^{-0.118η}
  line(m(0, 1.0), m(6, 1.0), stroke: 1.3pt + red)
  let fit = ()
  for k in range(30) {
    let x = 6 + k * (94 / 29)
    fit.push((x, 2.03 * calc.exp(-0.118 * x) * 0 + 2.03 * calc.exp(-0.118 * x)))
  }
  curry(m, fit, col: red, th: 1.3pt)
  // 公式
  content((m(43, 1.25).at(0), m(43, 1.25).at(1)), anchor: "center", text(size: 6.8pt, [$R(η) = cases(1.0 & quad η <= 6%, 2.03 e^(-0.118 η) & quad η > 6%)$]))
  // 图例（右上角，避开公式标注）
  rect((8.05, 6.15), (11.15, 6.72), stroke: 0.45pt + ink, fill: white)
  line((8.20, 6.43), (8.75, 6.43), stroke: 1.3pt + red)
  content((8.83, 6.43), anchor: "west", text(size: 6.4pt, [拟合曲线]))
  poly(((10.1, 6.35), (10.18, 6.43), (10.1, 6.51), (10.02, 6.43)), fill: blue, col: blue, th: 0.4pt, close: true)
  content((10.28, 6.43), anchor: "west", text(size: 6.4pt, [试验数据]))
})
