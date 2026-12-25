// 图 5.12 预测结果与试验结果的比较（不同腐蚀损失下归一化黏结强度）
#set page(width: 11cm, height: 8.75cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(11, 8.75)
  let m = mapper(1.3, 1.0, 8.9, 6.75, (0, 0.4), (0, 1.0))
  axes(1.3, 1.0, 8.9, 6.75, xr: (0, 0.4), yr: (0, 1.0), xt: (0, 0.05, 0.1, 0.15, 0.2, 0.25, 0.3, 0.35, 0.4), yt: (0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0),
       xf: v => str(calc.round(v, digits: 2)), yf: v => str(calc.round(v, digits: 1)),
       xl: [腐蚀损失], yl: [归一化最大黏结强度], fs: 7.2pt, yl-pos: (0.5, 4.4))
  // 红色虚线模型
  let p1 = ()
  for i in range(41) {
    let x = i * 0.01
    let y = if x < 0.06 { 1.0 } else { calc.max(0.0, 1 - calc.pow((x - 0.06) / 0.30, 2)) }
    p1.push((x, y))
  }
  curry(m, p1, col: red, th: 1.1pt, dash: "dashed")
  // 黑色实线（另一模型）
  let p2 = ()
  for i in range(41) {
    let x = i * 0.01
    let y = if x < 0.055 { 1.0 } else { calc.max(0.0, 1 - calc.pow((x - 0.055) / 0.32, 1.6)) }
    p2.push((x, y))
  }
  curry(m, p2, col: ink, th: 1.1pt)
  // 试验散点（空心圆）
  let data = ((0.08, 0.94), (0.12, 0.83), (0.18, 0.65), (0.22, 0.5), (0.27, 0.36), (0.32, 0.26), (0.36, 0.16), (0.10, 0.9), (0.25, 0.42))
  marks(m, data, col: ink, kind: "circle", r: 0.06, filled: false)
  // 图例
  line((m(0.06, 0.24).at(0), m(0.12, 0.24).at(1)), (m(0.13, 0.24).at(0), m(0.13, 0.24).at(1)), stroke: (paint: red, thickness: 1.1pt, dash: "dashed"))
  content((m(0.14, 0.24).at(1), m(0.14, 0.24).at(1)), anchor: "west", text(size: 7.2pt)[预测值])
  line((m(0.06, 0.18).at(0), m(0.12, 0.18).at(1)), (m(0.13, 0.18).at(0), m(0.13, 0.18).at(1)), stroke: 1.1pt + ink)
  content((m(0.14, 0.18).at(1), m(0.14, 0.18).at(1)), anchor: "west", text(size: 7.2pt)[试验值])
  // 标注临界值
  line(m(0.06, 0), m(0.06, 0.85), stroke: (paint: ink, thickness: 0.5pt, dash: "dashed"))
  content((m(0.06, 0.88).at(0), m(0.06, 0.88).at(1)), text(size: 7.4pt)[$6.0%$])
})
